import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/features/store/cart/model/cart_model.dart';
import 'package:pawsy/features/store/checkout/widgets/summary_empty.dart';
import 'package:pawsy/features/store/model/product_model.dart';

class SummaryProductList extends StatelessWidget {
  const SummaryProductList({super.key, required this.products});

  final List<CartModel> products;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const SummaryEmpty();
    }

    return SliverPadding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      sliver: SliverList.separated(
        separatorBuilder: (_, _) =>
            const SizedBox(height: SpaceSizing.medium12),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final cartItem = products[index];
          final product = cartItem.product;

          return _CartItem(
            key: ValueKey(product.id),
            product: product,
            quantity: cartItem.quantity,
            totalPrice: product.price * cartItem.quantity,
          ).appAnimate(index: index);
        },
      ),
    );
  }
}

class _CartItem extends StatelessWidget {
  const _CartItem({
    super.key,
    required this.product,
    required this.quantity,
    required this.totalPrice,
  });

  final ProductModel product;
  final int quantity;
  final double totalPrice;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const .symmetric(horizontal: 2),
      child: Padding(
        padding: const .all(SpaceSizing.medium8),
        child: Row(
          children: [
            Container(
              padding: const .all(SpaceSizing.small4),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: .circular(SpaceSizing.small4),
              ),
              child: CachedNetworkImage(
                imageUrl: product.imgUrl,
                width: 80,
                height: 80,
                fit: .cover,
              ),
            ),
            const SizedBox(width: SpaceSizing.medium12),
            Expanded(
              child: Column(
                mainAxisSize: .min,
                crossAxisAlignment: .start,
                children: [
                  Text(
                    product.name,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: .w600,
                    ),
                    maxLines: 1,
                    overflow: .ellipsis,
                  ),
                  Text(
                    '${'cartQty'.tr()}: ${quantity.toString()}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: .6),
                    ),
                    maxLines: 2,
                    overflow: .ellipsis,
                  ),
                  const SizedBox(height: SpaceSizing.small4),
                  Text(
                    '\$${totalPrice.toStringAsFixed(2)}',
                    style: theme.textTheme.headlineSmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
