import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';
import 'package:pawsy/features/pets/service/pet_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final petServiceProvider = Provider<PetService>((ref) {
  return PetService(Supabase.instance.client);
});

final petsProvider = AsyncNotifierProvider<PetsNotifier, List<PetModel>>(
  PetsNotifier.new,
);

class PetsNotifier extends AsyncNotifier<List<PetModel>> {
  @override
  Future<List<PetModel>> build() async {
    return _fetchPets();
  }

  Future<List<PetModel>> _fetchPets() async {
    final service = ref.read(petServiceProvider);
    try {
      return await service.getPets();
    } catch (e) {
      throw Exception('Failed to fetch pets: ${e.toString()}');
    }
  }

  /// Refresh the pets list
  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchPets());
  }

  /// Toggle favorite status locally
  void toggleFavorite(String petId) {
    if (state is! AsyncData) return;
    final pets = (state as AsyncData<List<PetModel>>).value;
    final index = pets.indexWhere((pet) => pet.id == petId);
    if (index != -1) {
      pets[index].isFavorite = !pets[index].isFavorite;
      state = AsyncData([...pets]);
    }
  }
}
