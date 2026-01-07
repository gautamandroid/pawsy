import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/auth/register/service/register_service.dart';
import 'package:pawsy/features/store/cart/provider/cart_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final registerServiceProvider = Provider<RegisterService>((ref) {
  return RegisterService(Supabase.instance.client);
});

final registerProvider = NotifierProvider<RegisterNotifier, AsyncValue<void>>(
  RegisterNotifier.new,
);

class RegisterNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() {
    return const AsyncData(null);
  }

  Future<void> register({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();

    try {
      final service = ref.read(registerServiceProvider);
      await service.registerWithEmailPassword(email: email, password: password);
      await _refreshCartAfterRegistration();
      state = const AsyncData(null);
    } on AuthException catch (e) {
      state = AsyncError(e.message, StackTrace.current);
    } catch (_) {
      state = AsyncError('registrationFailed'.tr(), StackTrace.current);
    }
  }

  void reset() {
    state = const AsyncData(null);
  }

  Future<void> _refreshCartAfterRegistration() async {
    try {
      await ref.read(cartNotifierProvider.notifier).refresh();
    } catch (_) {
      // If anything goes wrong while refreshing the cart, we don't want
      // to fail the whole signup flow – surface it only via cart UI.
    }
  }
}
