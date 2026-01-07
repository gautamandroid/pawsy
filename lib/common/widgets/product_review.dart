import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';

class ProductReview extends StatelessWidget {
  const ProductReview({super.key, required this.price, required this.rating});

  final String price;
  final String rating;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(price, style: textTheme.headlineSmall),
        Padding(
          padding: const .only(right: SpaceSizing.large16),
          child: Row(
            children: [
              const Icon(
                Icons.star,
                size: SpaceSizing.large20,
                color: Colors.amber,
              ),
              const SizedBox(width: SpaceSizing.small4),
              Text(
                rating,
                style: textTheme.bodyLarge?.copyWith(fontWeight: .w600),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
