import 'package:pawsy/features/home/models/volunteer_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RegisterVolunteerService {
  RegisterVolunteerService(this._client);

  final SupabaseClient _client;
  static const String _tableName = 'volunteers';

  Future<void> registerVolunteer(VolunteerModel volunteer) async {
    try {
      await _client.from(_tableName).insert({
        'full_name': volunteer.fullName,
        'email': volunteer.email,
        'phone': volunteer.phone,
        'location_code': volunteer.location.code,
        'location_name': volunteer.location.name,
      });
    } catch (e) {
      throw Exception('Failed to register volunteer: $e');
    }
  }
}
