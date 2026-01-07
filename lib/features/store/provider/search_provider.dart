import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/store/model/product_model.dart';
import 'package:pawsy/features/store/provider/product_provider.dart';

class SearchQueryNotifier extends Notifier<String> {
  Timer? _debounce;

  @override
  String build() {
    ref.onDispose(() {
      _debounce?.cancel();
    });
    return '';
  }

  void setQuery(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      state = query;
    });
  }

  void clear() {
    _debounce?.cancel();
    state = '';
  }
}

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(
  SearchQueryNotifier.new,
);

final searchProductsProvider = FutureProvider.autoDispose
    .family<List<ProductModel>, String>((ref, query) async {
      if (query.trim().length < 3) return [];
      final productService = ref.read(productServiceProvider);
      return productService.searchProducts(query);
    });
