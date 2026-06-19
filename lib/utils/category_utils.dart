import 'package:flutter/material.dart';

/// Kategoriye göre restoran/ürün ikonu
IconData getCategoryIcon(String category) {
  switch (category) {
    case 'Burger':
      return Icons.lunch_dining;
    case 'Pizza':
      return Icons.local_pizza;
    case 'Döner':
      return Icons.kebab_dining;
    case 'Tatlı':
      return Icons.cake;
    case 'Kebap':
      return Icons.outdoor_grill;
    default:
      return Icons.restaurant;
  }
}

Color getCategoryColor(String category) {
  switch (category) {
    case 'Burger':
      return const Color(0xFFE65100);
    case 'Pizza':
      return const Color(0xFFC62828);
    case 'Döner':
      return const Color(0xFF6D4C41);
    case 'Tatlı':
      return const Color(0xFF8D6E63);
    case 'Kebap':
      return const Color(0xFFBF360C);
    default:
      return Colors.orange;
  }
}

/// Kategoriye göre varsayılan görsel yolu
String getCategoryImagePath(String category) {
  switch (category) {
    case 'Burger':
      return 'assets/foods/hasburger.jpg';
    case 'Pizza':
      return 'assets/foods/haspizza.jpg';
    case 'Döner':
      return 'assets/foods/hasdöner.jpg';
    case 'Tatlı':
      return 'assets/foods/hastatlı.jpg';
    case 'Kebap':
      return 'assets/foods/haskebap.jpg';
    default:
      return '';
  }
}
