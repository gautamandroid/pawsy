import 'package:supabase_flutter/supabase_flutter.dart';

class RegisterService {
  RegisterService(this._client);

  final SupabaseClient _client;

  Future<void> registerWithEmailPassword({
    required String email,
    required String password,
  }) async {
    await _client.auth.signUp(email: email, password: password);
  }
}
