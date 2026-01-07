import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/features/home/local_data/pet_characteristics.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';

class PetChips extends StatelessWidget {
  const PetChips({super.key, required this.pet});

  final PetModel pet;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (pet.characteristics.isEmpty) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }

    return SliverToBoxAdapter(
      child: Padding(
        padding: const .symmetric(horizontal: SpaceSizing.large16),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            const SizedBox(height: SpaceSizing.xxLarge32),
            Row(
              spacing: SpaceSizing.small6,
              children: [
                Transform.rotate(
                  angle: 6,
                  child: Icon(
                    Icons.pets,
                    size: SpaceSizing.xLarge24,
                    color: theme.colorScheme.primary,
                  ),
                ),
                Text(
                  'petCharacteristics'.tr(),
                  style: theme.textTheme.headlineMedium,
                ),
              ],
            ),
            const SizedBox(height: SpaceSizing.medium12),
            Wrap(
              spacing: SpaceSizing.medium8,
              children: pet.characteristics
                  .map(
                    (characteristic) => Chip(
                      label: Text(
                        PetCharacteristics.getTranslatedValue(characteristic),
                        style: theme.textTheme.bodyMedium,
                      ),
                      backgroundColor: theme.colorScheme.onPrimaryContainer,
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
