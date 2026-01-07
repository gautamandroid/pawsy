import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/shimmer_loading.dart';
import 'package:pawsy/features/pets/provider/pet_provider.dart';

class LoadingState extends StatelessWidget {
  const LoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      sliver: SliverList.separated(
        itemCount: 6,
        itemBuilder: (context, index) => SizedBox(
          height: 120,
          child: const ShimmerLoading().appAnimate(index: index),
        ),
        separatorBuilder: (_, _) =>
            const SizedBox(height: SpaceSizing.medium12),
      ),
    );
  }
}

class ErrorState extends StatelessWidget {
  const ErrorState({super.key, required this.ref});

  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverFillRemaining(
      child: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('sniffError'.tr(), style: theme.textTheme.bodyLarge),
            const SizedBox(height: SpaceSizing.medium8),
            TextButton(
              onPressed: () => ref.refresh(petsProvider),
              child: Text('fetchAgain'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}

class EmptyList extends StatelessWidget {
  const EmptyList({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverFillRemaining(
      child: Center(
        child: Text('petEmptyTitle'.tr(), style: theme.textTheme.bodyLarge),
      ),
    );
  }
}
