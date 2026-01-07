import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/home/models/found_pet_model.dart';
import 'package:pawsy/features/home/service/register_found_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final registerFoundPetServiceProvider = Provider<RegisterFoundPetService>((
  ref,
) {
  return RegisterFoundPetService(Supabase.instance.client);
});

final registerFoundPetProvider =
    NotifierProvider<RegisterFoundPetNotifier, AsyncValue<void>>(
      RegisterFoundPetNotifier.new,
    );

class RegisterFoundPetNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() {
    return const AsyncData(null);
  }

  Future<void> registerFoundPet(FoundPetModel foundPet) async {
    if (state.isLoading) return;
    state = const AsyncLoading();

    try {
      final service = ref.read(registerFoundPetServiceProvider);
      await service.registerFoundPet(foundPet);
      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e.toString(), StackTrace.current);
    }
  }

  void reset() {
    state = const AsyncData(null);
  }
}
