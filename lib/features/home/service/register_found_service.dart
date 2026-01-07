import 'package:pawsy/features/home/models/found_pet_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RegisterFoundPetService {
  RegisterFoundPetService(this._client);

  final SupabaseClient _client;
  static const String _tableName = 'found_pets';

  Future<void> registerFoundPet(FoundPetModel foundPet) async {
    try {
      await _client.from(_tableName).insert({
        'name': foundPet.name,
        'email': foundPet.email,
        'phone': foundPet.phone,
      });
    } catch (e) {
      throw Exception('Failed to register found pet: $e');
    }
  }
}
