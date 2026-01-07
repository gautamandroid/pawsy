import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';
import 'package:pawsy/features/profile/favorite/provider/favorite_provider.dart';
import 'package:pawsy/features/profile/favorite/widgets/pet_card.dart';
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
                widget: PetCard(
                  pet: pet,
                  onTap: () => context.showPetDescriptionModal(pet: pet),
                ),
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
