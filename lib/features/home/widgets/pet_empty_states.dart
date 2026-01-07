import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/shimmer_loading.dart';

class PetLoading extends StatelessWidget {
  const PetLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      sliver: SliverGrid.builder(
        itemCount: 2,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: SpaceSizing.large16,
          crossAxisSpacing: SpaceSizing.large16,
        ),
        itemBuilder: (context, index) =>
            const ShimmerLoading().appAnimate(index: index),
      ),
    );
  }
}

class EmptyGrid extends StatelessWidget {
  const EmptyGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 200,
        child: Center(
          child: Text(
            'petEmptyGridTitle'.tr(),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ),
    );
  }
}
