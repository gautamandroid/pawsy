import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/store/model/product_model.dart';
import 'package:pawsy/features/store/service/product_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final productServiceProvider = Provider<ProductService>((ref) {
  return ProductService(Supabase.instance.client);
});

final productsProvider =
    AsyncNotifierProvider<ProductsNotifier, List<ProductModel>>(
      ProductsNotifier.new,
    );

class ProductsNotifier extends AsyncNotifier<List<ProductModel>> {
  @override
  Future<List<ProductModel>> build() async {
    return ref.read(productServiceProvider).getProducts();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(productServiceProvider).getProducts(),
    );
  }

  void toggleFavorite(String productId) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(
      current
          .map(
            (product) => product.id == productId
                ? product.copyWith(isFavorite: !product.isFavorite)
                : product,
          )
          .toList(),
    );
  }
}
