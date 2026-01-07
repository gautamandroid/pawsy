import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';

class SummaryEmpty extends StatelessWidget {
  const SummaryEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverPadding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: Center(
          child: Text(
            'cartIsEmpty'.tr(),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: .6),
            ),
          ),
        ),
      ),
    );
  }
}
