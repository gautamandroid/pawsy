import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';

class CategoryGrid extends StatelessWidget {
  const CategoryGrid({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final StoreCategory? selectedCategory;
  final ValueChanged<StoreCategory> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    final categories = StoreCategory.values;

    return SliverPadding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      sliver: SliverGrid.builder(
        itemCount: categories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: SpaceSizing.large16,
          crossAxisSpacing: SpaceSizing.large16,
        ),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = selectedCategory == category;

          return CategoryItem(
            title: category.displayName,
            imgUrl: category.imageAsset,
            bgColor: category.bgColor,
            isSelected: isSelected,
            onTap: () => onCategorySelected(category),
          ).appAnimate(index: index);
        },
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.title,
    required this.imgUrl,
    required this.bgColor,
    required this.onTap,
    this.isSelected = false,
  });

  final String title;
  final String imgUrl;
  final Color bgColor;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: .circular(SpaceSizing.medium8),
        side: isSelected
            ? BorderSide(color: theme.primaryColor, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: .circular(SpaceSizing.medium8),
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const .all(SpaceSizing.medium8),
                child: ClipRRect(
                  borderRadius: const .all(.circular(4)),
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: theme.colorScheme.surface),
                    child: Padding(
                      padding: const .all(SpaceSizing.medium8),
                      child: Image.asset(
                        imgUrl,
                        width: .infinity,
                        fit: .fitHeight,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const .symmetric(horizontal: SpaceSizing.medium12),
              child: Text(
                title.tr(),
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: .w600,
                  color: isSelected
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurface,
                ),
              ),
            ),
            const SizedBox(height: SpaceSizing.medium8),
          ],
        ),
      ),
    );
  }
}
