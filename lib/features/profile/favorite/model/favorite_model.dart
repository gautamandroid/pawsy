import 'package:json_annotation/json_annotation.dart';

part 'favorite_model.g.dart';

@JsonSerializable()
class FavoriteModel {
  const FavoriteModel({
    this.id,
    required this.userId,
    required this.itemId,
    required this.itemType,
    required this.createdAt,
  });

  final String? id;

  @JsonKey(name: 'user_id')
  final String userId;

  @JsonKey(name: 'item_id')
  final String itemId;

  @JsonKey(name: 'item_type')
  final FavoriteType itemType;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  factory FavoriteModel.fromJson(Map<String, dynamic> json) =>
      _$FavoriteModelFromJson(json);

  Map<String, dynamic> toJson() => _$FavoriteModelToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum FavoriteType {
  @JsonValue('pet')
  pet,

  @JsonValue('product')
  product,
}
