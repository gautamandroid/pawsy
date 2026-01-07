import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:pawsy/features/profile/favorite/model/favorite_model.dart';
import 'package:pawsy/features/profile/favorite/provider/favorite_provider.dart';
import 'package:pawsy/features/profile/local_data/profile_data.dart';

class FavoriteTabConfig {
  const FavoriteTabConfig({
    required this.label,
    required this.icon,
    required this.dialogTitle,
    required this.dialogSubtitle,
    required this.favoriteType,
    required this.itemType,
    required this.providerToInvalidate,
    required this.itemsProvider,
  });

  final String label;
  final IconData icon;
  final String dialogTitle;
  final String dialogSubtitle;
  final FavoriteTypes favoriteType;
  final FavoriteType itemType;
  final ProviderOrFamily providerToInvalidate;
  final ProviderListenable<AsyncValue<List<dynamic>>> itemsProvider;

  static final products = FavoriteTabConfig(
    label: 'products',
    icon: Icons.delete_outline,
    dialogTitle: 'removeFavoriteProducts',
    dialogSubtitle: 'weWillRemoveTheseFromYourFavorites',
    favoriteType: FavoriteTypes.products,
    itemType: FavoriteType.product,
    providerToInvalidate: favoriteProductIdsProvider,
    itemsProvider: favoriteProductsProvider,
  );

  static final pets = FavoriteTabConfig(
    label: 'pets',
    icon: Icons.heart_broken_outlined,
    dialogTitle: 'removeFavoritePets',
    dialogSubtitle: 'weWillRemoveTheseFromYourFavoritesPets',
    favoriteType: FavoriteTypes.pets,
    itemType: FavoriteType.pet,
    providerToInvalidate: favoritePetIdsProvider,
    itemsProvider: favoritePetsProvider,
  );

  static final all = [products, pets];
}
