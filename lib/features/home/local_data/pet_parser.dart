import 'package:pawsy/features/pets/models/pet_model.dart';

class PetParser {
  static PetCategory? parseCategory(String? value) {
    return switch (value?.toLowerCase()) {
      'dog' => PetCategory.dogs,
      'cat' => PetCategory.cats,
      _ => null,
    };
  }

  static PetGender? parseGender(String? value) {
    return switch (value?.toLowerCase()) {
      'male' => PetGender.male,
      'female' => PetGender.female,
      _ => null,
    };
  }

  static int? parseAge(String? value) {
    if (value == null || value.isEmpty) return null;
    final cleaned = value.replaceAll('+', '').trim();
    return int.tryParse(cleaned);
  }

  static double? parseWeight(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    return double.tryParse(value.trim());
  }
}
