import 'dart:io';

import 'package:pawsy/features/home/models/register_lost_pet.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RegisterLostPetService {
  RegisterLostPetService(this._client);

  final SupabaseClient _client;
  static const String _tableName = 'lost_pets';
  static const String _storageBucket = 'lost-pets';

  Future<void> registerLostPet(
    RegisterLostPetModel lostPet,
    File imageFile,
  ) async {
    if (!imageFile.existsSync()) {
      throw ArgumentError('Image file does not exist');
    }

    final imageUrl = await _uploadImage(imageFile, lostPet.name);

    await _insertLostPetRecord(lostPet, imageUrl);
  }

  Future<String> _uploadImage(File imageFile, String petName) async {
    final fileName = _generateFileName(petName, imageFile);

    await _client.storage
        .from(_storageBucket)
        .upload(
          fileName,
          imageFile,
          fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
        );

    return _client.storage.from(_storageBucket).getPublicUrl(fileName);
  }

  Future<void> _insertLostPetRecord(
    RegisterLostPetModel lostPet,
    String imageUrl,
  ) async {
    await _client.from(_tableName).insert({
      'name': lostPet.name,
      'category': lostPet.category.name,
      'gender': lostPet.gender.name,
      'description': lostPet.description,
      'img_url': imageUrl,
    });
  }

  String _generateFileName(String petName, File imageFile) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final sanitized = petName
        .replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_')
        .toLowerCase();

    final truncated = sanitized.length > 20
        ? sanitized.substring(0, 20)
        : sanitized;

    final extension = imageFile.path.split('.').last;
    return '${timestamp}_${truncated.isNotEmpty ? truncated : "pet"}.$extension';
  }
}
