import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/pets/service/contact_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final contactServiceProvider = Provider<ContactService>((ref) {
  return ContactService(Supabase.instance.client);
});

final contactProvider = NotifierProvider<ContactNotifier, AsyncValue<void>>(
  ContactNotifier.new,
);

class ContactNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() {
    return const AsyncData(null);
  }

  Future<void> submitContactMessage({
    required String petId,
    required String fullName,
    required String email,
    required String phone,
  }) async {
    if (state.isLoading) return;
    state = const AsyncLoading();

    try {
      final service = ref.read(contactServiceProvider);
      await service.submitContactMessage(
        petId: petId,
        fullName: fullName,
        email: email,
        phone: phone,
      );

      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      rethrow;
    }
  }
}
