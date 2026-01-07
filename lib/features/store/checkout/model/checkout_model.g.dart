// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckoutModel _$CheckoutModelFromJson(Map<String, dynamic> json) =>
    CheckoutModel(
      id: (json['id'] as num?)?.toInt(),
      userId: json['user_id'] as String,
      orderNumber: json['order_number'] as String,
      orderPlacedDate: DateTime.parse(json['order_placed_date'] as String),
      total: (json['total'] as num).toDouble(),
      products: (json['products'] as List<dynamic>)
          .map((e) => OrderProduct.fromJson(e as Map<String, dynamic>))
          .toList(),
      deliveryAddress: DeliveryModel.fromJson(
        json['delivery_address'] as Map<String, dynamic>,
      ),
      promoCodeId: json['promo_code_id'] as String?,
      discountAmount: (json['discount_amount'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$CheckoutModelToJson(CheckoutModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'order_number': instance.orderNumber,
      'order_placed_date': instance.orderPlacedDate.toIso8601String(),
      'total': instance.total,
      'products': instance.products.map((e) => e.toJson()).toList(),
      'delivery_address': instance.deliveryAddress.toJson(),
      'promo_code_id': instance.promoCodeId,
      'discount_amount': instance.discountAmount,
    };
