import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/auth/login/service/login_service.dart';
import 'package:pawsy/features/store/cart/provider/cart_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final loginServiceProvider = Provider<LoginService>((ref) {
  return LoginService(Supabase.instance.client);
});

final loginProvider = NotifierProvider<LoginNotifier, AsyncValue<void>>(
  LoginNotifier.new,
);

class LoginNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() {
    return const AsyncData(null);
  }

  Future<void> login({required String email, required String password}) async {
    state = const AsyncLoading();

    try {
      final service = ref.read(loginServiceProvider);
      await service.login(email: email, password: password);
      await _refreshCartAfterLogin();
      state = const AsyncData(null);
    } on AuthException catch (e) {
      state = AsyncError(e.message, StackTrace.current);
    } catch (_) {
      state = AsyncError('invalidEmailOrPassword'.tr(), StackTrace.current);
    }
  }

  Future<void> signOut() async {
    state = const AsyncLoading();

    try {
      final service = ref.read(loginServiceProvider);
      await service.signOut();
      await _clearCartAfterSignOut();
      state = const AsyncData(null);
    } catch (_) {
      state = AsyncError('failedToSignOut'.tr(), StackTrace.current);
    }
  }

  Future<void> _refreshCartAfterLogin() async {
    try {
      await ref.read(cartNotifierProvider.notifier).refresh();
    } catch (_) {
      // If anything goes wrong while refreshing the cart, we don't want
      // to fail the whole login flow – surface it only via cart UI.
    }
  }

  Future<void> _clearCartAfterSignOut() async {
    try {
      final cartService = ref.read(cartServiceProvider);
      await cartService.clearCart();
      ref.invalidate(cartNotifierProvider);
    } catch (_) {
      // Ignore cart reset failures during sign-out.
    }
  }
}
