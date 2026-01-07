import 'package:pawsy/features/profile/favorite/model/favorite_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FavoritesService {
  FavoritesService(this._client);

  final SupabaseClient _client;
  static const String _tableName = 'favorites';

  String? get _currentUserId => _client.auth.currentUser?.id;

  String _requireUserId() {
    final userId = _currentUserId;
    if (userId == null) {
      throw const AuthException('No authenticated user found');
    }
    return userId;
  }

  Future<bool> isFavorited({
    required String itemId,
    required FavoriteType itemType,
  }) async {
    final userId = _currentUserId;
    if (userId == null) return false;

    final response = await _client
        .from(_tableName)
        .select('id')
        .eq('user_id', userId)
        .eq('item_id', itemId)
        .eq('item_type', itemType.name)
        .maybeSingle();

    return response != null;
  }

  Future<Set<String>> getFavoriteIds({required FavoriteType itemType}) async {
    final userId = _currentUserId;
    if (userId == null) return {};

    final response = await _client
        .from(_tableName)
        .select('item_id')
        .eq('user_id', userId)
        .eq('item_type', itemType.name);

    return (response as List).map((json) => json['item_id'] as String).toSet();
  }

  Future<void> addFavorite({
    required String itemId,
    required FavoriteType itemType,
  }) async {
    final userId = _requireUserId();

    await _client.from(_tableName).insert({
      'user_id': userId,
      'item_id': itemId,
      'item_type': itemType.name,
    });
  }

  Future<void> removeFavorite({
    required String itemId,
    required FavoriteType itemType,
  }) async {
    final userId = _requireUserId();

    await _client.from(_tableName).delete().match({
      'user_id': userId,
      'item_id': itemId,
      'item_type': itemType.name,
    });
  }

  Future<bool> toggleFavorite({
    required String itemId,
    required FavoriteType itemType,
  }) async {
    final isFav = await isFavorited(itemId: itemId, itemType: itemType);
    if (isFav) {
      await removeFavorite(itemId: itemId, itemType: itemType);
      return false;
    } else {
      await addFavorite(itemId: itemId, itemType: itemType);
      return true;
    }
  }

  Future<void> removeAllFavorites({required FavoriteType itemType}) async {
    final userId = _requireUserId();

    await _client
        .from(_tableName)
        .delete()
        .eq('user_id', userId)
        .eq('item_type', itemType.name);
  }
}
