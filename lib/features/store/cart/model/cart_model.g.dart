// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartModel _$CartModelFromJson(Map<String, dynamic> json) => CartModel(
  id: (json['id'] as num).toInt(),
  product: CartModel._productFromJson(json['product_id']),
  quantity: (json['quantity'] as num?)?.toInt() ?? 1,
  createdAt: CartModel._dateTimeFromJson(json['created_at']),
  updatedAt: CartModel._dateTimeFromJson(json['updated_at']),
);

Map<String, dynamic> _$CartModelToJson(CartModel instance) => <String, dynamic>{
  'id': instance.id,
  'product_id': CartModel._productToJson(instance.product),
  'quantity': instance.quantity,
  'created_at': CartModel._dateTimeToJson(instance.createdAt),
  'updated_at': CartModel._dateTimeToJson(instance.updatedAt),
};
