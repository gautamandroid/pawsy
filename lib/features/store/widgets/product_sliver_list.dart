import 'package:flutter/material.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/features/store/model/product_model.dart';
import 'package:pawsy/features/store/widgets/product_list_item.dart';

class ProductSliverList extends StatelessWidget {
  const ProductSliverList({super.key, required this.filteredProducts});

  final Iterable<ProductModel> filteredProducts;

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: filteredProducts.length,
      itemBuilder: (context, index) {
        final product = filteredProducts.elementAt(index);
        return ProductListItem(
          product: product,
          onTap: () => context.showProductDescriptionFromModel(product),
        ).appAnimate(index: index);
      },
      separatorBuilder: (_, _) => const SizedBox(height: SpaceSizing.medium12),
    );
  }
}
