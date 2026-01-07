import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/text_constants.dart';
import 'package:pawsy/common/widgets/auth_banner.dart';
import 'package:pawsy/common/widgets/headers.dart';
import 'package:pawsy/features/auth/provider/auth_state_provider.dart';
import 'package:pawsy/features/home/widgets/home_pet_grid_list.dart';
import 'package:pawsy/features/home/widgets/home_product_list.dart';
import 'package:pawsy/features/home/widgets/home_registration_section.dart';
import 'package:pawsy/features/home/widgets/promotional_banner.dart';
import 'package:pawsy/features/store/cart/provider/cart_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const .all(SpaceSizing.medium8),
          child: Image.asset(
            TextConstants.logo,
            width: SpaceSizing.xxLarge40,
            height: SpaceSizing.xxLarge40,
            fit: BoxFit.contain,
          ),
        ),
        actions: [
          Consumer(
            builder: (context, ref, _) {
              final cartCount = ref.watch(cartDistinctItemCountProvider);

              return cartCount > 0
                  ? IconButton(
                      onPressed: () => context.goNamed(AppRoutes.cart.name),
                      icon: Badge.count(
                        count: cartCount,
                        isLabelVisible: cartCount > 0,
                        child: const Icon(Icons.shopping_bag_outlined),
                      ),
                    )
                  : const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          const _HomeAuthBanner(),
          const HomePromotionsSection(),
          const ProductSliverList(),
          SliverHeader(
            title: 'needHome',
            onTap: () => context.goToTab(AppRoutes.pets),
          ),
          const HomePetGridList(),
          const HomeRegistrationsSection(),
        ],
      ).appAnimate(),
    );
  }
}

class _HomeAuthBanner extends ConsumerWidget {
  const _HomeAuthBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAuthenticated = ref.watch(isAuthenticatedProvider);

    if (isAuthenticated) {
      return const SliverToBoxAdapter(
        child: SizedBox(height: SpaceSizing.medium12),
      );
    }

    return const SliverPadding(
      padding: .only(top: SpaceSizing.small6),
      sliver: SliverToBoxAdapter(
        child: Padding(
          padding: .symmetric(
            horizontal: SpaceSizing.large16,
            vertical: SpaceSizing.medium8,
          ),
          child: AuthBanner(title: 'unAuthenticatedText'),
        ),
      ),
    );
  }
}
