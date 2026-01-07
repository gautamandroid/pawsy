import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/common/widgets/modal_related.dart';
import 'package:pawsy/features/store/cart/provider/cart_provider.dart';
import 'package:pawsy/features/store/checkout/model/checkout_model.dart';

class PaymentConfirmationSheet extends StatelessWidget {
  const PaymentConfirmationSheet({
    super.key,
    required this.createdOrder,
    required this.total,
    required this.orderPlacedDate,
  });

  final CheckoutModel createdOrder;
  final double total;
  final DateTime orderPlacedDate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SliverPadding(
      padding: const .all(SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              'thankYouForYourOrder'.tr(),
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: SpaceSizing.small4),
            Text(
              'orderConfirmationHasBeenSentTo'.tr(),
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: SpaceSizing.small4),
            Divider(color: theme.colorScheme.onSurface.withValues(alpha: .2)),
            const SizedBox(height: SpaceSizing.small4),
            ModalSummaryRow(
              mainText: 'orderNumber',
              subText: createdOrder.orderNumber,
            ),
            const SizedBox(height: SpaceSizing.small4),
            ModalSummaryRow(
              mainText: 'orderTotal',
              subText: NumberFormat.simpleCurrency().format(total),
            ),
            const SizedBox(height: SpaceSizing.small4),
            ModalSummaryRow(
              mainText: 'orderPlaced',
              subText: DateFormat('d MMM yyyy').format(orderPlacedDate),
            ),
            const SizedBox(height: SpaceSizing.xLarge24),
            SizedBox(
              width: .infinity,
              child: Consumer(
                builder: (context, ref, _) => AppFilledButton(
                  label: 'continueShopping',
                  btnColor: theme.colorScheme.primary,
                  textColor: theme.colorScheme.onPrimaryContainer,
                  onPressed: () => _onContinueShoppingPressed(context, ref),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onContinueShoppingPressed(BuildContext context, WidgetRef ref) {
    ref.read(cartNotifierProvider.notifier).clearCart();

    Navigator.of(
      context,
      rootNavigator: true,
    ).popUntil((route) => route.isFirst);
    context.go(AppRoutes.store.path);
  }
}
