import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/loading_heart.dart';
import 'package:pawsy/common/widgets/sliver_gap.dart';
import 'package:pawsy/features/store/cart/provider/cart_provider.dart';
import 'package:pawsy/features/store/checkout/widgets/checkout_error.dart';
import 'package:pawsy/features/store/checkout/widgets/delivery_section.dart';
import 'package:pawsy/features/store/checkout/widgets/promo_code_input.dart';
import 'package:pawsy/features/store/checkout/widgets/summary_product_list.dart';
import 'package:pawsy/features/store/checkout/widgets/summary_section_bar.dart';

class CheckoutScreen extends ConsumerWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartAsync = ref.watch(cartNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: Text('checkOut'.tr())),
      bottomNavigationBar: const SummarySectionBar(),
      body: cartAsync.when(
        loading: () => const LoadingHeart(),
        error: (error, _) => const CheckoutError(),
        data: (items) => CustomScrollView(
          slivers: [
            const _HeaderSection(title: 'orderSummary'),
            SummaryProductList(products: items),
            const SliverGap(height: 24),
            const _HeaderSection(title: 'deliveryAddress'),
            const DeliverySection(),
            const SliverGap(height: 24),
            const _HeaderSection(title: 'promoCode'),
            const PromoCodeInput(),
            const SliverGap(height: 24),
          ],
        ),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SliverPadding(
      padding: const .symmetric(
        horizontal: SpaceSizing.large16,
        vertical: SpaceSizing.medium12,
      ),
      sliver: SliverToBoxAdapter(
        child: Text(title.tr(), style: textTheme.headlineSmall),
      ),
    );
  }
}
