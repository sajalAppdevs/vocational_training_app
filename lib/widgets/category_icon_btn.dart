import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../core/theme.dart';

class CategoryIconBtn extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;

  const CategoryIconBtn({
    super.key,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.lightGreen,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(category.icon, color: AppTheme.textDark, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            category.title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
