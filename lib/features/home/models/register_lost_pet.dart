import 'package:json_annotation/json_annotation.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';

part 'register_lost_pet.g.dart';

@JsonSerializable()
class RegisterLostPetModel {
  final String name;
  final PetCategory category;
  final PetGender gender;
  final String description;
  @JsonKey(name: 'img_url')
  final String imgUrl;

  RegisterLostPetModel({
    required this.name,
    required this.category,
    required this.gender,
    required this.description,
    required this.imgUrl,
  });

  factory RegisterLostPetModel.fromJson(Map<String, dynamic> json) =>
      _$RegisterLostPetModelFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterLostPetModelToJson(this);
}
