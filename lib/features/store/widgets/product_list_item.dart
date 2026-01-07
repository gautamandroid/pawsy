import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/favorite_section.dart';
import 'package:pawsy/common/widgets/product_img.dart';
import 'package:pawsy/common/widgets/product_review.dart';
import 'package:pawsy/features/auth/provider/auth_state_provider.dart';
import 'package:pawsy/features/profile/favorite/provider/favorite_provider.dart';
import 'package:pawsy/features/store/model/product_model.dart';

class ProductListItem extends ConsumerWidget {
  const ProductListItem({
    super.key,
    required this.product,
    required this.onTap,
  });

  final ProductModel product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isAuthenticated = ref.watch(isAuthenticatedProvider);
    return Card(
      child: InkWell(
        borderRadius: .circular(SpaceSizing.medium8),
        onTap: onTap,
        child: Row(
          children: [
            ProductImage(imgUrl: product.imgUrl),
            const SizedBox(width: SpaceSizing.medium12),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          product.name,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: .w600,
                          ),
                          maxLines: 1,
                          overflow: .ellipsis,
                        ),
                      ),
                      Visibility(
                        visible: isAuthenticated,
                        child: Padding(
                          padding: const .only(right: SpaceSizing.large16),
                          child: Consumer(
                            builder: (context, ref, child) {
                              final isFavorited = ref.watch(
                                isProductFavoritedProvider(product.id),
                              );
                              final operationState = ref.watch(
                                favoriteOperationProvider,
                              );
                              final isLoading = operationState.isLoading(
                                product.id,
                              );

                              return FavoriteSection(
                                isLoading: isLoading,
                                onTap: () => ref
                                    .read(favoriteOperationProvider.notifier)
                                    .toggleProduct(product.id),
                                isFavorited: isFavorited,
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    product.brand,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: .6),
                    ),
                    maxLines: 2,
                    overflow: .ellipsis,
                  ),
                  const SizedBox(height: SpaceSizing.medium8),
                  ProductReview(
                    price: '\$${product.price.toStringAsFixed(2)}',
                    rating: product.rating.toStringAsFixed(1),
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
