import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/home/service/donation_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final donationServiceProvider = Provider<DonationService>((ref) {
  return DonationService(Supabase.instance.client);
});

final donationProvider = NotifierProvider<DonationNotifier, AsyncValue<void>>(
  DonationNotifier.new,
);

class DonationNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() {
    return const AsyncData(null);
  }

  Future<void> donate({required double amount, required String email}) async {
    if (state.isLoading) return;
    state = const AsyncLoading();

    try {
      final service = ref.read(donationServiceProvider);
      await service.donate(amount: amount, email: email);
      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e.toString(), StackTrace.current);
    }
  }

  void reset() {
    state = const AsyncData(null);
  }
}
