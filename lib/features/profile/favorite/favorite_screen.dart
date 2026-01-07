import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/widgets/loading_heart.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';
import 'package:pawsy/features/profile/favorite/provider/favorite_provider.dart';
import 'package:pawsy/features/profile/favorite/widgets/fav_empty_states.dart';
import 'package:pawsy/features/profile/favorite/widgets/favorite_product_sliver_list.dart';
import 'package:pawsy/features/profile/favorite/widgets/pet_sliver_list.dart';
import 'package:pawsy/features/store/model/product_model.dart';

class FavoriteScreen<T> extends ConsumerWidget {
  const FavoriteScreen({
    required this.provider,
    required this.emptyStateWidget,
    required this.errorStateBuilder,
    required this.listBuilder,
    super.key,
  });

  final ProviderListenable<AsyncValue<List<T>>> provider;
  final Widget emptyStateWidget;
  final Widget Function(Object error) errorStateBuilder;
  final Widget Function(List<T> items) listBuilder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemsAsync = ref.watch(provider);

    ref.listen<FavoriteOperationState>(favoriteOperationProvider, (
      previous,
      next,
    ) {
      if (next.successMessage != null) {
        context.showSnackBar(next.successMessage!.tr());
        ref.read(favoriteOperationProvider.notifier).clearSuccess();
      }
    });

    return itemsAsync.when(
      data: (items) => items.isEmpty ? emptyStateWidget : listBuilder(items),
      loading: () => const LoadingHeart(),
      error: (error, _) => errorStateBuilder(error),
    );
  }
}

class FavoriteProductsScreen extends ConsumerWidget {
  const FavoriteProductsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FavoriteScreen<ProductModel>(
      provider: favoriteProductsProvider,
      emptyStateWidget: const ProductEmptyState(),
      errorStateBuilder: (error) => ProductErrorState(error: error),
      listBuilder: (products) =>
          FavoriteProductSliverList(favoriteProducts: products),
    );
  }
}

class FavoritePetsScreen extends ConsumerWidget {
  const FavoritePetsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FavoriteScreen<PetModel>(
      provider: favoritePetsProvider,
      emptyStateWidget: const PetEmptyState(),
      errorStateBuilder: (error) => PetErrorState(error: error),
      listBuilder: (pets) => FavoritePetSliverList(favoritePets: pets),
    );
  }
}
