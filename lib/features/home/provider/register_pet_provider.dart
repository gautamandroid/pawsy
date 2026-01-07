import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/home/local_data/pet_parser.dart';
import 'package:pawsy/features/home/models/register_pet_model.dart';
import 'package:pawsy/features/home/service/register_pet_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final registerPetServiceProvider = Provider<RegisterPetService>((ref) {
  return RegisterPetService(Supabase.instance.client);
});

final registerPetProvider =
    NotifierProvider<RegisterPetNotifier, AsyncValue<void>>(
      RegisterPetNotifier.new,
    );

class RegisterPetNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<void> submitPet({
    required String name,
    required String breed,
    required String description,
    required String category,
    required String gender,
    required int age,
    required double weight,
    required String location,
    required List<String> characteristics,
    required File image,
  }) async {
    if (state.isLoading) return;

    state = const AsyncLoading();

    try {
      final pet = _buildPetModel(
        name: name,
        breed: breed,
        description: description,
        category: category,
        gender: gender,
        age: age,
        weight: weight,
        location: location,
        characteristics: characteristics,
      );

      final service = ref.read(registerPetServiceProvider);
      await service.registerPet(pet, image);

      state = const AsyncData(null);
    } on StorageException catch (e, st) {
      state = AsyncError(Exception('failedToUploadImage: ${e.message}'), st);
    } on PostgrestException catch (e, st) {
      state = AsyncError(Exception('failedToSavePet: ${e.message}'), st);
    } catch (e, st) {
      state = AsyncError(Exception('unexpectedErrorOccurred'), st);
    }
  }

  RegisterPetModel _buildPetModel({
    required String name,
    required String breed,
    required String description,
    required String category,
    required String gender,
    required int age,
    required double weight,
    required String location,
    required List<String> characteristics,
  }) {
    final parsedCategory = PetParser.parseCategory(category);
    final parsedGender = PetParser.parseGender(gender);

    if (parsedCategory == null || parsedGender == null) {
      throw ArgumentError('Invalid pet data format');
    }

    return RegisterPetModel(
      name: name,
      breed: breed,
      description: description,
      category: parsedCategory,
      gender: parsedGender,
      age: age,
      weight: weight,
      location: location,
      characteristics: characteristics,
      imgUrl: '',
    );
  }
}
