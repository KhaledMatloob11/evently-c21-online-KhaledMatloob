import 'package:evently_c21_online/core/extensions/context_extension.dart';
import 'package:evently_c21_online/core/extensions/widget_extension.dart';
import 'package:evently_c21_online/data/models/category_model.dart';
import 'package:flutter/material.dart';

class CategoriesTabBar extends StatelessWidget {
  const CategoriesTabBar({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    this.padding,
  });

  final List<CategoryModel> categories;
  final CategoryModel selectedCategory;
  final ValueChanged<CategoryModel> onCategorySelected;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        separatorBuilder: (_, __) => 8.horizontalSpacing,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category.id == selectedCategory.id;

          return InkWell(
            onTap: () => onCategorySelected(category),
            borderRadius: BorderRadius.circular(24),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? context.colors.primary
                    : context.colors.surface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isSelected
                      ? context.colors.primary
                      : context.colors.outline,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    category.icon,
                    size: 18,
                    color: isSelected
                        ? context.colors.onPrimary
                        : context.colors.primary,
                  ),
                  6.horizontalSpacing,
                  Text(
                    category.getLocalizedName(context),
                    style: context.bodyMedium?.copyWith(
                      color: isSelected
                          ? context.colors.onPrimary
                          : context.colors.onSurface,
                      fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}