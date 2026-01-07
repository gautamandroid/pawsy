import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/home/models/register_lost_pet.dart';
import 'package:pawsy/features/home/service/register_lost_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final registerLostPetServiceProvider = Provider<RegisterLostPetService>((ref) {
  return RegisterLostPetService(Supabase.instance.client);
});

final registerLostPetProvider =
    NotifierProvider<RegisterLostPetNotifier, AsyncValue<void>>(
      RegisterLostPetNotifier.new,
    );

class RegisterLostPetNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() {
    return const AsyncData(null);
  }

  Future<void> registerLostPet(
    RegisterLostPetModel lostPet,
    File imageFile,
  ) async {
    if (state.isLoading) return;
    state = const AsyncLoading();

    try {
      final service = ref.read(registerLostPetServiceProvider);
      await service.registerLostPet(lostPet, imageFile);
      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e.toString(), StackTrace.current);
    }
  }

  void reset() {
    state = const AsyncData(null);
  }
}
