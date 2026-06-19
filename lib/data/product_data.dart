import 'dart:convert';

import '../models/product.dart';
import 'store_data.dart';

const String mockProductsJson = '''[
  {"id": 1, "storeId": 1, "name": "Cheddar Burger", "description": "Yoğun eritilmiş cheddar peyniri içeren klasik burger.", "price": 109.99, "category": "Burger", "rating": 4.6, "deliveryTime": 20},
  {"id": 2, "storeId": 1, "name": "Double Burger", "description": "İki adet köfte ve klasik garnitürlerle hazırlanan büyük boy burger.", "price": 119.99, "category": "Burger", "rating": 4.5, "deliveryTime": 22},
  {"id": 3, "storeId": 1, "name": "Whopper", "description": "Büyük boy susamlı ekmekte alevde pişmiş dana eti ve bol yeşillikli imza burger.", "price": 129.99, "category": "Burger", "rating": 4.8, "deliveryTime": 24},
  {"id": 4, "storeId": 1, "name": "Big King", "description": "Özel Big King sosu, peynir ve çift katlı köfteden oluşan popüler seçim.", "price": 124.99, "category": "Burger", "rating": 4.7, "deliveryTime": 21},
  {"id": 5, "storeId": 2, "name": "Big Mac", "description": "Üç katlı özel ekmeği, çift köftesi ve gizli Big Mac sosu ile sunulan ikonik burger.", "price": 114.99, "category": "Burger", "rating": 4.9, "deliveryTime": 18},
  {"id": 6, "storeId": 2, "name": "Quarter Pounder", "description": "Kalın dana eti köftesi, çift peynir ve turşu içeren dolgun burger.", "price": 119.99, "category": "Burger", "rating": 4.6, "deliveryTime": 19},
  {"id": 7, "storeId": 2, "name": "McChicken", "description": "Çıtır tavuk köftesi, marul ve özel mayonezli sosun birleşimi.", "price": 99.99, "category": "Burger", "rating": 4.4, "deliveryTime": 17},
  {"id": 8, "storeId": 2, "name": "Duble Köfteburger", "description": "Klasik köfteburger lezzetinin iki kat köfte ve peynirle sunulan versiyonu.", "price": 109.99, "category": "Burger", "rating": 4.5, "deliveryTime": 18},
  {"id": 9, "storeId": 3, "name": "Famous Star", "description": "Ateş fırınında pişmiş dana eti köftesi ve özel klasik soslu burger.", "price": 124.99, "category": "Burger", "rating": 4.7, "deliveryTime": 23},
  {"id": 10, "storeId": 3, "name": "Super Star", "description": "İki adet büyük boy dana eti köftesi ve çift peynirli doyurucu seçenek.", "price": 139.99, "category": "Burger", "rating": 4.8, "deliveryTime": 25},
  {"id": 11, "storeId": 3, "name": "Mantar Soslu Burger", "description": "Özel mantar sosu ve erimiş İsviçre peynirli gurme burger.", "price": 134.99, "category": "Burger", "rating": 4.6, "deliveryTime": 24},
  {"id": 12, "storeId": 4, "name": "Popchicken Burger", "description": "Özel baharatlarla marine edilmiş çıtır tavuk göğsü içeren burger.", "price": 104.99, "category": "Burger", "rating": 4.5, "deliveryTime": 20},
  {"id": 13, "storeId": 4, "name": "Duble Popchicken", "description": "İki kat çıtır tavuk etiyle hazırlanan büyük boy tavuk burger.", "price": 119.99, "category": "Burger", "rating": 4.6, "deliveryTime": 22},
  {"id": 14, "storeId": 4, "name": "Smoky XL Burger", "description": "İsli sos ve büyük boy çıtır tavuk eti içeren yoğun aromalı alternatif.", "price": 129.99, "category": "Burger", "rating": 4.7, "deliveryTime": 23},
  {"id": 15, "storeId": 5, "name": "Steak Burger", "description": "Kalın ve sulu steakhouse tarzı özel dana eti köfteli burger.", "price": 144.99, "category": "Burger", "rating": 4.8, "deliveryTime": 26},
  {"id": 16, "storeId": 5, "name": "Duble Ercan Burger", "description": "Çift kat kalın köfte ve yoğun karamelize soğan içeren büyük porsiyon.", "price": 154.99, "category": "Burger", "rating": 4.7, "deliveryTime": 27},
  {"id": 17, "storeId": 5, "name": "Mantarlı Burger", "description": "Izgara köfte üzerine kremsi mantar sosu dökülerek hazırlanan çeşit.", "price": 134.99, "category": "Burger", "rating": 4.6, "deliveryTime": 25},
  {"id": 18, "storeId": 6, "name": "Dublex Burger", "description": "İki adet katkısız dana eti köftesi ve özel sos içeren burger.", "price": 129.99, "category": "Burger", "rating": 4.5, "deliveryTime": 22},
  {"id": 19, "storeId": 6, "name": "Triplex Burger", "description": "Üç kat köfteli, maksimum doyuruculuk hedefleyen çok katlı burger.", "price": 159.99, "category": "Burger", "rating": 4.8, "deliveryTime": 28},
  {"id": 20, "storeId": 6, "name": "Mexicano Burger", "description": "Acı sos ve jalapeno biberi içeren acılı burger seçeneği.", "price": 124.99, "category": "Burger", "rating": 4.6, "deliveryTime": 24},

  {"id": 21, "storeId": 7, "name": "Bol Malzemeli", "description": "Sucuk, sosis, salam, mantar, mısır, biber ve zeytin içeren zengin klasik pizza.", "price": 149.99, "category": "Pizza", "rating": 4.7, "deliveryTime": 30},
  {"id": 22, "storeId": 7, "name": "Margarita", "description": "Bol pizza peyniri ve özel domates sosunun birleştiği sade lezzet.", "price": 119.99, "category": "Pizza", "rating": 4.5, "deliveryTime": 28},
  {"id": 23, "storeId": 7, "name": "Duble Pepperoni", "description": "Yoğun pepperoni dilimleri ve ekstra mozerella peynirli Amerikan tarzı pizza.", "price": 139.99, "category": "Pizza", "rating": 4.8, "deliveryTime": 30},
  {"id": 24, "storeId": 7, "name": "Konyalım", "description": "Türk damak tadına uygun kavurma ve özel baharatlar barındıran yerel pizza.", "price": 154.99, "category": "Pizza", "rating": 4.6, "deliveryTime": 32},
  {"id": 25, "storeId": 8, "name": "Supreme", "description": "Pepperoni, domates, yeşil biber, mantar, soğan ve sosisli imza karışım.", "price": 159.99, "category": "Pizza", "rating": 4.8, "deliveryTime": 33},
  {"id": 26, "storeId": 8, "name": "Pepperoni Lovers", "description": "Bol miktarda pepperoni dilimi ve erimiş peynir içeren popüler seçenek.", "price": 144.99, "category": "Pizza", "rating": 4.7, "deliveryTime": 31},
  {"id": 27, "storeId": 8, "name": "Veggie Lovers", "description": "Mantar, yeşil biber, mısır, soğan ve domatesli sebzeli pizza.", "price": 134.99, "category": "Pizza", "rating": 4.5, "deliveryTime": 30},
  {"id": 28, "storeId": 8, "name": "Et Severler", "description": "Sucuk, salam, sosis ve küp etlerle hazırlanan yoğun etli pizza.", "price": 169.99, "category": "Pizza", "rating": 4.9, "deliveryTime": 34},
  {"id": 29, "storeId": 9, "name": "Super Papa", "description": "Sucuk, salam, sosis, mantar, yeşil biber, siyah zeytin ve mısırlı özel pizza.", "price": 164.99, "category": "Pizza", "rating": 4.8, "deliveryTime": 33},
  {"id": 30, "storeId": 9, "name": "Little Italy", "description": "Pepperoni, İtalyan sosis, mantar ve siyah zeytinli klasik İtalyan tarifi.", "price": 149.99, "category": "Pizza", "rating": 4.7, "deliveryTime": 32},
  {"id": 31, "storeId": 9, "name": "All Pizza", "description": "Neredeyse tüm şarküteri ve sebze malzemelerinin bir arada sunulduğu en büyük karışım.", "price": 179.99, "category": "Pizza", "rating": 4.9, "deliveryTime": 35},
  {"id": 32, "storeId": 9, "name": "Tavuklu Barbekü", "description": "Izgara tavuk dilimleri, soğan, mantar ve tatlı barbekü soslu pizza.", "price": 154.99, "category": "Pizza", "rating": 4.6, "deliveryTime": 31},
  {"id": 33, "storeId": 10, "name": "Nefis Kenarlı Karışık", "description": "Kenarları özel peynir dolgulu, bol şarküteri malzemeli klasik pizza.", "price": 139.99, "category": "Pizza", "rating": 4.6, "deliveryTime": 29},
  {"id": 34, "storeId": 10, "name": "Sezar Spesiyal", "description": "Şerit sosis, mantar, mısır ve yeşil biberli şefin özel tarifi.", "price": 134.99, "category": "Pizza", "rating": 4.5, "deliveryTime": 28},
  {"id": 35, "storeId": 10, "name": "Peynir Şöleni", "description": "Dört farklı peynir çeşidinin harmanlandığı yoğun peynirli pizza.", "price": 129.99, "category": "Pizza", "rating": 4.7, "deliveryTime": 28},
  {"id": 36, "storeId": 11, "name": "Lazza Karışık", "description": "Sucuk, sosis, mantar, mısır ve yeşil biber içeren yerli zincir pizzası.", "price": 124.99, "category": "Pizza", "rating": 4.5, "deliveryTime": 27},
  {"id": 37, "storeId": 11, "name": "Kavurmalı", "description": "Geleneksel dana kavurma eti ve bol mozerellalı yöresel alternatif.", "price": 159.99, "category": "Pizza", "rating": 4.8, "deliveryTime": 32},
  {"id": 38, "storeId": 11, "name": "Tavuklu Barbekü", "description": "Didiklenmiş çıtır tavuk etleri ve barbekü soslu doyurucu pizza.", "price": 144.99, "category": "Pizza", "rating": 4.6, "deliveryTime": 30},

  {"id": 39, "storeId": 12, "name": "Et Döner Dürüm", "description": "Özel lavaşa sarılı, katkısız ve ince kesim dana et döner.", "price": 89.99, "category": "Döner", "rating": 4.7, "deliveryTime": 18},
  {"id": 40, "storeId": 12, "name": "İskender Döner", "description": "Pide yatağında et döner, üzerine sıcak tereyağı ve domates sosu.", "price": 149.99, "category": "Döner", "rating": 4.8, "deliveryTime": 25},
  {"id": 41, "storeId": 12, "name": "Duble Et Döner", "description": "Standart porsiyonun iki katı et içeren doyurucu porsiyon döner.", "price": 119.99, "category": "Döner", "rating": 4.6, "deliveryTime": 20},
  {"id": 42, "storeId": 12, "name": "Cheddarlı Dürüm Döner", "description": "Sıcak et dönerin erimiş cheddar peyniri ile birleştiği modern lezzet.", "price": 99.99, "category": "Döner", "rating": 4.5, "deliveryTime": 19},
  {"id": 43, "storeId": 13, "name": "Bursa İskender", "description": "Geleneksel sos, yoğurt ve tereyağı ile servis edilen imza yaprak döner.", "price": 159.99, "category": "Döner", "rating": 4.9, "deliveryTime": 26},
  {"id": 44, "storeId": 13, "name": "Çökertme Döner", "description": "Çıtır patates kibritleri üzerine et döner, yoğurt ve özel sos.", "price": 139.99, "category": "Döner", "rating": 4.7, "deliveryTime": 24},
  {"id": 45, "storeId": 13, "name": "Porsiyon Et Döner", "description": "Yanında pilav, domates ve biber ile sunulan klasik tabak döner.", "price": 129.99, "category": "Döner", "rating": 4.6, "deliveryTime": 22},
  {"id": 46, "storeId": 14, "name": "HD İskender", "description": "Markanın özel sosu ve hakiki tereyağı ile hazırlanan porsiyon iskender.", "price": 154.99, "category": "Döner", "rating": 4.8, "deliveryTime": 25},
  {"id": 47, "storeId": 14, "name": "Pilav Üstü Döner", "description": "Tereyağlı pirinç pilavı üzerinde servis edilen yaprak et döner.", "price": 134.99, "category": "Döner", "rating": 4.6, "deliveryTime": 23},
  {"id": 48, "storeId": 14, "name": "Tombik Ekmek Döner", "description": "Ağızda dağılan çıtır tombik pide arasında et döner.", "price": 94.99, "category": "Döner", "rating": 4.5, "deliveryTime": 18},
  {"id": 49, "storeId": 15, "name": "Soslu Tavuk Dürüm", "description": "Antakya usulü özel domates sosu ve mayonez içeren çıtır tavuk döner.", "price": 84.99, "category": "Döner", "rating": 4.6, "deliveryTime": 17},
  {"id": 50, "storeId": 15, "name": "Duble Tavuk Dürüm", "description": "İki kat tavuk eti ve bol sosla sarılan büyük boy dürüm.", "price": 99.99, "category": "Döner", "rating": 4.5, "deliveryTime": 19},
  {"id": 51, "storeId": 15, "name": "G Tombik Tavuk Döner", "description": "Soslu tavuk dönerin büyük boy tombik ekmek içinde sunumu.", "price": 94.99, "category": "Döner", "rating": 4.4, "deliveryTime": 18},
  {"id": 52, "storeId": 16, "name": "Hatay Usulü Dürüm", "description": "Bol özel sos, patates kızartması ve sarımsaklı mayonezli tavuk dürüm.", "price": 89.99, "category": "Döner", "rating": 4.7, "deliveryTime": 18},
  {"id": 53, "storeId": 16, "name": "Cheddarlı Tavuk Dürüm", "description": "Hatay soslu tavuk dönerin arasına erimiş cheddar peyniri eklenen çeşit.", "price": 94.99, "category": "Döner", "rating": 4.6, "deliveryTime": 19},
  {"id": 54, "storeId": 16, "name": "Közde Et Döner", "description": "Meşe odunu ateşinde yavaşça pişirilmiş yaprak et döner dürüm.", "price": 109.99, "category": "Döner", "rating": 4.8, "deliveryTime": 22},
  {"id": 55, "storeId": 17, "name": "Klasik Tavuk Dürüm", "description": "Çıtır lavaş arasında, hafif soslu ve patatesli tavuk döner.", "price": 79.99, "category": "Döner", "rating": 4.5, "deliveryTime": 16},
  {"id": 56, "storeId": 17, "name": "Paşa Spesiyal Dürüm", "description": "İçerisinde ekstra gizli baharat karışımı ve özel sos barındıran dürüm.", "price": 89.99, "category": "Döner", "rating": 4.6, "deliveryTime": 17},
  {"id": 57, "storeId": 17, "name": "Ekmek Arası Tavuk Döner", "description": "Yarım ekmek içerisine bolca doldurulmuş klasik tavuk döner.", "price": 74.99, "category": "Döner", "rating": 4.4, "deliveryTime": 15},

  {"id": 58, "storeId": 18, "name": "Adana Kebap", "description": "Acılı zırh kıyması ile hazırlanan ve kömür ateşinde pişirilen klasik kebap.", "price": 159.99, "category": "Kebap", "rating": 4.8, "deliveryTime": 30},
  {"id": 59, "storeId": 18, "name": "Urfa Kebap", "description": "Acısız, sadece özel baharatlar ve kıyma ile hazırlanan yumuşak içimli kebap.", "price": 154.99, "category": "Kebap", "rating": 4.7, "deliveryTime": 29},
  {"id": 60, "storeId": 18, "name": "Beyti Kebap", "description": "Lavaşa sarılıp dilimlenen kıymalı kebap, üzerine sos ve yoğurt ile servis edilir.", "price": 169.99, "category": "Kebap", "rating": 4.9, "deliveryTime": 32},
  {"id": 61, "storeId": 19, "name": "Ali Nazik Kebap", "description": "Süzme yoğurtlu ve sarımsaklı patlıcan yatağında sunulan zırh kebabı veya kuşbaşı et.", "price": 179.99, "category": "Kebap", "rating": 4.9, "deliveryTime": 33},
  {"id": 62, "storeId": 19, "name": "Fıstıklı Kebap", "description": "Antep fıstığı parçaları içeren, zırhtan çekilmiş özel kuzu kıyması kebabı.", "price": 189.99, "category": "Kebap", "rating": 4.8, "deliveryTime": 34},
  {"id": 63, "storeId": 19, "name": "Çöp Şiş", "description": "Küçük küpler halinde doğranmış, marine edilmiş kuzu etlerinin şişte hızlı pişimi.", "price": 149.99, "category": "Kebap", "rating": 4.6, "deliveryTime": 28},
  {"id": 64, "storeId": 19, "name": "Kuşbaşılı Kebap", "description": "Terbiyeli dana veya kuzu kuşbaşı etlerinin şişte kömür ateşinde pişmiş hali.", "price": 164.99, "category": "Kebap", "rating": 4.7, "deliveryTime": 30},
  {"id": 65, "storeId": 20, "name": "Oruk Kebabı", "description": "Kıyma, ince bulgur, nane ve özel baharatların yoğrulmasıyla yapılan Antep kebabı.", "price": 174.99, "category": "Kebap", "rating": 4.8, "deliveryTime": 31},
  {"id": 66, "storeId": 20, "name": "Patlıcanlı Kebap", "description": "Şişe bir et, bir patlıcan dilimi dizilerek kömürde yavaşça pişirilen kebap.", "price": 169.99, "category": "Kebap", "rating": 4.7, "deliveryTime": 32},
  {"id": 67, "storeId": 20, "name": "Küşleme", "description": "Kuzunun en yumuşak yerinden elde edilen, yağsız ve marine edilmiş premium et kebabı.", "price": 199.99, "category": "Kebap", "rating": 4.9, "deliveryTime": 35},
  {"id": 68, "storeId": 21, "name": "Beyti Sarma", "description": "İnce lavaşa sarılmış kebap dilimleri, domates sosu, tereyağı ve yoğurt ikilisi.", "price": 174.99, "category": "Kebap", "rating": 4.8, "deliveryTime": 31},
  {"id": 69, "storeId": 21, "name": "Karışık Kebap", "description": "Adana, Urfa, tavuk şiş ve dönerin tek bir tabakta buluştuğu zengin porsiyon.", "price": 199.99, "category": "Kebap", "rating": 4.9, "deliveryTime": 35},
  {"id": 70, "storeId": 21, "name": "Tavuk Şiş", "description": "Özel sosla marine edilmiş göğüs eti küplerinin şişte pişmiş versiyonu.", "price": 139.99, "category": "Kebap", "rating": 4.6, "deliveryTime": 27},
  {"id": 71, "storeId": 22, "name": "Haşhaş Kebabı", "description": "Sarımsak, maydanoz ve kırmızı biberle yoğrulan, zırhla çekilmiş koyun eti kebabı.", "price": 164.99, "category": "Kebap", "rating": 4.7, "deliveryTime": 30},
  {"id": 72, "storeId": 22, "name": "Domatesli Kebap", "description": "Şişte domates dilimleriyle birlikte pişirilerek sululuğu korunan kebap.", "price": 154.99, "category": "Kebap", "rating": 4.6, "deliveryTime": 29},
  {"id": 73, "storeId": 22, "name": "Yoğurtlu Kebap", "description": "Pide parçaları üzerine dizilen Adana veya Urfa kebabı, yoğurt ve sıcak tereyağı sosu.", "price": 169.99, "category": "Kebap", "rating": 4.8, "deliveryTime": 31},

  {"id": 74, "storeId": 23, "name": "Fıstıklı Baklava", "description": "İncecik açılmış çıtır yufka katmanları arasına bol Antep fıstığı konularak yapılan klasik şerbetli tatlı.", "price": 89.99, "category": "Tatlı", "rating": 4.9, "deliveryTime": 20},
  {"id": 75, "storeId": 23, "name": "Hafız Mustafa Spesiyal", "description": "Çikolata, fıstık ve özel krema dolgusuyla hazırlanan markaya özel modern tatlı.", "price": 79.99, "category": "Tatlı", "rating": 4.8, "deliveryTime": 18},
  {"id": 76, "storeId": 23, "name": "Trileçe", "description": "Üç farklı süt çeşidiyle ıslatılmış, üzeri karamel veya balkan soslu hafif kek tatlısı.", "price": 69.99, "category": "Tatlı", "rating": 4.7, "deliveryTime": 16},
  {"id": 77, "storeId": 23, "name": "Sütlaç", "description": "Üzeri fırınlanarak hafifçe kızartılmış, pirinçli geleneksel sütlü tatlı.", "price": 59.99, "category": "Tatlı", "rating": 4.6, "deliveryTime": 15},
  {"id": 78, "storeId": 24, "name": "Kesme Dondurmalı Baklava", "description": "Hakiki keçi sütlü kesme dondurma eşliğinde servis edilen sıcak fıstıklı baklava.", "price": 94.99, "category": "Tatlı", "rating": 4.9, "deliveryTime": 18},
  {"id": 79, "storeId": 24, "name": "Profiterol", "description": "İçi özel krema dolgulu hamur toplarının üzerine yoğun çikolata sosu dökülerek hazırlanan tatlı.", "price": 64.99, "category": "Tatlı", "rating": 4.7, "deliveryTime": 14},
  {"id": 80, "storeId": 24, "name": "Fıstıklı Kadayıf", "description": "Çıtır çıtır tel kadayıfın arasına bol Antep fıstığı konularak şerbetlenen geleneksel lezzet.", "price": 84.99, "category": "Tatlı", "rating": 4.8, "deliveryTime": 17},
  {"id": 81, "storeId": 24, "name": "Waffle", "description": "Taze pişmiş hamur üzerine mevsim meyveleri, sürülebilir çikolata ve dondurma eklenen tatlı.", "price": 74.99, "category": "Tatlı", "rating": 4.6, "deliveryTime": 15},
  {"id": 82, "storeId": 25, "name": "Kazandibi", "description": "Altı hafifçe yakılarak karamelize edilmiş, yoğun kıvamlı geleneksel sütlü tatlı.", "price": 64.99, "category": "Tatlı", "rating": 4.8, "deliveryTime": 16},
  {"id": 83, "storeId": 25, "name": "Keşkül", "description": "Bol süte badem, fıstık ve hindistan cevizi eklenerek hazırlanan hafif sütlü tatlı.", "price": 59.99, "category": "Tatlı", "rating": 4.6, "deliveryTime": 15},
  {"id": 84, "storeId": 25, "name": "Supangle", "description": "Altında küçük bir kek parçası barındıran, yoğun kakaolu ve çikolatalı puding.", "price": 54.99, "category": "Tatlı", "rating": 4.5, "deliveryTime": 14},
  {"id": 85, "storeId": 25, "name": "Profiterollü Pasta", "description": "Klasik pasta katmanlarının profiterol topları ve çikolata sosuyla birleştirilmiş hali.", "price": 79.99, "category": "Tatlı", "rating": 4.7, "deliveryTime": 17},
  {"id": 86, "storeId": 26, "name": "Fıstıklı Havuç Dilim", "description": "Havuç dilimi şeklinde kesilmiş, arasına kaymak konularak yenebilen büyük boy fıstıklı baklava.", "price": 99.99, "category": "Tatlı", "rating": 4.9, "deliveryTime": 20},
  {"id": 87, "storeId": 26, "name": "Kuru Baklava", "description": "Şerbet miktarı daha az, fıstık oranı daha yoğun olan ve daha uzun süre taze kalan baklava.", "price": 94.99, "category": "Tatlı", "rating": 4.8, "deliveryTime": 19},
  {"id": 88, "storeId": 26, "name": "Fıstıklı Şöbiyet", "description": "İçerisine özel süt kaymağı ve fıstık konularak muska şeklinde katlanan şerbetli tatlı.", "price": 89.99, "category": "Tatlı", "rating": 4.8, "deliveryTime": 18},
  {"id": 89, "storeId": 27, "name": "Çikolatalı Sufle", "description": "İçi akışkan, dışı sıcak kek kıvamında olan ve dondurma ile servis edilen çikolatalı tatlı.", "price": 74.99, "category": "Tatlı", "rating": 4.7, "deliveryTime": 16},
  {"id": 90, "storeId": 27, "name": "Mozaik Pasta", "description": "Bisküvi parçaları ve özel bitter çikolata sosunun dondurularak kalıp halinde kesilmesiyle yapılan tatlı.", "price": 64.99, "category": "Tatlı", "rating": 4.6, "deliveryTime": 14},
  {"id": 91, "storeId": 27, "name": "Fondü", "description": "Erimiş sıcak çikolata havuzuna taze meyve parçaları ve bisküviler batırılarak yenen eğlenceli seçenek.", "price": 84.99, "category": "Tatlı", "rating": 4.7, "deliveryTime": 15}
]''';

