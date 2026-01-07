import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/home/models/volunteer_model.dart';
import 'package:pawsy/features/home/service/register_volunteer_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final registerVolunteerServiceProvider = Provider<RegisterVolunteerService>((
  ref,
) {
  return RegisterVolunteerService(Supabase.instance.client);
});

final registerVolunteerProvider =
    NotifierProvider<RegisterVolunteerNotifier, AsyncValue<void>>(
      RegisterVolunteerNotifier.new,
    );

class RegisterVolunteerNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() {
    return const AsyncData(null);
  }

  Future<void> registerVolunteer(VolunteerModel volunteer) async {
    if (state.isLoading) return;
    state = const AsyncLoading();

    try {
      final service = ref.read(registerVolunteerServiceProvider);
      await service.registerVolunteer(volunteer);
      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e.toString(), StackTrace.current);
    }
  }

  void reset() {
    state = const AsyncData(null);
  }
}
