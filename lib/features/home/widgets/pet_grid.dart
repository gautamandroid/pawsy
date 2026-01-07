import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/features/home/local_data/pet_grid_info.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';

class PetGrid extends StatelessWidget {
  const PetGrid({super.key, required this.pets});

  final List<PetModel> pets;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      sliver: SliverGrid.builder(
        itemCount: 2,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: SpaceSizing.large16,
          crossAxisSpacing: SpaceSizing.large16,
        ),
        itemBuilder: (context, index) {
          final pet = pets[index];
          return _PetGridItem(
            item: PetGridInfo(
              name: pet.name,
              imgUrl: pet.imgUrl,
              age: pet.age,
              weight: pet.weight,
              genderIcon: pet.gender == PetGender.male
                  ? Icons.male
                  : Icons.female,
              onTap: () => context.showPetDescriptionModal(pet: pet),
            ),
          ).appAnimate(index: index);
        },
      ),
    );
  }
}

class _PetGridItem extends StatelessWidget {
  const _PetGridItem({required this.item});

  final PetGridInfo item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: item.onTap,
      child: Card(
        child: Padding(
          padding: const .all(SpaceSizing.medium8),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const .all(.circular(SpaceSizing.small4)),
                  child: Container(
                    child: CachedNetworkImage(
                      imageUrl: item.imgUrl,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const .all(SpaceSizing.small6),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(item.name, style: theme.textTheme.headlineSmall),
                        const SizedBox(height: SpaceSizing.tiny2),
                        Text(
                          '${item.age} ${'years'.tr()}',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSecondary.withValues(
                              alpha: .6,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      item.genderIcon,
                      size: SpaceSizing.xLarge26,
                      color: theme.colorScheme.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
