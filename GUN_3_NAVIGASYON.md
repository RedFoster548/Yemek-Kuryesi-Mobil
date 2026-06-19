# Gün 3: Sayfa Mantığı ve Navigasyon

Bu dokümanda Flutter uygulamasında kullanılan navigasyon konseptleri açıklanmıştır.

## 1. BuildContext (bağlam) nedir?

`BuildContext`, Flutter widget ağacında bir widget'ın konumunu ve diğer widget'lara erişim yolunu sağlayan nesnedir.

```dart
// ProductCard'ta context kullanımı
Navigator.push(
  context,  // <- BuildContext: bu widget'ın konumu
  MaterialPageRoute(builder: (context) => ProductDetailScreen(...)),
);
```

**Örnek Senaryo:**
- `ProductCard` → `GridView` → `Column` → `Scaffold` → `HomeScreen`
- `context` sayesinde NavigatorState'e erişip `push/pop` işlemleri yapılır

---

## 2. Widget Ağacı (Widget Tree)

Flutter'da tüm UI elementleri hiyerarşik bir ağaç yapısında düzenlenmiştir.

```
MaterialApp
├── HomeScreen (Scaffold)
│   ├── AppBar
│   └── Body
│       ├── Banner (Container)
│       ├── FeatureCards (Column)
│       └── CategoryGrid (GridView)
│           └── CategoryCard (GestureDetector)
│
ProductListScreen (Scaffold)
├── AppBar
└── GridView
    └── ProductCard
        ├── Container (resim)
        └── Column (içerik)
│
ProductDetailScreen (StatefulWidget)
├── AppBar (back button)
├── Image
└── Details
```

**Önemli Nokta:** Navigator işlemleri widget ağacındaki Navigator widget'ını bulmak için `context` kullanır.

---

## 3. Navigator.push - Sayfaya İleri Gitme

Yeni bir sayfayı açma işlemi. Kullanıcı geri dönebilir.

### Örnek 1: ProductCard'tan ProductDetailScreen'e gitme

**File:** [lib/widgets/product_card.dart](lib/widgets/product_card.dart)

```dart
GestureDetector(
  onTap: () {
    /// Gün 3: Navigator.push - Sayfalar arası geçiş
    /// context: Widget ağacında bu widget'ın konumu
    /// MaterialPageRoute: Sayfa geçişi animasyonu
    /// builder: Yeni sayfanın widget'ını oluşturur
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(product: product),
      ),
    );
  },
  child: Card(...),
);
```

### Örnek 2: HomeScreen'dan CategoryDetailScreen'e gitme

**File:** [lib/screens/home_screen.dart](lib/screens/home_screen.dart)

```dart
GestureDetector(
  onTap: () {
    /// Gün 3: Navigator.push ile Route Arguments
    /// categoryName parametresini CategoryDetailScreen'e taşıyoruz
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CategoryDetailScreen(
          categoryName: category,
        ),
      ),
    );
  },
  child: Container(...),
);
```

---

## 4. Navigator.pop - Geri Dönme

Önceki sayfaya geri dönme işlemi. Stack'ten üst sayfayı kaldırır.

**File:** [lib/screens/product_detail_screen.dart](lib/screens/product_detail_screen.dart)

```dart
AppBar(
  leading: IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () {
      /// Gün 3: Navigator.pop - Önceki sayfaya geri dön
      Navigator.pop(context);
    },
  ),
)
```

**Stack Yapısı:**
```
Başlangıç:     Sonra:          pop() çağrıldıktan:
[HomeScreen]   [HomeScreen]    [HomeScreen]
               [ProductDetail] (kaldırıldı)
```

---

## 5. Route Kavramı

Bir "route", navigasyon sisteminde sayfayı temsil eden bir nesnedir.

### 5.1 MaterialPageRoute - Animasyonlu Sayfa Geçişi

```dart
MaterialPageRoute(
  builder: (context) => ProductDetailScreen(product: product),
)
```

**Özellikler:**
- Android: Slide animasyonu (alttan yukarıya)
- iOS: Slide animasyonu (sağdan sola)
- Otomatik back button işleme

---

## 6. Named Routes - Adlandırılmış Rotalar

Sayfaları string adlarıyla tanımlama. Büyük uygulamalarda merkezi yönetim sağlar.

