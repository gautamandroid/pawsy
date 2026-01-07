import 'package:json_annotation/json_annotation.dart';

part 'delivery_model.g.dart';

@JsonSerializable()
class DeliveryModel {
  final AddressLabel label;
  final String address;

  @JsonKey(name: 'postal_code')
  final String postalCode;

  const DeliveryModel({
    required this.label,
    required this.address,
    required this.postalCode,
  });

  factory DeliveryModel.fromJson(Map<String, dynamic> json) =>
      _$DeliveryModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryModelToJson(this);
}

enum AddressLabel {
  @JsonValue('home')
  home,

  @JsonValue('work')
  work,

  @JsonValue('other')
  other,
}

extension AddressLabelX on AddressLabel {
  String get displayName => switch (this) {
    AddressLabel.home => 'addressHome',
    AddressLabel.work => 'addressWork',
    AddressLabel.other => 'addressOther',
  };
}
