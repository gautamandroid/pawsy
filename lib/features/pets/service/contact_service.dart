import 'package:supabase_flutter/supabase_flutter.dart';

class ContactService {
  ContactService(this._client);

  final SupabaseClient _client;

  Future<void> submitContactMessage({
    required String petId,
    required String fullName,
    required String email,
    required String phone,
  }) async {
    try {
      await _client.from('contact_messages').insert({
        'pet_id': petId,
        'full_name': fullName,
        'email': email,
        'phone': phone,
      });
    } catch (e) {
      throw Exception('Failed to submit contact message: $e');
    }
  }
}
