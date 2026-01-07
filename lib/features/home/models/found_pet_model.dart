import 'package:json_annotation/json_annotation.dart';

part 'found_pet_model.g.dart';

@JsonSerializable()
class FoundPetModel {
  final String name;
  final String email;
  final String phone;

  FoundPetModel({required this.name, required this.email, required this.phone});

  factory FoundPetModel.fromJson(Map<String, dynamic> json) =>
      _$FoundPetModelFromJson(json);

  Map<String, dynamic> toJson() => _$FoundPetModelToJson(this);
}
