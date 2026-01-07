import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/shimmer_loading.dart';

class ErrorProducts extends StatelessWidget {
  const ErrorProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const .symmetric(vertical: SpaceSizing.xLarge24),
        child: Text(
          'productErrorTitle'.tr(),
          style: theme.textTheme.bodyLarge,
          textAlign: .center,
        ),
      ),
    );
  }
}

class EmptyProducts extends StatelessWidget {
  const EmptyProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const .symmetric(vertical: SpaceSizing.xLarge24),
        child: Text(
          'nothingToSniffHereYet'.tr(),
          style: theme.textTheme.bodyLarge,
        ),
      ),
    );
  }
}

class ProductLoading extends StatelessWidget {
  const ProductLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ListView.separated(
        padding: const .symmetric(horizontal: SpaceSizing.large16),
        scrollDirection: .horizontal,
        itemCount: 2,
        separatorBuilder: (_, _) => const SizedBox(width: SpaceSizing.large16),
        itemBuilder: (context, index) {
          return const SizedBox(
            width: 220,
            child: ShimmerLoading(),
          ).appAnimate(index: index);
        },
      ),
    );
  }
}
