import 'dart:io';

import 'package:pawsy/features/home/models/register_pet_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RegisterPetService {
  RegisterPetService(this._client);

  final SupabaseClient _client;
  static const String _tableName = 'pets';
  static const String _storageBucket = 'pets';

  Future<void> registerPet(RegisterPetModel pet, File imageFile) async {
    if (!imageFile.existsSync()) {
      throw ArgumentError('Image file does not exist');
    }

    final imageUrl = await _uploadImage(imageFile, pet.name);

    await _insertPetRecord(pet, imageUrl);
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

  Future<void> _insertPetRecord(RegisterPetModel pet, String imageUrl) async {
    await _client.from(_tableName).insert({
      'name': pet.name,
      'category': pet.category.name,
      'gender': pet.gender.name,
      'description': pet.description,
      'location': pet.location,
      'characteristics': pet.characteristics,
      'img_url': imageUrl,
      'is_favorite': pet.isFavorite,
      'breed': pet.breed,
      'age': pet.age,
      'weight': pet.weight,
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
