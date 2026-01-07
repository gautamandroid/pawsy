import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/product_img.dart';
import 'package:pawsy/common/widgets/product_review.dart';
import 'package:pawsy/features/profile/favorite/provider/favorite_provider.dart';
import 'package:pawsy/features/profile/widgets/dismissible_widget.dart';
import 'package:pawsy/features/store/model/product_model.dart';

class FavoriteProductSliverList extends ConsumerWidget {
  const FavoriteProductSliverList({super.key, required this.favoriteProducts});

  final List<ProductModel> favoriteProducts;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const .all(SpaceSizing.large16),
          sliver: SliverList.separated(
            itemCount: favoriteProducts.length,
            itemBuilder: (context, index) {
              final product = favoriteProducts[index];

              return DismissibleWidget(
                key: ValueKey(product.id),
                widget: _FavoriteListItem(
                  imgUrl: product.imgUrl,
                  title: product.name,
                  brand: product.brand,
                  price: product.price.toString(),
                  rating: product.rating.toString(),
                  onTap: () => context.showProductDescriptionFromModel(product),
                ),
                onDismissed: () => ref
                    .read(favoriteOperationProvider.notifier)
                    .toggleProduct(product.id),
              ).appAnimate(index: index);
            },
            separatorBuilder: (_, _) =>
                const SizedBox(height: SpaceSizing.medium12),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: SpaceSizing.xLarge24)),
      ],
    );
  }
}

class _FavoriteListItem extends StatelessWidget {
  const _FavoriteListItem({
    required this.imgUrl,
    required this.title,
    required this.brand,
    required this.price,
    required this.rating,
    required this.onTap,
  });

  final String imgUrl;
  final String title;
  final String brand;
  final String price;
  final String rating;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: .circular(SpaceSizing.medium8),
        onTap: onTap,
        child: Row(
          children: [
            ProductImage(imgUrl: imgUrl),
            const SizedBox(width: SpaceSizing.medium12),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: .w600,
                    ),
                    maxLines: 1,
                    overflow: .ellipsis,
                  ),
                  Text(
                    brand,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: .6),
                    ),
                    maxLines: 2,
                    overflow: .ellipsis,
                  ),
                  const SizedBox(height: SpaceSizing.medium8),
                  ProductReview(price: '\$$price', rating: rating),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
