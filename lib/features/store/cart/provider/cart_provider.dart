import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/store/cart/model/cart_model.dart';
import 'package:pawsy/features/store/cart/service/cart_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final cartServiceProvider = Provider<CartService>((ref) {
  final supabase = Supabase.instance.client;
  return CartService(supabase);
});

final cartNotifierProvider =
    AsyncNotifierProvider<CartNotifier, List<CartModel>>(CartNotifier.new);

final cartTotalQuantityProvider = Provider<int>((ref) {
  return ref.watch(
    cartNotifierProvider.select(
      (state) => state.maybeWhen(
        data: (items) => items.fold<int>(0, (sum, item) => sum + item.quantity),
        orElse: () => 0,
      ),
    ),
  );
});

final cartItemProvider = Provider.family<CartModel?, int>((ref, id) {
  return ref.watch(
    cartNotifierProvider.select(
      (state) => state.maybeWhen(
        data: (items) => items.firstWhereOrNull((e) => e.id == id),
        orElse: () => null,
      ),
    ),
  );
});

/// Number of distinct items (cart lines), ignoring quantity.
final cartDistinctItemCountProvider = Provider<int>((ref) {
  final cartState = ref.watch(cartNotifierProvider);

  return cartState.maybeWhen(data: (items) => items.length, orElse: () => 0);
});

final cartTotalPriceProvider = Provider<double>((ref) {
  final cartState = ref.watch(cartNotifierProvider);

  return cartState.maybeWhen(
    data: (items) => items.fold<double>(
      0,
      (sum, item) => sum + (item.product.price * item.quantity),
    ),
    orElse: () => 0,
  );
});

class CartNotifier extends AsyncNotifier<List<CartModel>> {
  CartService get _service => ref.read(cartServiceProvider);

  Future<void> _migrateIfNeeded() async {
    try {
      await _service.migrateLocalCartToSupabase();
    } catch (_) {
      // If migration fails, continue - don't block the UI
    }
  }

  @override
  Future<List<CartModel>> build() async {
    await _migrateIfNeeded();
    final cartItems = await _service.fetchCart();
    return cartItems;
  }

  Future<void> refresh() async {
    await _migrateIfNeeded();
    state = await AsyncValue.guard(_service.fetchCart);
  }

  Future<void> addItem(String productId, int quantity) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      await _service.addToCart(productId, quantity);
      return await _service.fetchCart();
    });
  }

  Future<void> clearCart() async {
    final currentCart = state.value;

    state = const AsyncValue.data([]);

    try {
      await _service.clearCart();
    } catch (e) {
      if (currentCart != null) {
        state = AsyncValue.data(currentCart);
      }
      await refresh();
      rethrow;
    }
  }

  Future<void> removeItem(int cartItemId) async {
    final currentCart = state.value;
    if (currentCart == null) {
      await _service.removeFromCart(cartItemId);
      await refresh();
      return;
    }

    final updatedCart = currentCart
        .where((item) => item.id != cartItemId)
        .toList();
    state = AsyncValue.data(updatedCart);

    try {
      await _service.removeFromCart(cartItemId);
    } catch (e) {
      state = AsyncValue.data(currentCart);
      await refresh();
      rethrow;
    }
  }

  Future<void> updateItemQuantity({
    required int cartItemId,
    required int quantity,
  }) async {
    final currentCart = state.value;
    if (currentCart == null) {
      await _service.updateQuantity(cartItemId, quantity);
      await refresh();
      return;
    }

    final index = currentCart.indexWhere((item) => item.id == cartItemId);
    if (index == -1 || currentCart[index].quantity == quantity) return;

    // Optimistic update - create new list with updated item
    final updatedItem = CartModel(
      id: currentCart[index].id,
      product: currentCart[index].product,
      quantity: quantity,
      createdAt: currentCart[index].createdAt,
      updatedAt: DateTime.now(),
    );

    final updatedCart = [
      ...currentCart.sublist(0, index),
      updatedItem,
      ...currentCart.sublist(index + 1),
    ];

    state = AsyncValue.data(updatedCart);

    try {
      await _service.updateQuantity(cartItemId, quantity);
    } catch (e) {
      await refresh();
      rethrow;
    }
  }
}
