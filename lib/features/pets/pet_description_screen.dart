import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/theme/pawsy_colors.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/auth/provider/auth_state_provider.dart';
import 'package:pawsy/features/pets/local_data/local_data.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';
import 'package:pawsy/features/pets/widgets/contact_form.dart';
import 'package:pawsy/features/pets/widgets/pet_chips.dart';
import 'package:pawsy/features/pets/widgets/pet_description.dart';
import 'package:pawsy/features/pets/widgets/pet_header.dart';
import 'package:pawsy/features/profile/favorite/provider/favorite_provider.dart';

class PetDescriptionScreen extends StatelessWidget {
  const PetDescriptionScreen({super.key, required this.pet});

  final PetModel pet;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(pet.name)),
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                _PetImage(pet: pet),
                PetHeader(name: pet.name, location: pet.location),
                const SliverToBoxAdapter(
                  child: SizedBox(height: SpaceSizing.medium12),
                ),
                _PetCards(pet: pet),
                PetDescription(description: pet.description, petName: pet.name),
                PetChips(pet: pet),
              ],
            ).appAnimate(index: 0),
          ),
          _ContactButton(petId: pet.id),
        ],
      ),
    );
  }
}

class _ContactButton extends StatelessWidget {
  const _ContactButton({required this.petId});

  final String petId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const .all(SpaceSizing.large16),
        child: SizedBox(
          width: .infinity,
          child: AppFilledButton(
            onPressed: () => _onContactPressed(context),
            btnColor: theme.colorScheme.primary,
            textColor: theme.colorScheme.onPrimaryContainer,
            label: 'contactOwner',
          ),
        ),
      ),
    );
  }

  void _onContactPressed(BuildContext context) {
    context.showWoltModalSheet(
      context: context,
      pages: [ContactForm(petId: petId)],
    );
  }
}

class _PetCards extends StatelessWidget {
  const _PetCards({required this.pet});

  final PetModel pet;

  @override
  Widget build(BuildContext context) {
    final petInfoItems = PetInfoMapper.fromPet(pet);

    return SliverPadding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: Row(
          children: [
            Expanded(child: _PetInfoCard(item: petInfoItems[0], index: 0)),
            const SizedBox(width: SpaceSizing.medium12),
            Expanded(child: _PetInfoCard(item: petInfoItems[1], index: 1)),
            const SizedBox(width: SpaceSizing.medium12),
            Expanded(child: _PetInfoCard(item: petInfoItems[2], index: 2)),
          ],
        ),
      ),
    );
  }
}

class _PetImage extends ConsumerWidget {
  const _PetImage({required this.pet});

  final PetModel pet;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isAuthenticated = ref.watch(isAuthenticatedProvider);

    return SliverToBoxAdapter(
      child: Stack(
        clipBehavior: .none,
        children: [
          Padding(
            padding: const .all(SpaceSizing.large16),
            child: ClipRRect(
              borderRadius: .circular(6),
              child: CachedNetworkImage(
                imageUrl: pet.imgUrl,
                height: 260,
                width: .infinity,
                fit: .cover,
              ),
            ),
          ),
          Visibility(
            visible: isAuthenticated,
            child: Positioned(
              bottom: 0,
              right: 26,
              child: Consumer(
                builder: (context, ref, child) {
                  final isFavorited = ref.watch(isPetFavoritedProvider(pet.id));
                  final operationState = ref.watch(favoriteOperationProvider);
                  final isLoading = operationState.isLoading(pet.id);

                  return AppIconButton(
                    icon: isFavorited ? Icons.favorite : Icons.favorite_border,
                    backgroundColor: isFavorited
                        ? theme.colorScheme.error
                        : theme.colorScheme.primary,
                    variant: AppIconButtonVariant.outlined,
                    iconColor: theme.colorScheme.onPrimaryContainer,
                    onPressed: isLoading ? null : () => _onFavoritePressed(ref),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onFavoritePressed(WidgetRef ref) {
    ref.read(favoriteOperationProvider.notifier).togglePet(pet.id);
  }
}

class _PetInfoCard extends StatelessWidget {
  const _PetInfoCard({required this.item, required this.index});

  final PetInfoItem item;
  final int index;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Stack(
      children: [
        Container(
          height: 90,
          width: .infinity,
          decoration: BoxDecoration(
            gradient: item.gradient,
            borderRadius: .circular(SpaceSizing.medium8),
          ),
          padding: const .all(SpaceSizing.medium12),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Container(
                padding: const .all(SpaceSizing.small6),
                decoration: BoxDecoration(
                  color: theme.colorScheme.onPrimaryContainer.withValues(
                    alpha: .25,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  item.icon,
                  size: SpaceSizing.large20,
                  color: PawsyColors.neutralLight,
                ),
              ),
              const SizedBox(height: SpaceSizing.small6),
              Text(
                item.value,
                maxLines: 2,
                textAlign: .center,
                overflow: .ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: PawsyColors.neutralLight,
                  fontWeight: .w600,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: -5,
          right: -5,
          child: Transform.rotate(
            angle: 5.5,
            child: const Icon(Icons.pets, size: 34, color: Colors.white24),
          ),
        ),
      ],
    );
  }
}
