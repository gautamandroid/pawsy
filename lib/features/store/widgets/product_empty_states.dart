import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';

class EmptyProductList extends StatelessWidget {
  const EmptyProductList({super.key, required this.selectedCategory});

  final StoreCategory? selectedCategory;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverToBoxAdapter(
      child: Padding(
        padding: const .all(SpaceSizing.xxLarge32),
        child: Center(
          child: Text(
            selectedCategory == null
                ? 'selectCategoryToViewProducts'.tr()
                : 'noProductsFoundInCategory'.tr(),
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: .6),
            ),
            textAlign: .center,
          ),
        ),
      ),
    );
  }
}
