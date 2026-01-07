import 'package:pawsy/features/pets/models/pet_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PetService {
  PetService(this._client);

  final SupabaseClient _client;

  Future<List<PetModel>> getPets() async {
    try {
      final response = await _client
          .from('pets')
          .select()
          .order('created_at', ascending: false);

      return (response as List)
          .map((json) => PetModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch pets: $e');
    }
  }
}
