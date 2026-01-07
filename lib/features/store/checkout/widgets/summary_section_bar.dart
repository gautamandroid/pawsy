import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/store/cart/provider/cart_provider.dart';
import 'package:pawsy/features/store/checkout/model/checkout_model.dart';
import 'package:pawsy/features/store/checkout/model/order_product.dart';
import 'package:pawsy/features/store/checkout/provider/checkout_provider.dart';
import 'package:pawsy/features/store/checkout/provider/promo_code_provider.dart';
import 'package:pawsy/features/store/checkout/widgets/cart_price_section.dart';
import 'package:pawsy/features/store/checkout/widgets/payment_confirmation_sheet.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

enum PriceRowType { regular, discount, total }

class SummarySectionBar extends ConsumerWidget {
  const SummarySectionBar({super.key});

  double _calculateTotal(double subtotal, double discount) =>
      subtotal - discount;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final subtotal = ref.watch(cartTotalPriceProvider);
    final promoCodeState = ref.watch(appliedPromoCodeProvider);

    ref.listen(cartTotalPriceProvider, (previous, next) {
      if (promoCodeState.hasPromoCode) {
        ref.read(appliedPromoCodeProvider.notifier).updateDiscount(next);
      }
    });

    final discount = promoCodeState.discountAmount;
    final total = _calculateTotal(subtotal, discount);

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
              CartPriceSection(label: 'subtotal', amount: subtotal),
              CartPriceSection(
                label: 'discount',
                amount: discount,
                type: PriceRowType.discount,
              ),
              CartPriceSection(
                label: 'total',
                amount: total,
                type: PriceRowType.total,
              ),
              const SizedBox(height: SpaceSizing.large16),
              SizedBox(
                width: .infinity,
                child: AppFilledButton(
                  label: 'confirmPayment',
                  btnColor: theme.colorScheme.primary,
                  textColor: theme.colorScheme.onPrimaryContainer,
                  onPressed: () =>
                      _onConfirmPaymentPressed(context, ref, total),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onConfirmPaymentPressed(
    BuildContext context,
    WidgetRef ref,
    double total,
  ) async {
    try {
      final checkoutModel = await _buildCheckoutModel(ref, total);
      if (!context.mounted) return;

      final checkoutService = ref.read(checkoutServiceProvider);
      final createdOrder = await checkoutService.processPaymentAndCreateOrder(
        checkoutModel,
      );
      if (!context.mounted) return;

      if (createdOrder == null) return;
      await _recordPromoCodeUsage(ref, createdOrder.id);

      ref.read(cartNotifierProvider.notifier).clearCart();
      ref.read(appliedPromoCodeProvider.notifier).clearPromoCode();

      if (!context.mounted) return;

      Navigator.of(
        context,
        rootNavigator: true,
      ).popUntil((route) => route.isFirst);
      context.goNamed(AppRoutes.store.name);

      _showPaymentConfirmation(context, createdOrder, total);
    } catch (e) {
      if (!context.mounted) return;

      final errorMessage = e.toString();
      context.showSnackBar(
        errorMessage.length > 100
            ? 'Failed to create order. Please try again.'
            : errorMessage,
        isError: true,
      );
    }
  }

  Future<void> _recordPromoCodeUsage(WidgetRef ref, int? orderId) async {
    final promoCodeState = ref.read(appliedPromoCodeProvider);
    if (promoCodeState.promoCode == null || orderId == null) return;

    try {
      final promoCodeService = ref.read(promoCodeServiceProvider);
      await promoCodeService.recordPromoCodeUsage(
        promoCodeId: promoCodeState.promoCode!.id,
        orderId: orderId,
      );
    } catch (e) {
      debugPrint('Error recording promo code usage: $e');
    }
  }

  Future<CheckoutModel> _buildCheckoutModel(WidgetRef ref, double total) async {
    final cartItems = ref.read(cartNotifierProvider).value ?? [];
    final deliveryAddress = ref.read(deliveryAddressProvider).value;
    final promoCodeState = ref.read(appliedPromoCodeProvider);
    final userId = Supabase.instance.client.auth.currentUser?.id;

    if (cartItems.isEmpty) {
      throw Exception('cartIsEmpty'.tr());
    }
    if (deliveryAddress == null) {
      throw Exception('deliveryAddressRequired'.tr());
    }

    if (userId == null) {
      throw Exception('userNotAuthenticated'.tr());
    }

    return CheckoutModel(
      userId: userId,
      orderNumber: '',
      orderPlacedDate: DateTime.now(),
      total: total,
      products: cartItems
          .map((e) => OrderProduct(product: e.product, quantity: e.quantity))
          .toList(),
      deliveryAddress: deliveryAddress,
      promoCodeId: promoCodeState.promoCode?.id,
      discountAmount: promoCodeState.discountAmount,
    );
  }

  void _showPaymentConfirmation(
    BuildContext context,
    CheckoutModel order,
    double total,
  ) {
    context.showWoltModalSheet(
      context: context,
      pages: [
        PaymentConfirmationSheet(
          createdOrder: order,
          total: total,
          orderPlacedDate: order.orderPlacedDate,
        ),
      ],
    );
  }
}
