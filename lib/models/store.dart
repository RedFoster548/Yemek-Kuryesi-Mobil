import '../utils/category_utils.dart';

class Store {
  final int id;
  final String name;
  final String category;
  final String image;
  final double rating;
  final int deliveryTime;
  final String description;

  const Store({
    required this.id,
    required this.name,
    required this.category,
    required this.image,
    this.rating = 4.5,
    this.deliveryTime = 25,
    this.description = '',
  });

  factory Store.fromJson(Map<String, dynamic> json) {
    final category = json['category'] as String;
    return Store(
      id: json['id'] as int,
      name: json['name'] as String,
      category: category,
      image: json['image'] as String? ?? getCategoryImagePath(category),
      rating: (json['rating'] as num?)?.toDouble() ?? 4.5,
      deliveryTime: json['deliveryTime'] as int? ?? 25,
      description: json['description'] as String? ?? '',
    );
  }
}
