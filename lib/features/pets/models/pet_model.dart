import 'package:json_annotation/json_annotation.dart';

part 'pet_model.g.dart';

@JsonSerializable()
class PetModel {
  final String id;
  final String name;
  final String breed;
  final int age;
  final double weight;
  final PetGender gender;
  @JsonKey(name: 'img_url')
  final String imgUrl;
  final PetCategory category;
  @JsonKey(name: 'is_favorite')
  bool isFavorite;
  final String description;
  final String location;
  @JsonKey(name: 'characteristics')
  final List<String> characteristics;

  PetModel({
    required this.id,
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

  factory PetModel.fromJson(Map<String, dynamic> json) =>
      _$PetModelFromJson(json);

  Map<String, dynamic> toJson() => _$PetModelToJson(this);
}

enum PetGender {
  @JsonValue('male')
  male,
  @JsonValue('female')
  female,
}

enum PetCategory {
  @JsonValue('dogs')
  dogs,
  @JsonValue('cats')
  cats,
}
