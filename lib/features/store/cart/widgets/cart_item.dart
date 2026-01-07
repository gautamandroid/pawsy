import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/features/store/cart/widgets/qty_selector.dart';
import 'package:pawsy/features/store/model/product_model.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,
    required this.product,
    required this.quantity,
    required this.cartItemId,
    required this.onQuantityChanged,
  });

  final ProductModel product;
  final int quantity;
  final int cartItemId;
  final ValueChanged<int> onQuantityChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final totalPrice = product.price * quantity;
    return Card(
      margin: const .symmetric(horizontal: SpaceSizing.tiny2),
      child: InkWell(
        onTap: () => context.showProductDescriptionFromModel(product),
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
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: SpaceSizing.medium12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name.tr(),
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: .w600,
                      ),
                      maxLines: 1,
                      overflow: .ellipsis,
                    ),
                    Text(
                      '${'cartQty'.tr()}: $quantity',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: .6,
                        ),
                      ),
                      maxLines: 2,
                      overflow: .ellipsis,
                    ),
                    const SizedBox(height: SpaceSizing.small4),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          '\$${totalPrice.toStringAsFixed(2)}',
                          style: theme.textTheme.headlineSmall,
                        ),
                        QuantitySelector(
                          quantity: quantity,
                          onQuantityChanged: onQuantityChanged,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
