import '../utils/category_utils.dart';

class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String image;
  final String category;
  final int storeId;
  final double rating;
  final int deliveryTime; // dakika cinsinden

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
    required this.storeId,
    this.rating = 4.5,
    this.deliveryTime = 30,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final category = json['category'] as String;
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      image: json['image'] as String? ?? getCategoryImagePath(category),
      category: category,
      storeId: json['storeId'] as int,
      rating: (json['rating'] as num?)?.toDouble() ?? 4.5,
      deliveryTime: json['deliveryTime'] as int? ?? 30,
    );
  }
}
