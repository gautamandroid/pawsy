import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/favorite_section.dart';
import 'package:pawsy/features/auth/provider/auth_state_provider.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';
import 'package:pawsy/features/pets/provider/pet_provider.dart';
import 'package:pawsy/features/pets/widgets/pet_empty_states.dart';
import 'package:pawsy/features/profile/favorite/local_data/extensions.dart';
import 'package:pawsy/features/profile/favorite/provider/favorite_provider.dart';

class PetList extends ConsumerWidget {
  const PetList({super.key, required this.selectedCategory});

  final PetCategory selectedCategory;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final petsAsync = ref.watch(petsProvider);

    return petsAsync.when(
      data: (pets) {
        final filteredPets = pets
            .where((pet) => pet.category == selectedCategory)
            .toList();

        if (filteredPets.isEmpty) return const EmptyList();

        return _PetSliverList(filteredPets: filteredPets);
      },
      loading: () => const LoadingState(),
      error: (error, _) => ErrorState(ref: ref),
    );
  }
}

class _PetSliverList extends StatelessWidget {
  const _PetSliverList({required this.filteredPets});

  final List<PetModel> filteredPets;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      sliver: SliverList.separated(
        itemCount: filteredPets.length,
        itemBuilder: (context, index) {
          final pet = filteredPets[index];
          return _PetListCard(
            pet: pet,
            onTap: () => context.showPetDescriptionModal(pet: pet),
          ).appAnimate(index: index);
        },
        separatorBuilder: (_, _) =>
            const SizedBox(height: SpaceSizing.medium12),
      ),
    );
  }
}

class _PetListCard extends ConsumerWidget {
  const _PetListCard({required this.pet, this.onTap});

  final PetModel pet;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isAuthenticated = ref.watch(isAuthenticatedProvider);
    return Card(
      child: InkWell(
        borderRadius: .circular(SpaceSizing.medium8),
        onTap: onTap,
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
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(pet.name, style: theme.textTheme.headlineMedium),
                      Visibility(
                        visible: isAuthenticated,
                        child: Consumer(
                          builder: (context, ref, child) {
                            final isAuthenticated = ref.watch(
                              isAuthenticatedProvider,
                            );
                            if (!isAuthenticated) {
                              return const SizedBox.shrink();
                            }

                            final isFavorited = ref.watch(
                              isPetFavoritedProvider(pet.id),
                            );
                            final operationState = ref.watch(
                              favoriteOperationProvider,
                            );
                            final isLoading = operationState.isLoading(pet.id);

                            return Padding(
                              padding: const .only(right: SpaceSizing.large16),
                              child: FavoriteSection(
                                isLoading: isLoading,
                                onTap: () => ref
                                    .read(favoriteOperationProvider.notifier)
                                    .togglePet(pet.id),
                                isFavorited: isFavorited,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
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
                        color: theme.colorScheme.secondary,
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
                        size: SpaceSizing.large20,
                        color: theme.colorScheme.secondary,
                      ),
                      Text(
                        pet.gender.displayName.tr(),
                        style: theme.textTheme.bodyMedium,
                      ),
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
