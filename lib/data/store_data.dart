import 'dart:convert';

import '../models/store.dart';

const String mockStoresJson = '''[
  {"id": 1, "name": "Burger King", "category": "Burger", "rating": 4.7, "deliveryTime": 22, "description": "Alevde pişmiş dana eti burgerleri"},
  {"id": 2, "name": "McDonald's", "category": "Burger", "rating": 4.8, "deliveryTime": 18, "description": "Dünyaca ünlü fast food menüsü"},
  {"id": 3, "name": "Carl's Jr.", "category": "Burger", "rating": 4.6, "deliveryTime": 24, "description": "Ateş fırınında pişmiş premium burgerler"},
  {"id": 4, "name": "Popeyes", "category": "Burger", "rating": 4.5, "deliveryTime": 21, "description": "Baharatlı çıtır tavuk burgerler"},
  {"id": 5, "name": "Ercan Burger", "category": "Burger", "rating": 4.7, "deliveryTime": 26, "description": "Steakhouse tarzı kalın köfte burgerler"},
  {"id": 6, "name": "Burger Yiyelim", "category": "Burger", "rating": 4.6, "deliveryTime": 23, "description": "Katkısız dana eti çok katlı burgerler"},
  {"id": 7, "name": "Domino's Pizza", "category": "Pizza", "rating": 4.7, "deliveryTime": 30, "description": "Hızlı teslimat ve bol malzemeli pizzalar"},
  {"id": 8, "name": "Pizza Hut", "category": "Pizza", "rating": 4.8, "deliveryTime": 32, "description": "İmza karışım ve pepperoni severler menüsü"},
  {"id": 9, "name": "Papa John's", "category": "Pizza", "rating": 4.7, "deliveryTime": 31, "description": "Kaliteli malzemeli Amerikan pizzası"},
  {"id": 10, "name": "Little Caesars", "category": "Pizza", "rating": 4.5, "deliveryTime": 28, "description": "Peynir dolgulu kenarlı ve özel tarifler"},
  {"id": 11, "name": "Pizza Lazza", "category": "Pizza", "rating": 4.6, "deliveryTime": 29, "description": "Yerli zincir, kavurmalı ve barbekü pizzalar"},
  {"id": 12, "name": "Kasap Döner", "category": "Döner", "rating": 4.7, "deliveryTime": 20, "description": "Katkısız ince kesim et döner"},
  {"id": 13, "name": "Baydöner", "category": "Döner", "rating": 4.8, "deliveryTime": 24, "description": "Bursa iskender ve çökertme döner"},
  {"id": 14, "name": "HD Döner", "category": "Döner", "rating": 4.7, "deliveryTime": 23, "description": "HD iskender ve pilav üstü döner"},
  {"id": 15, "name": "Öncü Döner", "category": "Döner", "rating": 4.6, "deliveryTime": 18, "description": "Antakya usulü soslu tavuk döner"},
  {"id": 16, "name": "Hot Döner", "category": "Döner", "rating": 4.7, "deliveryTime": 19, "description": "Hatay usulü ve közde et döner"},
  {"id": 17, "name": "Paşa Döner", "category": "Döner", "rating": 4.5, "deliveryTime": 16, "description": "Klasik tavuk dürüm ve spesiyel soslar"},
  {"id": 18, "name": "Köfteci Yusuf", "category": "Kebap", "rating": 4.8, "deliveryTime": 30, "description": "Adana, Urfa ve beyti kebap çeşitleri"},
  {"id": 19, "name": "Bedri Usta Kebap", "category": "Kebap", "rating": 4.9, "deliveryTime": 31, "description": "Ali nazik, fıstıklı kebap ve çöp şiş"},
  {"id": 20, "name": "Develi Kebap", "category": "Kebap", "rating": 4.8, "deliveryTime": 32, "description": "Oruk kebabı, patlıcanlı kebap ve küşleme"},
  {"id": 21, "name": "HD İskender & HD Kebap", "category": "Kebap", "rating": 4.7, "deliveryTime": 30, "description": "Beyti sarma ve karışık kebap tabağı"},
  {"id": 22, "name": "Tike Kebap", "category": "Kebap", "rating": 4.7, "deliveryTime": 29, "description": "Haşhaş kebabı ve yoğurtlu kebap"},
  {"id": 23, "name": "Hafız Mustafa 1864", "category": "Tatlı", "rating": 4.9, "deliveryTime": 18, "description": "Baklava, trileçe ve geleneksel tatlılar"},
  {"id": 24, "name": "Mado", "category": "Tatlı", "rating": 4.8, "deliveryTime": 16, "description": "Dondurmalı baklava, profiterol ve waffle"},
  {"id": 25, "name": "Bolulu Hasan Usta", "category": "Tatlı", "rating": 4.8, "deliveryTime": 16, "description": "Kazandibi, keşkül ve sütlü tatlılar"},
  {"id": 26, "name": "Faruk Güllüoğlu", "category": "Tatlı", "rating": 4.9, "deliveryTime": 19, "description": "Fıstıklı baklava ve şöbiyet çeşitleri"},
  {"id": 27, "name": "Kahve Dünyası", "category": "Tatlı", "rating": 4.7, "deliveryTime": 15, "description": "Sufle, mozaik pasta ve fondü"}
]''';

final List<Store> stores = loadStoresFromMockJson();

List<Store> loadStoresFromMockJson() {
  final jsonList = jsonDecode(mockStoresJson) as List<dynamic>;
  return jsonList
      .map((json) => Store.fromJson(json as Map<String, dynamic>))
      .toList();
}

List<Store> getStoresByCategory(String category) {
  if (category == 'Tümü') {
    return stores;
  }
  return stores.where((s) => s.category == category).toList();
}

Store? getStoreById(int id) {
  for (final store in stores) {
    if (store.id == id) {
      return store;
    }
  }
  return null;
}