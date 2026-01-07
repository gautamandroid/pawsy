import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';
import 'package:pawsy/features/profile/favorite/provider/favorite_provider.dart';
import 'package:pawsy/features/profile/widgets/dismissible_widget.dart';

class FavoritePetSliverList extends ConsumerWidget {
  const FavoritePetSliverList({super.key, required this.favoritePets});

  final List<PetModel> favoritePets;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const .all(SpaceSizing.large16),
          sliver: SliverList.separated(
            itemCount: favoritePets.length,
            itemBuilder: (context, index) {
              final pet = favoritePets[index];
              return DismissibleWidget(
                key: ValueKey(pet.id),

                widget: _FavoriteListItem(pet: pet),
                onDismissed: () => ref
                    .read(favoriteOperationProvider.notifier)
                    .togglePet(pet.id),
              ).appAnimate(index: index);
            },
            separatorBuilder: (_, _) =>
                const SizedBox(height: SpaceSizing.medium12),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: SpaceSizing.xLarge24)),
      ],
    );
  }
}

class _FavoriteListItem extends StatelessWidget {
  const _FavoriteListItem({required this.pet});

  final PetModel pet;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: .circular(SpaceSizing.medium8),
        onTap: () => print('tap'),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const .only(
                topLeft: .circular(SpaceSizing.medium8),
                bottomLeft: .circular(SpaceSizing.medium8),
              ),
              child: CachedNetworkImage(
                imageUrl: pet.imgUrl,
                width: 120,
                height: 120,
                fit: .cover,
              ),
            ),
            const SizedBox(width: SpaceSizing.medium12),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(pet.name, style: theme.textTheme.headlineMedium),
                  Text(
                    pet.breed,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: .6),
                    ),
                  ),
                  const SizedBox(height: SpaceSizing.medium8),
                  Row(
                    children: [
                      Icon(
                        Icons.pets,
                        size: SpaceSizing.large16,
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: .6,
                        ),
                      ),
                      const SizedBox(width: SpaceSizing.small4),
                      Text(
                        '${pet.age} ${'years'.tr()}',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(width: SpaceSizing.medium12),
                      Icon(
                        pet.gender == PetGender.male
                            ? Icons.male
                            : Icons.female,
                        size: SpaceSizing.xLarge26,
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: .6,
                        ),
                      ),
                      Text(pet.gender.name, style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
