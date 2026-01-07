import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';

class PetDescription extends StatelessWidget {
  const PetDescription({
    super.key,
    required this.description,
    required this.petName,
  });

  final String description;
  final String petName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
                  '${'aboutThePet'.tr()} $petName',
                  style: theme.textTheme.headlineMedium,
                ),
              ],
            ),
            const SizedBox(height: SpaceSizing.medium12),
            SizedBox(
              width: .infinity,
              child: Card(
                child: Padding(
                  padding: const .all(SpaceSizing.large16),
                  child: Text(description, style: theme.textTheme.bodyLarge),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
