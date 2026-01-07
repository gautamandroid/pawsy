import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/auth/provider/auth_state_provider.dart';
import 'package:pawsy/features/store/checkout/checkout_screen.dart';

enum PriceRowType { regular, discount, total }

class CartSummaryBar extends ConsumerWidget {
  const CartSummaryBar({super.key, required this.total});

  final double total;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isAuthenticated = ref.watch(isAuthenticatedProvider);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.onPrimaryContainer,
        borderRadius: const .vertical(top: .circular(SpaceSizing.large16)),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.onSurface.withValues(alpha: .08),
            blurRadius: SpaceSizing.large16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const .all(SpaceSizing.large16),
          child: Column(
            mainAxisSize: .min,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    'total'.tr(),
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    '\$${total.toStringAsFixed(2)}',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: SpaceSizing.large16),
              SizedBox(
                width: .infinity,
                child: AppFilledButton(
                  onPressed: isAuthenticated
                      ? () => _showCheckoutModal(context)
                      : null,
                  label: 'checkOut',
                  btnColor: theme.colorScheme.primary,
                  textColor: theme.colorScheme.onPrimaryContainer,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCheckoutModal(BuildContext context) {
    showGeneralDialog(
      context: context,
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (_, _, _) => const CheckoutScreen(),
    );
  }
}
