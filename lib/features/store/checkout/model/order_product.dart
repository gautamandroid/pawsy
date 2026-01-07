import 'package:json_annotation/json_annotation.dart';
import 'package:pawsy/features/store/model/product_model.dart';

part 'order_product.g.dart';

@JsonSerializable(explicitToJson: true)
class OrderProduct {
  final ProductModel product;
  final int quantity;

  const OrderProduct({required this.product, required this.quantity});

  factory OrderProduct.fromJson(Map<String, dynamic> json) =>
      _$OrderProductFromJson(json);

  Map<String, dynamic> toJson() => _$OrderProductToJson(this);

  String get name => product.name;
  double get price => product.price;
}
