import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/headers.dart';
import 'package:pawsy/features/home/widgets/home_empty_states.dart';
import 'package:pawsy/features/home/widgets/product_list.dart';
import 'package:pawsy/features/store/provider/product_provider.dart';

class ProductSliverList extends ConsumerWidget {
  const ProductSliverList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productsProvider);

    return SliverList(
      delegate: SliverChildListDelegate([
        Padding(
          padding: const .symmetric(horizontal: SpaceSizing.large16),
          child: HomeHeader(
            title: 'latestProducts',
            onTap: () => context.goToTab(AppRoutes.store),
          ),
        ),
        const SizedBox(height: SpaceSizing.medium8),
        productsAsync.when(
          data: (products) {
            final latestProducts = products.take(6).toList();

            if (latestProducts.isEmpty) {
              return const EmptyProducts();
            }

            return ProductListView(latestProducts: latestProducts);
          },
          loading: () => const ProductLoading(),
          error: (error, _) => const ErrorProducts(),
        ),
      ]),
    );
  }
}