**File:** [lib/main.dart](lib/main.dart)

```dart
class MiniKatalogApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Yemek Kuryesi',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
      ),
      // Gün 3: Named Routes - Sayfalar adlandırılmış route'larla tanımlanır
      // initialRoute: Uygulama başladığında hangi sayfadan başlanacağı
      initialRoute: '/',
      // routes: Route adı -> Widget mapping
      routes: {
        '/': (context) => const HomeScreen(),
        '/products': (context) => const ProductListScreen(),
        '/cart': (context) => const CartScreen(),
      },
    );
  }
}
```

### Named Routes Kullanımı:

```dart
// Adlandırılmış route'a gitme
Navigator.pushNamed(context, '/cart');

// Adlandırılmış route'a dönme
Navigator.pop(context);
```

---

## 7. Sayfalar Arası Veri Taşıma (Route Arguments)

Constructor parametreleri veya Named Routes Arguments kullanılır.

### Örnek: HomeScreen → CategoryDetailScreen

**File:** [lib/screens/category_detail_screen.dart](lib/screens/category_detail_screen.dart)

```dart
/// Constructor ile veri taşıma
class CategoryDetailScreen extends StatelessWidget {
  final String categoryName;  // <-- Veri taşıyıcı parametre

  const CategoryDetailScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final filteredProducts = getProductsByCategory(categoryName);
    // ...
  }
}
```

**Gönderici (HomeScreen):**

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => CategoryDetailScreen(
      categoryName: category,  // <-- Veri gönderme
    ),
  ),
);
```

---

## 8. Navigasyon Hiyerarşisi

Uygulamadaki sayfa geçişleri:

```
HomeScreen
├── "Ürünleri Gözle" → ProductListScreen
│   └── Ürüne tıkla → ProductDetailScreen
│       └── Geri Dön → ProductListScreen
├── "Kategoriye Gözat" → CategoryDetailScreen (Route Arguments)
│   └── Geri Dön → HomeScreen
├── Sepet ikonu → CartScreen
│   └── Geri Dön → HomeScreen
```

---

## 9. StatefulWidget vs StatelessWidget

### StatefulWidget (Durum tutar)

**ProductDetailScreen:** Ürünün sepete eklenip eklenmediğini takip eder

```dart
class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  bool isAddedToCart = false;  // <-- Durum

  @override
  Widget build(BuildContext context) {
    return Scaffold(...);
  }
}
```

### StatelessWidget (Durum tutmaz)

**ProductCard:** Sadece ürün bilgisini gösterir, durum yönetmez

```dart
class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(...);  // Durum yok
  }
}
```

---

## 10. Özet

| Kavram | Açıklama | Örnek |
|--------|----------|-------|
| **BuildContext** | Widget ağacında konum bilgisi | `Navigator.push(context, ...)` |
| **Widget Tree** | Hiyerarşik widget yapısı | Scaffold → AppBar, Body |
| **Navigator.push** | Sayfaya ileri gitme | ProductCard → ProductDetailScreen |
| **Navigator.pop** | Önceki sayfaya dönme | Back button |
| **MaterialPageRoute** | Animasyonlu sayfa | Slide animasyonu otomatik |
| **Named Routes** | Adlandırılmış sayfalar | `initialRoute: '/', routes: {...}` |
| **Route Arguments** | Sayfalar arası veri | Constructor parametre |
| **StatefulWidget** | Durum tutan widget | ProductDetailScreen |
| **StatelessWidget** | Durum tutmayan widget | ProductCard |

---

## Pratik Uygulama

Projede bu konseptleri görmek için:

1. **HomeScreen** açın → "Kategoriye Gözat" bölümünü görün
2. **Kategori kartına tıklayın** → CategoryDetailScreen açılır (Navigator.push)
3. **Geri Dön** → Önceki sayfaya dönersiz (Navigator.pop)
4. **Ürüne tıklayın** → ProductDetailScreen açılır
5. **Back button** → Geri dönersiz

---

## Kaynaklar

- Flutter Navigation: https://flutter.dev/docs/development/ui/navigation
- Navigator API: https://api.flutter.dev/flutter/widgets/Navigator-class.html
- BuildContext: https://api.flutter.dev/flutter/widgets/BuildContext-class.html
