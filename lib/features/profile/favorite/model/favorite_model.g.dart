// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoriteModel _$FavoriteModelFromJson(Map<String, dynamic> json) =>
    FavoriteModel(
      id: json['id'] as String?,
      userId: json['user_id'] as String,
      itemId: json['item_id'] as String,
      itemType: $enumDecode(_$FavoriteTypeEnumMap, json['item_type']),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$FavoriteModelToJson(FavoriteModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'item_id': instance.itemId,
      'item_type': _$FavoriteTypeEnumMap[instance.itemType]!,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$FavoriteTypeEnumMap = {
  FavoriteType.pet: 'pet',
  FavoriteType.product: 'product',
};
