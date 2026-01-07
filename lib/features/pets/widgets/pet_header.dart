import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';

class PetHeader extends StatelessWidget {
  const PetHeader({super.key, required this.name, required this.location});

  final String name;
  final String location;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverToBoxAdapter(
      child: Padding(
        padding: const .symmetric(horizontal: SpaceSizing.large16),
        child: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Column(
              crossAxisAlignment: .start,
              children: [
                const SizedBox(height: SpaceSizing.medium8),
                Text(
                  name,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontSize: SpaceSizing.large22,
                  ),
                ),
                const SizedBox(height: SpaceSizing.small6),
                Row(
                  spacing: SpaceSizing.small4,
                  children: [
                    Icon(
                      Icons.location_on,
                      size: SpaceSizing.large18,
                      color: theme.colorScheme.onSurface.withValues(alpha: .6),
                    ),
                    Text(
                      location,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: .6,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: SpaceSizing.medium12),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
