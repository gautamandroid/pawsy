import 'package:json_annotation/json_annotation.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';

part 'register_pet_model.g.dart';

@JsonSerializable()
class RegisterPetModel {
  final String name;
  final String breed;
  final int age;
  final double weight;
  final PetGender gender;
  @JsonKey(name: 'img_url')
  final String imgUrl;
  final PetCategory category;
  @JsonKey(name: 'is_favorite')
  final bool isFavorite;
  final String description;
  final String location;
  @JsonKey(name: 'characteristics')
  final List<String> characteristics;

  RegisterPetModel({
    required this.name,
    required this.breed,
    required this.age,
    required this.weight,
    required this.gender,
    required this.imgUrl,
    this.isFavorite = false,
    required this.category,
    required this.description,
    required this.location,
    this.characteristics = const [],
  });

  factory RegisterPetModel.fromJson(Map<String, dynamic> json) =>
      _$RegisterPetModelFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterPetModelToJson(this);
}
