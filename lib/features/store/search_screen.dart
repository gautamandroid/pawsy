import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/loading_heart.dart';
import 'package:pawsy/features/store/model/product_model.dart';
import 'package:pawsy/features/store/provider/search_provider.dart';
import 'package:pawsy/features/store/widgets/product_list_item.dart';
import 'package:pawsy/features/store/widgets/search_status.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final debouncedQuery = ref.watch(searchQueryProvider);

    final results = debouncedQuery.trim().length >= 3
        ? ref.watch(searchProductsProvider(debouncedQuery))
        : const AsyncValue.data(<ProductModel>[]);

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'searchProducts'.tr(),
            border: InputBorder.none,
          ),
          onChanged: (value) =>
              ref.read(searchQueryProvider.notifier).setQuery(value),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {
              _searchController.clear();
              ref.read(searchQueryProvider.notifier).clear();
            },
          ),
        ],
      ),
      body: _SearchResults(results),
    );
  }
}

class _SearchResults extends StatelessWidget {
  const _SearchResults(this.results);

  final AsyncValue<List<ProductModel>> results;

  @override
  Widget build(BuildContext context) {
    return results.when(
      data: (products) {
        if (products.isEmpty) {
          return const SearchStatus(
            title: 'nothingToSniffHereYet',
            subtitle: 'trySearchingForPawSomeProducts',
          );
        }
        return SearchResultList(products: products);
      },
      loading: () => const Center(child: LoadingHeart()),
      error: (e, _) => const SearchStatus(
        title: 'oopsRuffSearch',
        subtitle: 'somethingWentWrongWhileFetchingProducts',
      ),
    );
  }
}

class SearchResultList extends StatelessWidget {
  const SearchResultList({super.key, required this.products});

  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      keyboardDismissBehavior: .onDrag,
      itemCount: products.length,
      itemBuilder: (_, index) => ProductListItem(
        product: products[index],
        onTap: () => context.showProductDescriptionFromModel(products[index]),
      ).appAnimate(index: index),
      padding: const .symmetric(
        horizontal: SpaceSizing.large16,
        vertical: SpaceSizing.medium8,
      ),
      separatorBuilder: (_, _) => const SizedBox(height: SpaceSizing.medium12),
    );
  }
}
