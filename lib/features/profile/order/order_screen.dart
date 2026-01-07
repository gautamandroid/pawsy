import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/loading_heart.dart';
import 'package:pawsy/common/widgets/product_img.dart';
import 'package:pawsy/common/widgets/sliver_gap.dart';
import 'package:pawsy/features/profile/favorite/widgets/fav_empty_states.dart';
import 'package:pawsy/features/profile/order/widgets/order_list.dart';
import 'package:pawsy/features/store/checkout/model/checkout_model.dart';
import 'package:pawsy/features/store/checkout/provider/checkout_provider.dart';

class OrderScreen extends ConsumerWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(ordersProvider);

    return Scaffold(
      appBar: AppBar(title: Text('orders'.tr())),
      body: ordersAsync.when(
        loading: () => const LoadingHeart(),
        error: (error, _) => Center(
          child: EmptyState(
            title: 'petErrorTitle',
            subtitle: 'petGridErrorTitle',
            btnText: 'productErrorBtnText',
            icon: Icons.error_outline,
            onTap: () => ref.refresh(ordersProvider),
          ),
        ),
        data: (orders) {
          if (orders.isEmpty) {
            return Center(
              child: EmptyState(
                title: 'noOrdersYet',
                subtitle: 'yourOrdersWillAppearHere',
                btnText: 'shopNow',
                icon: Icons.shopping_bag_outlined,
                onTap: () => _onShopNowTap(context),
              ),
            );
          }

          return CustomScrollView(
            slivers: [
              const SliverGap(height: SpaceSizing.large16),
              SliverPadding(
                padding: const .symmetric(horizontal: SpaceSizing.large16),
                sliver: SliverList.separated(
                  itemCount: orders.length,
                  itemBuilder: (context, index) => _OrderListItem(
                    order: orders[index],
                    onTap: () => _onOrderTap(context, orders[index]),
                  ).appAnimate(index: index),
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: SpaceSizing.medium12),
                ),
              ),
              const SliverGap(height: SpaceSizing.xLarge30),
            ],
          );
        },
      ),
    );
  }

  void _onShopNowTap(BuildContext context) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).popUntil((route) => route.isFirst);
    context.goNamed(AppRoutes.store.name);
  }

  void _onOrderTap(BuildContext context, CheckoutModel order) {
    context.showWoltModalSheet(
      context: context,
      pages: [OrderList(order: order)],
    );
  }
}

class ErrorOrder extends StatelessWidget {
  const ErrorOrder({super.key, required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '${'sniffError'.tr()}:\n $error',
        textAlign: .center,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}

class _OrderListItem extends StatelessWidget {
  const _OrderListItem({required this.order, required this.onTap});

  final CheckoutModel order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final firstProduct = order.products.isNotEmpty
        ? order.products.first
        : null;
    final dateFormat = DateFormat('MMM d, yyyy');

    return Card(
      margin: .zero,
      child: InkWell(
        borderRadius: .circular(SpaceSizing.medium8),
        onTap: onTap,
        child: Stack(
          children: [
            Row(
              crossAxisAlignment: .center,
              children: [
                if (firstProduct != null)
                  ProductImage(imgUrl: firstProduct.product.imgUrl)
                else
                  Container(
                    margin: const .all(SpaceSizing.medium10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: .circular(SpaceSizing.medium8),
                    ),
                    child: Icon(
                      Icons.shopping_bag_outlined,
                      color: theme.colorScheme.onSurface.withValues(alpha: .3),
                    ),
                  ),
                const SizedBox(width: SpaceSizing.small6),
                Column(
                  mainAxisSize: .min,
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      order.orderNumber,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: .w500,
                      ),
                    ),
                    Text(
                      order.products.length == 1
                          ? '${order.products.length} ${'product'.tr()}'
                          : '${order.products.length} ${'products'.tr()}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: .6,
                        ),
                      ),
                      maxLines: 2,
                      overflow: .ellipsis,
                    ),
                    const SizedBox(height: SpaceSizing.medium8),
                    Text(
                      '\$${order.total.toStringAsFixed(2)}',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: .w600,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Positioned(
              top: SpaceSizing.medium12,
              right: SpaceSizing.large16,
              child: Text(
                dateFormat.format(order.orderPlacedDate),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: .6),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
