import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/store/checkout/model/checkout_model.dart';

class OrderList extends StatelessWidget {
  const OrderList({super.key, required this.order});

  final CheckoutModel order;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverPadding(
      padding: const .all(SpaceSizing.large16),
      sliver: SliverList(
        delegate: SliverChildListDelegate([
          Text(
            'thankYouAgainForYourOrder'.tr(),
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: SpaceSizing.medium8),
          RichText(
            text: TextSpan(
              style: theme.textTheme.bodyLarge,
              children: [
                TextSpan(text: '${'orderConfirmation'.tr()}: '),
                TextSpan(
                  text: order.orderNumber,
                  style: theme.textTheme.bodyLarge?.copyWith(fontWeight: .bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: SpaceSizing.large16),
          Card(
            color: theme.colorScheme.onPrimaryContainer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(SpaceSizing.medium12),
            ),
            child: Padding(
              padding: const .all(SpaceSizing.large16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('items'.tr(), style: theme.textTheme.headlineSmall),
                  const SizedBox(height: SpaceSizing.medium8),
                  ...order.products.map(
                    (orderProduct) => Padding(
                      padding: const .symmetric(vertical: SpaceSizing.small4),
                      child: Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              '${orderProduct.product.name} x ${orderProduct.quantity}',
                              style: theme.textTheme.bodyLarge,
                            ),
                          ),
                          Text(
                            '\$${(orderProduct.product.price * orderProduct.quantity).toStringAsFixed(2)}',
                            style: theme.textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Divider(height: 20, thickness: 1),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        'total'.tr(),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: .bold,
                        ),
                      ),
                      Text(
                        '\$${order.total.toStringAsFixed(2)}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: .bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: SpaceSizing.xLarge24),
          AppFilledButton(
            onPressed: () => _onGoBackHome(context),
            label: 'goBackHome'.tr(),
            btnColor: theme.colorScheme.primary,
            textColor: theme.colorScheme.onPrimaryContainer,
          ),
        ]),
      ),
    );
  }

  void _onGoBackHome(BuildContext context) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).popUntil((route) => route.isFirst);
    context.goNamed(AppRoutes.home.name);
  }
}
