import 'package:flutter/material.dart';

import '../data/store_data.dart';
import '../widgets/store_card.dart';

/// Kategori seçildiğinde o kategorideki mağazaları listeler.
class CategoryDetailScreen extends StatelessWidget {
  final String categoryName;

  const CategoryDetailScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final categoryStores = getStoresByCategory(categoryName);

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        backgroundColor: Colors.orange,
      ),
      body: categoryStores.isEmpty
          ? Center(
              child: Text(
                'Bu kategoride mağaza yok',
                style: TextStyle(color: Colors.grey[600], fontSize: 16),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.72,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: categoryStores.length,
              itemBuilder: (context, index) {
                return StoreCard(store: categoryStores[index]);
              },
            ),
    );
  }
}
