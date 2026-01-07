import 'package:json_annotation/json_annotation.dart';
import 'package:pawsy/features/store/checkout/model/delivery_model.dart';
import 'package:pawsy/features/store/checkout/model/order_product.dart';

part 'checkout_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CheckoutModel {
  final int? id;

  @JsonKey(name: 'user_id')
  final String userId;

  @JsonKey(name: 'order_number')
  final String orderNumber;

  @JsonKey(name: 'order_placed_date')
  final DateTime orderPlacedDate;

  final double total;

  final List<OrderProduct> products;

  @JsonKey(name: 'delivery_address')
  final DeliveryModel deliveryAddress;

  @JsonKey(name: 'promo_code_id')
  final String? promoCodeId;

  @JsonKey(name: 'discount_amount', defaultValue: 0)
  final double discountAmount;

  CheckoutModel({
    this.id,
    required this.userId,
    required this.orderNumber,
    required this.orderPlacedDate,
    required this.total,
    required this.products,
    required this.deliveryAddress,
    this.promoCodeId,
    this.discountAmount = 0,
  });

  factory CheckoutModel.fromJson(Map<String, dynamic> json) =>
      _$CheckoutModelFromJson(json);

  Map<String, dynamic> toJson() => _$CheckoutModelToJson(this);
}
