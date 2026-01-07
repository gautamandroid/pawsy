import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/auth_banner.dart';
import 'package:pawsy/features/auth/provider/auth_state_provider.dart';
import 'package:pawsy/features/profile/widgets/dismissible_widget.dart';
import 'package:pawsy/features/store/cart/provider/cart_provider.dart';
import 'package:pawsy/features/store/cart/widgets/cart_item.dart';
import 'package:pawsy/features/store/cart/widgets/cart_status.dart';

class CartList extends ConsumerWidget {
  const CartList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemIds = ref.watch(
      cartNotifierProvider.select(
        (state) => state.value?.map((item) => item.id).toList() ?? const [],
      ),
    );

    final isAuthenticated = ref.watch(isAuthenticatedProvider);

    return Padding(
      padding: const .all(SpaceSizing.large16),
      child: Column(
        children: [
          if (!isAuthenticated && itemIds.isNotEmpty) ...[
            const AuthBanner(title: 'browsingAsGuest'),
            const SizedBox(height: SpaceSizing.medium12),
          ],
          Expanded(
            child: itemIds.isEmpty
                ? CartStatus(
                    title: 'cartIsMissingSomeLove',
                    subtitle: 'fillItWithPawSomeGoodies',
                    buttonLabel: 'addSomePawSomeness',
                    onButtonPressed: () =>
                        context.goNamed(AppRoutes.store.name),
                  )
                : CustomScrollView(
                    slivers: [
                      SliverList.separated(
                        itemCount: itemIds.length,
                        itemBuilder: (_, index) =>
                            _CartListItem(id: itemIds[index], index: index),
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: SpaceSizing.medium12),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _CartListItem extends ConsumerWidget {
  final int id;
  final int index;

  const _CartListItem({required this.id, required this.index});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = ref.watch(cartItemProvider(id));
    if (item == null) return const SizedBox();

    return DismissibleWidget(
      key: ValueKey(item.id),
      widget: CartItem(
        product: item.product,
        quantity: item.quantity,
        cartItemId: item.id,
        onQuantityChanged: (qty) => _onQuantityChanged(ref, id, qty),
      ).appAnimate(index: index),
      onDismissed: () => ref.read(cartNotifierProvider.notifier).removeItem(id),
    );
  }

  void _onQuantityChanged(WidgetRef ref, int id, int qty) {
    if (qty <= 0) {
      ref.read(cartNotifierProvider.notifier).removeItem(id);
    } else {
      ref
          .read(cartNotifierProvider.notifier)
          .updateItemQuantity(cartItemId: id, quantity: qty);
    }
  }
}
