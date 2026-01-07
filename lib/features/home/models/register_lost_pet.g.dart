// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_lost_pet.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterLostPetModel _$RegisterLostPetModelFromJson(
  Map<String, dynamic> json,
) => RegisterLostPetModel(
  name: json['name'] as String,
  category: $enumDecode(_$PetCategoryEnumMap, json['category']),
  gender: $enumDecode(_$PetGenderEnumMap, json['gender']),
  description: json['description'] as String,
  imgUrl: json['img_url'] as String,
);

Map<String, dynamic> _$RegisterLostPetModelToJson(
  RegisterLostPetModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'category': _$PetCategoryEnumMap[instance.category]!,
  'gender': _$PetGenderEnumMap[instance.gender]!,
  'description': instance.description,
  'img_url': instance.imgUrl,
};

const _$PetCategoryEnumMap = {
  PetCategory.dogs: 'dogs',
  PetCategory.cats: 'cats',
};

const _$PetGenderEnumMap = {PetGender.male: 'male', PetGender.female: 'female'};
