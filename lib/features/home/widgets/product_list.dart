import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/loading_heart.dart';
import 'package:pawsy/features/store/model/product_model.dart';

class ProductListView extends StatelessWidget {
  const ProductListView({super.key, required this.latestProducts});

  final List<ProductModel> latestProducts;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260,
      child: ListView.separated(
        padding: const .symmetric(horizontal: SpaceSizing.large16),
        scrollDirection: .horizontal,
        itemCount: latestProducts.length,
        separatorBuilder: (_, _) => const SizedBox(width: SpaceSizing.large16),
        itemBuilder: (context, index) {
          final product = latestProducts[index];

          return _LatestProductListItem(
            product: product,
            onTap: () => context.showProductDescriptionFromModel(product),
          ).appAnimate(index: index);
        },
      ),
    );
  }
}

class _LatestProductListItem extends StatelessWidget {
  const _LatestProductListItem({required this.product, required this.onTap});

  final ProductModel product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 220,
        child: Card(
          margin: const .symmetric(vertical: 4),
          child: Padding(
            padding: const .all(SpaceSizing.medium8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const .all(.circular(SpaceSizing.small4)),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                      ),
                      child: Padding(
                        padding: const .all(SpaceSizing.large16),
                        child: product.imgUrl.isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: product.imgUrl,
                                width: double.infinity,
                                fit: .fitHeight,
                                placeholder: (context, url) =>
                                    const LoadingHeart(size: 20),
                                errorWidget: (context, url, error) =>
                                    const Center(
                                      child: Icon(Icons.image_not_supported),
                                    ),
                              )
                            : const Center(
                                child: Icon(Icons.image_not_supported),
                              ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const .all(SpaceSizing.small6),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        product.name,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                        maxLines: 2,
                        overflow: .ellipsis,
                      ),
                      const SizedBox(height: SpaceSizing.small4),
                      _PriceAndRating(product: product),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PriceAndRating extends StatelessWidget {
  const _PriceAndRating({required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(
          '\$${product.price.toStringAsFixed(2)}',
          style: textTheme.headlineSmall,
        ),
        Row(
          children: [
            const Icon(Icons.star, size: 20, color: Colors.amber),
            const SizedBox(width: SpaceSizing.small4),
            Text(
              product.rating.toStringAsFixed(1),
              style: textTheme.bodyLarge?.copyWith(fontWeight: .w600),
            ),
          ],
        ),
      ],
    );
  }
}
