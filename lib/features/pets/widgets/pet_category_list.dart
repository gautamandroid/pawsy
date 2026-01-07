import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/text_constants.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';

class PetCategoriesList extends StatelessWidget {
  const PetCategoriesList({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final PetCategory selectedCategory;
  final void Function(PetCategory) onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: Row(
          children: [
            _PetCategoryCard(
              title: 'dogs',
              imgUrl: TextConstants.dogImage1,
              isSelected: selectedCategory == PetCategory.dogs,
              onTap: () => onCategorySelected(PetCategory.dogs),
            ),
            const SizedBox(width: SpaceSizing.large16),
            _PetCategoryCard(
              title: 'cats',
              imgUrl: TextConstants.catImage,
              isSelected: selectedCategory == PetCategory.cats,
              onTap: () => onCategorySelected(PetCategory.cats),
            ),
          ],
        ),
      ),
    );
  }
}

class _PetCategoryCard extends StatelessWidget {
  const _PetCategoryCard({
    required this.title,
    required this.imgUrl,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final String imgUrl;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            color: theme.colorScheme.secondary,
            borderRadius: .circular(SpaceSizing.medium8),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: isSelected
                  ? [theme.colorScheme.primary, theme.colorScheme.primary]
                  : [theme.colorScheme.secondary, const Color(0xFF4A3F3F)],
            ),
          ),
          child: Stack(
            clipBehavior: .none,
            children: [
              Positioned(
                left: SpaceSizing.small6,
                bottom: SpaceSizing.large20,
                child: Padding(
                  padding: const .all(SpaceSizing.large16),
                  child: Text(
                    title.tr(),
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: theme.colorScheme.onPrimaryContainer,
                      fontSize: SpaceSizing.large22,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Image.asset(imgUrl, height: 140, fit: .cover),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
