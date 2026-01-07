import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/text_constants.dart';
import 'package:pawsy/common/widgets/headers.dart';
import 'package:pawsy/common/widgets/sliver_gap.dart';
import 'package:pawsy/features/store/cart/provider/cart_provider.dart';
import 'package:pawsy/features/store/widgets/category_grid.dart';
import 'package:pawsy/features/store/widgets/product_list.dart';
import 'package:pawsy/features/store/widgets/search_bar.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  StoreCategory? _selectedCategory = StoreCategory.food;

  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sectionPadding = const EdgeInsets.only(
      top: SpaceSizing.xLarge24,
      bottom: SpaceSizing.medium12,
      left: SpaceSizing.large16,
      right: SpaceSizing.large16,
    );

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const .all(SpaceSizing.medium8),
            child: Image.asset(
              TextConstants.logo,
              width: SpaceSizing.xxLarge40,
              height: SpaceSizing.xxLarge40,
              fit: .contain,
            ),
          ),
          actions: [
            Consumer(
              builder: (context, ref, _) {
                final cartCount = ref.watch(cartDistinctItemCountProvider);

                return IconButton(
                  onPressed: () => context.goNamed(AppRoutes.cart.name),
                  icon: Badge.count(
                    count: cartCount,
                    isLabelVisible: cartCount > 0,
                    child: const Icon(Icons.shopping_bag_outlined),
                  ),
                );
              },
            ),
          ],
        ),
        body: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is UserScrollNotification &&
                notification.direction != ScrollDirection.idle) {
              FocusManager.instance.primaryFocus?.unfocus();
            }
            return false;
          },
          child: CustomScrollView(
            slivers: [
              const SliverGap(height: 16),
              StoreSearchBar(
                controller: _searchController,
                readOnly: true,
                onTap: () => context.goNamed(AppRoutes.search.name),
              ),
              SliverSectionHeader(
                title: 'shopByCategory',
                padding: sectionPadding,
              ),
              CategoryGrid(
                selectedCategory: _selectedCategory,
                onCategorySelected: _onCategorySelected,
              ),
              if (_selectedCategory != null)
                SliverSectionHeader(
                  title: _selectedCategory!.displayName,
                  padding: sectionPadding,
                ),
              ProductList(selectedCategory: _selectedCategory),
              const SliverGap(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  void _onCategorySelected(StoreCategory category) {
    setState(() => _selectedCategory = category);
  }
}
