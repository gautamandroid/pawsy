// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'found_pet_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FoundPetModel _$FoundPetModelFromJson(Map<String, dynamic> json) =>
    FoundPetModel(
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
    );

Map<String, dynamic> _$FoundPetModelToJson(FoundPetModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
    };
