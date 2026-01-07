import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';

class CheckoutError extends StatelessWidget {
  const CheckoutError({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Column(
        mainAxisSize: .min,
        mainAxisAlignment: .center,
        children: [
          Icon(Icons.error_outline, size: 64, color: theme.colorScheme.outline),
          const SizedBox(height: SpaceSizing.large16),
          Text('oopsRuffCheckout'.tr(), style: theme.textTheme.headlineMedium),
          const SizedBox(height: SpaceSizing.medium8),
          Padding(
            padding: const .symmetric(horizontal: 32),
            child: Text(
              'weCouldntLoadYourOrderDetails'.tr(),
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              textAlign: .center,
            ),
          ),
        ],
      ),
    );
  }
}
