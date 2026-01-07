// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promo_code_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PromoCodeModel _$PromoCodeModelFromJson(Map<String, dynamic> json) =>
    PromoCodeModel(
      id: json['id'] as String,
      code: json['code'] as String,
      discountType: $enumDecode(_$DiscountTypeEnumMap, json['discount_type']),
      discountValue: (json['discount_value'] as num).toDouble(),
      minOrderAmount: (json['min_order_amount'] as num?)?.toDouble() ?? 0,
      maxDiscountAmount: (json['max_discount_amount'] as num?)?.toDouble(),
      validFrom: DateTime.parse(json['valid_from'] as String),
      validUntil: DateTime.parse(json['valid_until'] as String),
      maxUses: (json['max_uses'] as num?)?.toInt(),
      usesCount: (json['uses_count'] as num?)?.toInt() ?? 0,
      maxUsesPerUser: (json['max_uses_per_user'] as num?)?.toInt() ?? 1,
      isActive: json['is_active'] as bool? ?? true,
    );

Map<String, dynamic> _$PromoCodeModelToJson(PromoCodeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'discount_type': _$DiscountTypeEnumMap[instance.discountType]!,
      'discount_value': instance.discountValue,
      'min_order_amount': instance.minOrderAmount,
      'max_discount_amount': instance.maxDiscountAmount,
      'valid_from': instance.validFrom.toIso8601String(),
      'valid_until': instance.validUntil.toIso8601String(),
      'max_uses': instance.maxUses,
      'uses_count': instance.usesCount,
      'max_uses_per_user': instance.maxUsesPerUser,
      'is_active': instance.isActive,
    };

const _$DiscountTypeEnumMap = {
  DiscountType.percentage: 'percentage',
  DiscountType.fixed: 'fixed',
};
