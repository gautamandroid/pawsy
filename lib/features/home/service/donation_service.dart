import 'package:supabase_flutter/supabase_flutter.dart';

class DonationService {
  DonationService(this._client);

  final SupabaseClient _client;
  static const String _tableName = 'donations';

  Future<void> donate({required double amount, required String email}) async {
    try {
      await _client.from(_tableName).insert({
        'amount': amount,
        'email': email,
        'created_date': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      throw Exception('Failed to process donation: $e');
    }
  }
}
