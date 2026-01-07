import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/auth/provider/auth_state_provider.dart';
import 'package:pawsy/features/profile/provider/profile_provider.dart';
import 'package:pawsy/features/profile/service/profile_service.dart';
import 'package:pawsy/features/store/checkout/model/checkout_model.dart';
import 'package:pawsy/features/store/checkout/model/delivery_model.dart';
import 'package:pawsy/features/store/checkout/service/checkout_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final checkoutServiceProvider = Provider<CheckoutService>((ref) {
  final supabase = Supabase.instance.client;
  return CheckoutService(supabase);
});

final deliveryAddressProvider =
    AsyncNotifierProvider<DeliveryAddressNotifier, DeliveryModel?>(
      DeliveryAddressNotifier.new,
    );

final checkoutNotifierProvider = AsyncNotifierProvider<CheckoutNotifier, void>(
  CheckoutNotifier.new,
);

final ordersProvider =
    AsyncNotifierProvider<OrdersNotifier, List<CheckoutModel>>(
      OrdersNotifier.new,
    );

class DeliveryAddressNotifier extends AsyncNotifier<DeliveryModel?> {
  late final ProfileService _service;

  @override
  Future<DeliveryModel?> build() async {
    _service = ref.read(profileServiceProvider);
    return _service.fetchDeliveryAddress();
  }

  Future<void> save(DeliveryModel address, {String? fullName}) async {
    state = AsyncData(address);

    try {
      await _service.updateDeliveryAddress(address, fullName: fullName);

      try {
        final fetchedAddress = await _service.fetchDeliveryAddress();
        state = AsyncData(fetchedAddress);
      } catch (e) {
        state = AsyncData(address);
      }

      ref.invalidate(currentUserProvider);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }
}

class CheckoutNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<CheckoutModel> createOrder(CheckoutModel order) async {
    final service = ref.read(checkoutServiceProvider);
    state = const AsyncLoading();

    try {
      final createdOrder = await service.createOrder(order);
      state = const AsyncData(null);
      ref.invalidate(ordersProvider);
      return createdOrder;
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
      rethrow;
    }
  }
}

class OrdersNotifier extends AsyncNotifier<List<CheckoutModel>> {
  @override
  Future<List<CheckoutModel>> build() async {
    final service = ref.read(checkoutServiceProvider);
    return service.fetchOrders();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final service = ref.read(checkoutServiceProvider);
      return service.fetchOrders();
    });
  }
}
