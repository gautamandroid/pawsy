import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/error_section.dart';
import 'package:pawsy/common/widgets/shimmer_loading.dart';
import 'package:pawsy/features/store/provider/product_provider.dart';
import 'package:pawsy/features/store/widgets/product_empty_states.dart';
import 'package:pawsy/features/store/widgets/product_sliver_list.dart';

class ProductList extends ConsumerWidget {
  const ProductList({super.key, this.selectedCategory});

  final StoreCategory? selectedCategory;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productsProvider);

    return SliverPadding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      sliver: productsAsync.when(
        data: (products) {
          final filteredProducts = (selectedCategory == null
              ? products
              : products.where((p) => p.category == selectedCategory));

          if (filteredProducts.isEmpty) {
            return EmptyProductList(selectedCategory: selectedCategory);
          }

          return ProductSliverList(filteredProducts: filteredProducts);
        },
        loading: () => const SliverToBoxAdapter(
          child: SizedBox(height: 140, child: ShimmerLoading()),
        ),
        error: (error, stack) => ErrorSection(
          title: 'productErrorTitle',
          buttonText: 'productErrorBtnText',
          onTap: () => ref.refresh(productsProvider),
        ),
      ),
    );
  }
}
