// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_pet_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterPetModel _$RegisterPetModelFromJson(Map<String, dynamic> json) =>
    RegisterPetModel(
      name: json['name'] as String,
      breed: json['breed'] as String,
      age: (json['age'] as num).toInt(),
      weight: (json['weight'] as num).toDouble(),
      gender: $enumDecode(_$PetGenderEnumMap, json['gender']),
      imgUrl: json['img_url'] as String,
      isFavorite: json['is_favorite'] as bool? ?? false,
      category: $enumDecode(_$PetCategoryEnumMap, json['category']),
      description: json['description'] as String,
      location: json['location'] as String,
      characteristics:
          (json['characteristics'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$RegisterPetModelToJson(RegisterPetModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'breed': instance.breed,
      'age': instance.age,
      'weight': instance.weight,
      'gender': _$PetGenderEnumMap[instance.gender]!,
      'img_url': instance.imgUrl,
      'category': _$PetCategoryEnumMap[instance.category]!,
      'is_favorite': instance.isFavorite,
      'description': instance.description,
      'location': instance.location,
      'characteristics': instance.characteristics,
    };

const _$PetGenderEnumMap = {PetGender.male: 'male', PetGender.female: 'female'};

const _$PetCategoryEnumMap = {
  PetCategory.dogs: 'dogs',
  PetCategory.cats: 'cats',
};
