# Yemek Kuryesi - Mini Katalog Uygulaması

## 📱 Proje Tanımı

**Yemek Kuryesi**, Flutter haftalık eğitimi kapsamında geliştirilen temel seviyede bir mini katalog uygulamasıdır. Uygulamada restoran kategorileri, mağaza listeleri, ürün detayları, arama/filtreleme ve sepet simülasyonu bulunmaktadır.

Bu proje; widget yapısı, sayfa geçişleri, temel UI tasarımı, veri modeli oluşturma, asset yönetimi ve proje klasörleme mantığını öğretmeyi hedefler.

## ✨ Özellikler

* ✅ Ana sayfa
* ✅ Kategoriye göre mağaza listeleme
* ✅ GridView ile kart tasarımı
* ✅ Ürün listeleme
* ✅ Ürün detay sayfası
* ✅ Sepete ekleme ve adet güncelleme
* ✅ Arama ve kategori filtreleme
* ✅ Navigator ile sayfa geçişleri
* ✅ Route arguments ile sayfalar arası veri taşıma
* ✅ Asset görselleri ile kategori/ürün görselleri
* ✅ Model sınıfları ile veri yönetimi

## 🛠️ Kullanılan Araçlar

| Araç                     | Bilgi           |
| ------------------------ | --------------- |
| Flutter SDK              | 3.12.2+         |
| Dart SDK                 | 3.12.2+         |
| Visual Studio Code       | Kullanıldı      |
| Android Studio           | Emulator için   |
| Android Cihaz / Emulator | Android API 21+ |

## 📁 Proje Yapısı

```text
lib/
├── main.dart
├── data/
│   ├── cart_data.dart
│   ├── product_data.dart
│   └── store_data.dart
├── models/
│   ├── cart_item.dart
│   ├── product.dart
│   └── store.dart
├── screens/
│   ├── home_screen.dart
│   ├── product_list_screen.dart
│   ├── product_detail_screen.dart
│   ├── cart_screen.dart
│   ├── search_screen.dart
│   ├── category_detail_screen.dart
│   └── store_menu_screen.dart
├── utils/
│   └── category_utils.dart
└── widgets/
    ├── product_card.dart
    ├── product_image.dart
    └── store_card.dart
```

## 🚀 Kurulum ve Çalıştırma

### Gereksinimler

* Flutter SDK yüklü olmalıdır.
* Dart SDK yüklü olmalıdır.
* Android Emulator veya fiziksel Android cihaz bağlı olmalıdır.

### Kurulum

```bash
git clone <repository-url>
cd mobil_uygulama
flutter pub get
```

### Android cihazda çalıştırma

```bash
flutter run
```

Belirli bir cihazda çalıştırmak için:

```bash
flutter devices
flutter run -d <device-id>
```

### Chrome üzerinde çalıştırma

```bash
flutter run -d chrome
```

## 📸 Ekran Görüntüleri

Aşağıdaki ekran görüntülerini repository içerisine ekleyebilirsiniz:

* Ana sayfa
* Kategori listeleme ekranı
* Mağaza menü ekranı
* Ürün detay ekranı
* Sepet ekranı
* Arama ekranı

## 📚 Eğitim Hedefleri

Bu proje ile aşağıdaki konular uygulanmıştır:

* Flutter widget yapısı
* StatelessWidget ve StatefulWidget kullanımı
* Material Design tabanlı arayüz geliştirme
* Navigator ile sayfa geçişleri
* Sayfalar arası veri taşıma
* Model sınıfları oluşturma
* GridView ve ListView kullanımı
* Image.asset ile görsel kullanımı
* Basit sepet state yönetimi
* Arama ve filtreleme mantığı
* Proje klasörleme yapısı

## 🍔 Örnek Kategoriler

* Burger
* Pizza
* Döner
* Tatlı
* Kebap

## 🧾 Proje Durumu

Proje eğitim ve demo amaçlı geliştirilmiştir. Gerçek ödeme veya sipariş altyapısı bulunmamaktadır. Sepet ve sipariş işlemleri simülasyon olarak çalışmaktadır.

## 📄 Lisans

Bu proje eğitim amaçlıdır.

---

**Eğitim Tarihi:** Haziran 2026
**Eğitim Süresi:** 5 Gün
**Zorluk Seviyesi:** Başlangıç
**Durum:** Tamamlandı
