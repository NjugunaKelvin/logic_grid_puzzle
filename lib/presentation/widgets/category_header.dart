import 'package:flutter/material.dart';

class CategoryHeader extends StatelessWidget {
  final List<String> categories;
  final List<String> items;

  const CategoryHeader({
    super.key,
    required this.categories,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Categories & Items',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                ...categories.map((category) => _buildCategoryChip(category)),
                ...items.map((item) => _buildItemChip(item)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String category) {
    return Chip(
      label: Text(
        category,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: Colors.blue[700],
    );
  }

  Widget _buildItemChip(String item) {
    return Chip(
      label: Text(item),
      backgroundColor: Colors.grey[200],
    );
  }
}