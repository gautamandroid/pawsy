import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:pawsy/features/store/cart/model/cart_model.dart';
import 'package:pawsy/features/store/model/product_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CartService {
  final SupabaseClient supabase;
  static const String _cartKey = 'local_cart';
  SharedPreferences? _prefsCache;

  CartService(this.supabase);

  String? get _userId => supabase.auth.currentUser?.id;
  bool get _isAuthenticated => _userId != null;
  bool get isAuthenticated => _isAuthenticated;

  Future<SharedPreferences> get _prefs async {
    _prefsCache ??= await SharedPreferences.getInstance();
    return _prefsCache!;
  }

  Future<List<CartModel>> _fetchLocalCart() async {
    try {
      final prefs = await _prefs;
      final cartJson = prefs.getString(_cartKey);

      if (cartJson == null) return [];

      final List<dynamic> decoded = jsonDecode(cartJson);
      return decoded
          .map((e) => CartModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      debugPrint('Error parsing local cart: $e');
      return [];
    }
  }

  Future<void> _saveLocalCart(List<CartModel> items) async {
    try {
      final prefs = await _prefs;
      final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
      await prefs.setString(_cartKey, encoded);
    } catch (e) {
      debugPrint('Error saving local cart: $e');
      rethrow;
    }
  }

  Future<void> _clearLocalCart() async {
    try {
      final prefs = await _prefs;
      await prefs.remove(_cartKey);
    } catch (e) {
      debugPrint('Error clearing local cart: $e');
      rethrow;
    }
  }

  /// Migrates local cart items to Supabase when user becomes authenticated.
  /// Merges quantities if products already exist in Supabase cart.
  Future<void> migrateLocalCartToSupabase() async {
    if (!_isAuthenticated) return;

    final localItems = await _fetchLocalCart();
    if (localItems.isEmpty) return;

    try {
      final response = await supabase
          .from('cart_items')
          .select('product_id, quantity')
          .eq('user_id', _userId!);

      final existingItems = response as List<dynamic>;
      final Map<String, int> existingProductQuantities = {
        for (var item in existingItems)
          item['product_id'] as String: item['quantity'] as int,
      };

      // Separate items into those that need updating vs inserting
      final List<Map<String, dynamic>> itemsToInsert = [];

      for (final item in localItems) {
        final productId = item.product.id;
        final existingQuantity = existingProductQuantities[productId];

        if (existingQuantity != null) {
          // Update existing items individually (need to add quantities)
          await supabase
              .from('cart_items')
              .update({'quantity': existingQuantity + item.quantity})
              .eq('user_id', _userId!)
              .eq('product_id', productId);
        } else {
          // Collect new items for batch insert
          itemsToInsert.add({
            'user_id': _userId,
            'product_id': productId,
            'quantity': item.quantity,
          });
        }
      }

      // Batch insert all new items
      if (itemsToInsert.isNotEmpty) {
        await supabase.from('cart_items').insert(itemsToInsert);
      }

      await _clearLocalCart();
      debugPrint('Migrated ${localItems.length} items to Supabase');
    } catch (e) {
      debugPrint('Error migrating cart: $e');
    }
  }

  Future<List<CartModel>> fetchCart() async {
    if (_isAuthenticated) {
      final response = await supabase
          .from('cart_items')
          .select(
            'id, quantity, created_at, updated_at, product_id(id, name, brand, price, rating, img_url, category, description, is_favorite)',
          )
          .eq('user_id', _userId!);

      try {
        final list = (response as List<dynamic>)
            .map((e) => CartModel.fromJson(Map<String, dynamic>.from(e)))
            .toList();
        return list;
      } catch (e) {
        debugPrint('Error parsing cart response: $e');
        return [];
      }
    } else {
      final localCart = await _fetchLocalCart();
      return localCart;
    }
  }

  Future<void> addToCart(String productId, int quantity) async {
    if (quantity <= 0) {
      throw ArgumentError('Quantity must be greater than 0');
    }

    if (_isAuthenticated) {
      await _addToSupabaseCart(productId, quantity);
    } else {
      await _addToLocalCart(productId, quantity);
    }
  }

  Future<void> _addToSupabaseCart(String productId, int quantity) async {
    try {
      final existing = await supabase
          .from('cart_items')
          .select('id, quantity')
          .eq('user_id', _userId!)
          .eq('product_id', productId)
          .maybeSingle();

      if (existing != null) {
        // Item exists, add to existing quantity
        await supabase
            .from('cart_items')
            .update({'quantity': existing['quantity'] + quantity})
            .eq('id', existing['id']);
      } else {
        // New item, insert it
        await supabase.from('cart_items').insert({
          'user_id': _userId,
          'product_id': productId,
          'quantity': quantity,
        });
      }
    } catch (e) {
      debugPrint('Error adding to cart: $e');
      rethrow;
    }
  }

  Future<void> _addToLocalCart(String productId, int quantity) async {
    try {
      final productResponse = await supabase
          .from('products')
          .select()
          .eq('id', productId)
          .single();

      final product = ProductModel.fromJson(productResponse);
      final localCart = await _fetchLocalCart();

      final existingIndex = localCart.indexWhere(
        (item) => item.product.id == productId,
      );

      if (existingIndex != -1) {
        localCart[existingIndex] = CartModel(
          id: localCart[existingIndex].id,
          product: localCart[existingIndex].product,
          quantity: localCart[existingIndex].quantity + quantity,
          createdAt: localCart[existingIndex].createdAt,
          updatedAt: DateTime.now(),
        );
      } else {
        // Generate sequential negative IDs for local cart items
        final newId = localCart.isEmpty
            ? -1
            : localCart.map((e) => e.id).reduce((a, b) => a < b ? a : b) - 1;

        final newItem = CartModel(
          id: newId,
          product: product,
          quantity: quantity,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        localCart.add(newItem);
      }

      await _saveLocalCart(localCart);
    } catch (e) {
      debugPrint('Error adding to local cart: $e');
      rethrow;
    }
  }

  Future<void> removeFromCart(int itemId) async {
    try {
      if (_isAuthenticated) {
        await supabase.from('cart_items').delete().eq('id', itemId);
      } else {
        final localCart = await _fetchLocalCart();
        localCart.removeWhere((item) => item.id == itemId);
        await _saveLocalCart(localCart);
      }
    } catch (e) {
      debugPrint('Error removing from cart: $e');
      rethrow;
    }
  }

  Future<void> clearCart() async {
    try {
      if (_isAuthenticated) {
        await supabase.from('cart_items').delete().eq('user_id', _userId!);
      } else {
        await _clearLocalCart();
      }
    } catch (e) {
      debugPrint('Error clearing cart: $e');
      rethrow;
    }
  }

  Future<void> updateQuantity(int itemId, int quantity) async {
    if (quantity <= 0) {
      throw ArgumentError('Quantity must be greater than 0');
    }

    try {
      if (_isAuthenticated) {
        await supabase
            .from('cart_items')
            .update({
              'quantity': quantity,
              'updated_at': DateTime.now().toIso8601String(),
            })
            .eq('id', itemId);
      } else {
        final localCart = await _fetchLocalCart();
        final index = localCart.indexWhere((item) => item.id == itemId);

        if (index != -1) {
          localCart[index] = CartModel(
            id: localCart[index].id,
            product: localCart[index].product,
            quantity: quantity,
            createdAt: localCart[index].createdAt,
            updatedAt: DateTime.now(),
          );
          await _saveLocalCart(localCart);
        }
      }
    } catch (e) {
      debugPrint('Error updating quantity: $e');
      rethrow;
    }
  }
}
