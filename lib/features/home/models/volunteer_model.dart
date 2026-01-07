import 'package:json_annotation/json_annotation.dart';
import 'package:pawsy/features/home/models/location_data.dart';

part 'volunteer_model.g.dart';

@JsonSerializable(explicitToJson: true)
class VolunteerModel {
  final String fullName;
  final String email;
  final String phone;
  final LocationModel location;

  VolunteerModel({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.location,
  });

  factory VolunteerModel.fromJson(Map<String, dynamic> json) =>
      _$VolunteerModelFromJson(json);

  Map<String, dynamic> toJson() => _$VolunteerModelToJson(this);
}
