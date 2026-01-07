import 'package:json_annotation/json_annotation.dart';

part 'promo_code_model.g.dart';

@JsonSerializable()
class PromoCodeModel {
  final String id;
  final String code;

  @JsonKey(name: 'discount_type')
  final DiscountType discountType;

  @JsonKey(name: 'discount_value')
  final double discountValue;

  @JsonKey(name: 'min_order_amount', defaultValue: 0)
  final double minOrderAmount;

  @JsonKey(name: 'max_discount_amount')
  final double? maxDiscountAmount;

  @JsonKey(name: 'valid_from')
  final DateTime validFrom;

  @JsonKey(name: 'valid_until')
  final DateTime validUntil;

  @JsonKey(name: 'max_uses')
  final int? maxUses;

  @JsonKey(name: 'uses_count', defaultValue: 0)
  final int usesCount;

  @JsonKey(name: 'max_uses_per_user', defaultValue: 1)
  final int maxUsesPerUser;

  @JsonKey(name: 'is_active', defaultValue: true)
  final bool isActive;

  PromoCodeModel({
    required this.id,
    required this.code,
    required this.discountType,
    required this.discountValue,
    this.minOrderAmount = 0,
    this.maxDiscountAmount,
    required this.validFrom,
    required this.validUntil,
    this.maxUses,
    this.usesCount = 0,
    this.maxUsesPerUser = 1,
    this.isActive = true,
  });

  factory PromoCodeModel.fromJson(Map<String, dynamic> json) =>
      _$PromoCodeModelFromJson(json);

  Map<String, dynamic> toJson() => _$PromoCodeModelToJson(this);

  /// Calculates the discount amount for a given order total
  double calculateDiscount(double orderTotal) {
    if (orderTotal < minOrderAmount) {
      return 0;
    }

    double discount = 0;
    if (discountType == DiscountType.percentage) {
      discount = orderTotal * (discountValue / 100);
      if (maxDiscountAmount != null && discount > maxDiscountAmount!) {
        discount = maxDiscountAmount!;
      }
    } else {
      discount = discountValue;
      if (discount > orderTotal) {
        discount = orderTotal;
      }
    }

    return discount;
  }

  bool isValid(DateTime now) {
    if (!isActive) return false;
    if (now.isBefore(validFrom) || now.isAfter(validUntil)) {
      return false;
    }
    if (maxUses != null && usesCount >= maxUses!) {
      return false;
    }
    return true;
  }
}

enum DiscountType {
  @JsonValue('percentage')
  percentage,

  @JsonValue('fixed')
  fixed,
}
