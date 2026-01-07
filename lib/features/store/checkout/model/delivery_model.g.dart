// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryModel _$DeliveryModelFromJson(Map<String, dynamic> json) =>
    DeliveryModel(
      label: $enumDecode(_$AddressLabelEnumMap, json['label']),
      address: json['address'] as String,
      postalCode: json['postal_code'] as String,
    );

Map<String, dynamic> _$DeliveryModelToJson(DeliveryModel instance) =>
    <String, dynamic>{
      'label': _$AddressLabelEnumMap[instance.label]!,
      'address': instance.address,
      'postal_code': instance.postalCode,
    };

const _$AddressLabelEnumMap = {
  AddressLabel.home: 'home',
  AddressLabel.work: 'work',
  AddressLabel.other: 'other',
};
