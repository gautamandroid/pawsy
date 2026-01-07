import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/auth/provider/auth_state_provider.dart';
import 'package:pawsy/features/profile/service/profile_service.dart';
import 'package:pawsy/features/store/checkout/model/delivery_model.dart';
import 'package:pawsy/features/store/checkout/provider/checkout_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final profileServiceProvider = Provider(
  (ref) => ProfileService(Supabase.instance.client),
);

final profileProvider = NotifierProvider<ProfileNotifier, AsyncValue<bool?>>(
  ProfileNotifier.new,
);

class ProfileNotifier extends Notifier<AsyncValue<bool?>> {
  late final ProfileService _service;

  @override
  AsyncValue<bool?> build() {
    _service = ref.read(profileServiceProvider);
    return const AsyncData(null);
  }

  Future<void> updateProfile({
    String? email,
    String? name,
    String? phone,
  }) async {
    state = const AsyncLoading();
    try {
      final emailChanged = await _service.updateProfile(
        email: email,
        name: name,
        phone: phone,
      );
      state = AsyncData(emailChanged);

      ref.invalidate(currentUserProvider);
    } on AuthException catch (e, stackTrace) {
      state = AsyncError(e.message, stackTrace);
    } catch (e, stackTrace) {
      state = AsyncError('failedToUpdateProfile'.tr(), stackTrace);
    }
  }

  Future<void> updateDeliveryAddress(
    DeliveryModel address, {
    String? fullName,
  }) async {
    state = const AsyncLoading();
    try {
      await _service.updateDeliveryAddress(address, fullName: fullName);
      state = const AsyncData(false);

      ref.invalidate(currentUserProvider);
      ref.invalidate(deliveryAddressProvider);
    } on AuthException catch (e, stackTrace) {
      state = AsyncError(e.message, stackTrace);
    } catch (e, stackTrace) {
      state = AsyncError('failedToUpdateProfile'.tr(), stackTrace);
    }
  }

  void reset() => state = const AsyncData(null);
}
