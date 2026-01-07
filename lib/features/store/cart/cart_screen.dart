import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/features/store/cart/provider/cart_provider.dart';
import 'package:pawsy/features/store/cart/widgets/cart_bottom_bar.dart';
import 'package:pawsy/features/store/cart/widgets/cart_list.dart';
import 'package:pawsy/features/store/cart/widgets/clear_cart_confirmation.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalPrice = ref.watch(cartTotalPriceProvider);
    final hasItems = ref.watch(
      cartNotifierProvider.select((state) => state.value?.isNotEmpty ?? false),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('cart'.tr()),
        actions: [
          if (hasItems)
            IconButton(
              onPressed: () => _onDeleteAllItems(context),
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: const CartList(),
      bottomNavigationBar: hasItems ? CartSummaryBar(total: totalPrice) : null,
    );
  }
}

void _onDeleteAllItems(BuildContext context) {
  context.showWoltModalSheet(
    context: context,
    pages: [const ClearCartConfirmation()],
  );
}
