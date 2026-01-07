import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.imgUrl});

  final String imgUrl;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const .all(SpaceSizing.medium8),
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const .all(Radius.circular(4)),
        ),
        child: Padding(
          padding: const .all(SpaceSizing.medium8),
          child: CachedNetworkImage(
            imageUrl: imgUrl,
            width: 80,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              height: 80,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: const .all(.circular(4)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
