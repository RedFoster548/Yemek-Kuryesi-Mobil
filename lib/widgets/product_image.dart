import 'package:flutter/material.dart';
import '../utils/category_utils.dart';

/// Kategoriye göre restoran/ürün görseli gösterir.
class ProductImage extends StatelessWidget {
  final String imagePath;
  final String category;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  const ProductImage({
    super.key,
    required this.imagePath,
    required this.category,
    this.width,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final color = getCategoryColor(category);
    final icon = getCategoryIcon(category);
    final iconSize = (height ?? width ?? 80) * 0.45;

    Widget child;
    if (imagePath.isNotEmpty) {
      child = Image.asset(
        imagePath,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          width: width,
          height: height,
          color: color.withValues(alpha: 0.15),
          child: Icon(
            icon,
            color: color,
            size: iconSize.clamp(28.0, 72.0),
          ),
        ),
      );
    } else {
      child = Container(
        width: width,
        height: height,
        color: color.withValues(alpha: 0.15),
        child: Icon(
          icon,
          color: color,
          size: iconSize.clamp(28.0, 72.0),
        ),
      );
    }

    if (borderRadius == null) {
      return child;
    }
    return ClipRRect(
      borderRadius: borderRadius!,
      child: child,
    );
  }
}
