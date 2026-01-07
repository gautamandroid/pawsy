import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/widgets/error_section.dart';
import 'package:pawsy/features/home/widgets/pet_empty_states.dart';
import 'package:pawsy/features/home/widgets/pet_grid.dart';
import 'package:pawsy/features/pets/provider/pet_provider.dart';

class HomePetGridList extends ConsumerWidget {
  const HomePetGridList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final petsAsync = ref.watch(petsProvider);

    return petsAsync.when(
      data: (pets) {
        if (pets.isEmpty) {
          return const EmptyGrid();
        }
        return PetGrid(pets: pets);
      },
      loading: () => const PetLoading(),
      error: (error, stack) => ErrorSection(
        title: 'petGridErrorTitle',
        buttonText: 'petGridErrorBtnText',
        onTap: () => ref.refresh(petsProvider),
      ),
    );
  }
}
