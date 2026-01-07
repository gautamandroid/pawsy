import 'package:pawsy/features/store/model/product_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductService {
  const ProductService(this._client);

  final SupabaseClient _client;

  Future<List<ProductModel>> getProducts() async {
    final response = await _client
        .from('products')
        .select()
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    if (query.trim().isEmpty) return [];

    final response = await _client
        .from('products')
        .select()
        .ilike('name', '%$query%')
        .order('created_at', ascending: false)
        .limit(20);

    return (response as List)
        .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