final List<Product> products = loadProductsFromMockJson();

List<Product> loadProductsFromMockJson() {
  final jsonList = jsonDecode(mockProductsJson) as List<dynamic>;
  return productsFromJson(jsonList);
}

List<String> categories = [
  'Tümü',
  'Burger',
  'Pizza',
  'Döner',
  'Tatlı',
  'Kebap',
];

List<Product> getProductsByCategory(String category) {
  if (category == 'Tümü') {
    return products;
  }
  return products.where((p) => p.category == category).toList();
}

List<Product> getProductsByStore(int storeId) {
  return products.where((p) => p.storeId == storeId).toList();
}

int getMenuItemCount(int storeId) {
  return getProductsByStore(storeId).length;
}

List<Product> filterProducts({
  String query = '',
  String category = 'Tümü',
}) {
  var result = getProductsByCategory(category);
  if (query.isEmpty) {
    return result;
  }
  final lowerQuery = query.toLowerCase();
  return result
      .where((product) =>
          product.name.toLowerCase().contains(lowerQuery) ||
          product.description.toLowerCase().contains(lowerQuery) ||
          (getStoreById(product.storeId)?.name.toLowerCase().contains(lowerQuery) ?? false))
      .toList();
}

List<Product> productsFromJson(List<dynamic> jsonList) {
  return jsonList
      .map((json) => Product.fromJson(json as Map<String, dynamic>))
      .toList();
}
