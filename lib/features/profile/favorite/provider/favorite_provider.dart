import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';
import 'package:pawsy/features/pets/provider/pet_provider.dart';
import 'package:pawsy/features/profile/favorite/model/favorite_model.dart';
import 'package:pawsy/features/profile/favorite/service/favorite_service.dart';
import 'package:pawsy/features/store/model/product_model.dart';
import 'package:pawsy/features/store/provider/product_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Provider for the FavoritesService
final favoritesServiceProvider = Provider<FavoritesService>(
  (ref) => FavoritesService(Supabase.instance.client),
);

/// AsyncNotifier for favorite pet IDs with optimistic updates
final favoritePetIdsProvider =
    AsyncNotifierProvider<FavoritePetIdsNotifier, Set<String>>(
      FavoritePetIdsNotifier.new,
    );

class FavoritePetIdsNotifier extends AsyncNotifier<Set<String>> {
  @override
  Future<Set<String>> build() async {
    final service = ref.watch(favoritesServiceProvider);
    return service.getFavoriteIds(itemType: FavoriteType.pet);
  }

  void toggleOptimistic(String petId) {
    final currentState = state.value ?? {};

    if (currentState.contains(petId)) {
      state = AsyncData({...currentState}..remove(petId));
    } else {
      state = AsyncData({...currentState, petId});
    }
  }

  void revert(String petId) {
    toggleOptimistic(petId);
  }
}

/// AsyncNotifier for favorite product IDs with optimistic updates
final favoriteProductIdsProvider =
    AsyncNotifierProvider<FavoriteProductIdsNotifier, Set<String>>(
      FavoriteProductIdsNotifier.new,
    );

class FavoriteProductIdsNotifier extends AsyncNotifier<Set<String>> {
  @override
  Future<Set<String>> build() async {
    final service = ref.watch(favoritesServiceProvider);
    return service.getFavoriteIds(itemType: FavoriteType.product);
  }

  void toggleOptimistic(String productId) {
    final currentState = state.value ?? {};

    if (currentState.contains(productId)) {
      state = AsyncData({...currentState}..remove(productId));
    } else {
      state = AsyncData({...currentState, productId});
    }
  }

  void revert(String productId) {
    toggleOptimistic(productId);
  }
}

/// Provider that combines pets with favorite IDs to get favorite pets
final favoritePetsProvider =
    AsyncNotifierProvider<FavoritePetsNotifier, List<PetModel>>(
      FavoritePetsNotifier.new,
    );

class FavoritePetsNotifier extends AsyncNotifier<List<PetModel>> {
  @override
  Future<List<PetModel>> build() async {
    final pets = await ref.watch(petsProvider.future);
    final favoriteIds = await ref.watch(favoritePetIdsProvider.future);

    return pets.where((pet) => favoriteIds.contains(pet.id)).toList();
  }

  void removePet(String petId) {
    state = state.whenData((pets) => pets.where((p) => p.id != petId).toList());
  }
}

/// Provider that combines products with favorite IDs to get favorite products
final favoriteProductsProvider =
    AsyncNotifierProvider<FavoriteProductsNotifier, List<ProductModel>>(
      FavoriteProductsNotifier.new,
    );

class FavoriteProductsNotifier extends AsyncNotifier<List<ProductModel>> {
  @override
  Future<List<ProductModel>> build() async {
    final products = await ref.watch(productsProvider.future);
    final favoriteIds = await ref.watch(favoriteProductIdsProvider.future);

    return products.where((p) => favoriteIds.contains(p.id)).toList();
  }

  void removeProduct(String productId) {
    state = state.whenData(
      (products) => products.where((p) => p.id != productId).toList(),
    );
  }
}

/// Check if a specific pet is favorited
final isPetFavoritedProvider = Provider.family<bool, String>((ref, petId) {
  final favoriteIdsAsync = ref.watch(favoritePetIdsProvider);

  return favoriteIdsAsync.when(
    data: (ids) => ids.contains(petId),
    loading: () => false,
    error: (_, _) => false,
  );
});

/// Check if a specific product is favorited
final isProductFavoritedProvider = Provider.family<bool, String>((
  ref,
  productId,
) {
  final favoriteIdsAsync = ref.watch(favoriteProductIdsProvider);

  return favoriteIdsAsync.when(
    data: (ids) => ids.contains(productId),
    loading: () => false,
    error: (_, _) => false,
  );
});

/// State for favorite operations
class FavoriteOperationState {
  const FavoriteOperationState({
    this.loadingItems = const {},
    this.error,
    this.successMessage,
  });

  final Set<String> loadingItems;
  final String? error;
  final String? successMessage;

  bool isLoading(String itemId) => loadingItems.contains(itemId);

  FavoriteOperationState copyWith({
    Set<String>? loadingItems,
    String? error,
    String? successMessage,
  }) {
    return FavoriteOperationState(
      loadingItems: loadingItems ?? this.loadingItems,
      error: error,
      successMessage: successMessage,
    );
  }
}

/// Notifier for handling favorite operations
final favoriteOperationProvider =
    NotifierProvider<FavoriteOperationNotifier, FavoriteOperationState>(
      FavoriteOperationNotifier.new,
    );

class FavoriteOperationNotifier extends Notifier<FavoriteOperationState> {
  @override
  FavoriteOperationState build() => const FavoriteOperationState();

  void clearSuccess() {
    state = state.copyWith(successMessage: null);
  }

  Future<void> togglePet(String petId) async {
    await _toggleFavorite(itemId: petId, itemType: FavoriteType.pet);
  }

  Future<void> toggleProduct(String productId) async {
    await _toggleFavorite(itemId: productId, itemType: FavoriteType.product);
  }

  Future<void> _toggleFavorite({
    required String itemId,
    required FavoriteType itemType,
  }) async {
    if (state.loadingItems.contains(itemId)) return;

    // Store whether item was favorited before toggle (for success message)
    final wasFavorited = itemType == FavoriteType.pet
        ? ref.read(favoritePetIdsProvider).value?.contains(itemId) ?? false
        : ref.read(favoriteProductIdsProvider).value?.contains(itemId) ?? false;

    // Optimistic update - IDs and full lists
    if (itemType == FavoriteType.pet) {
      ref.read(favoritePetIdsProvider.notifier).toggleOptimistic(itemId);
      ref.read(favoritePetsProvider.notifier).removePet(itemId);
    } else {
      ref.read(favoriteProductIdsProvider.notifier).toggleOptimistic(itemId);
      ref.read(favoriteProductsProvider.notifier).removeProduct(itemId);
    }

    state = state.copyWith(
      loadingItems: {...state.loadingItems, itemId},
      error: null,
    );

    try {
      final service = ref.read(favoritesServiceProvider);
      await service.toggleFavorite(itemId: itemId, itemType: itemType);
      state = state.copyWith(
        error: null,
        successMessage: wasFavorited
            ? 'removedFromFavorites'.tr()
            : 'addedToFavorites'.tr(),
      );
    } catch (e) {
      if (itemType == FavoriteType.pet) {
        ref.read(favoritePetIdsProvider.notifier).revert(itemId);
      } else {
        ref.read(favoriteProductIdsProvider.notifier).revert(itemId);
      }

      state = state.copyWith(error: e.toString());
      rethrow;
    } finally {
      final updatedLoading = {...state.loadingItems}..remove(itemId);
      state = state.copyWith(loadingItems: updatedLoading);
    }
  }
}
