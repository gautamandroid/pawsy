import 'package:easy_localization/easy_localization.dart';
import 'package:pawsy/features/store/checkout/model/delivery_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileService {
  ProfileService(this._client);
  final SupabaseClient _client;

  String? get _userId => _client.auth.currentUser?.id;
  bool get _isAuthenticated => _userId != null;
  bool get isAuthenticated => _isAuthenticated;

  Future<bool> updateProfile({
    String? email,
    String? name,
    String? phone,
  }) async {
    if (!_isAuthenticated) {
      throw AuthException('noAuthenticatedUserFound'.tr());
    }

    final user = _client.auth.currentUser!;
    final emailChanged = email != null && email != user.email;

    final updatedMetadata = <String, dynamic>{
      ...?user.userMetadata,
      if (name != null && name.isNotEmpty) 'full_name': name,
      if (phone != null && phone.isNotEmpty) 'phone': phone,
    };

    await _client.auth.updateUser(
      UserAttributes(email: emailChanged ? email : null, data: updatedMetadata),
    );

    if ((name != null && name.isNotEmpty) ||
        (phone != null && phone.isNotEmpty)) {
      final updateData = <String, dynamic>{
        'id': _userId,
        'updated_at': DateTime.now().toIso8601String(),
      };
      if (name != null && name.isNotEmpty) {
        updateData['full_name'] = name;
      }
      if (phone != null && phone.isNotEmpty) {
        updateData['phone'] = phone;
      }
      await _client.from('profiles').upsert(updateData);
    }

    return emailChanged;
  }

  Future<void> updateDeliveryAddress(
    DeliveryModel address, {
    String? fullName,
  }) async {
    if (!_isAuthenticated) {
      throw AuthException('noAuthenticatedUserFound'.tr());
    }

    final updateData = <String, dynamic>{
      'id': _userId,
      'delivery_address': address.toJson(),
      'updated_at': DateTime.now().toIso8601String(),
    };

    if (fullName != null && fullName.isNotEmpty) {
      updateData['full_name'] = fullName;

      final user = _client.auth.currentUser!;
      await _client.auth.updateUser(
        UserAttributes(data: {...?user.userMetadata, 'full_name': fullName}),
      );
    }

    await _client.from('profiles').upsert(updateData);
  }

  Future<String?> fetchFullName() async {
    if (!_isAuthenticated) {
      throw AuthException('noAuthenticatedUserFound'.tr());
    }

    final user = _client.auth.currentUser!;
    final metadataName = user.userMetadata?['full_name'];
    if (metadataName != null &&
        metadataName is String &&
        metadataName.isNotEmpty) {
      return metadataName;
    }

    final data = await _client
        .from('profiles')
        .select('full_name')
        .eq('id', _userId!)
        .maybeSingle();

    return data?['full_name'] as String?;
  }

  Future<String?> fetchPhone() async {
    if (!_isAuthenticated) {
      throw AuthException('noAuthenticatedUserFound'.tr());
    }

    final user = _client.auth.currentUser!;
    final metadataPhone = user.userMetadata?['phone'];
    if (metadataPhone != null &&
        metadataPhone is String &&
        metadataPhone.isNotEmpty) {
      return metadataPhone;
    }

    final data = await _client
        .from('profiles')
        .select('phone')
        .eq('id', _userId!)
        .maybeSingle();

    return data?['phone'] as String?;
  }

  Future<DeliveryModel?> fetchDeliveryAddress() async {
    if (!_isAuthenticated) {
      throw AuthException('noAuthenticatedUserFound'.tr());
    }

    final data = await _client
        .from('profiles')
        .select('delivery_address')
        .eq('id', _userId!)
        .maybeSingle();

    final json = data?['delivery_address'];
    if (json == null) return null;

    try {
      final Map<String, dynamic> addressMap = json is Map<String, dynamic>
          ? json
          : Map<String, dynamic>.from(json as Map);
      return DeliveryModel.fromJson(addressMap);
    } catch (e) {
      return null;
    }
  }
}
