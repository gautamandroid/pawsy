import 'package:json_annotation/json_annotation.dart';
import 'package:pawsy/features/store/model/product_model.dart';

part 'cart_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CartModel {
  final int id;

  @JsonKey(name: 'product_id', fromJson: _productFromJson, toJson: _productToJson)
  final ProductModel product;

  @JsonKey(defaultValue: 1)
  final int quantity;

  @JsonKey(name: 'created_at', fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime createdAt;

  @JsonKey(name: 'updated_at', fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime updatedAt;

  CartModel({
    required this.id,
    required this.product,
    required this.quantity,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) => _$CartModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartModelToJson(this);

  // Custom converters
  static ProductModel _productFromJson(dynamic json) {
    Map<String, dynamic> ensureProductMap(dynamic jsonMap) {
      final map = Map<String, dynamic>.from(jsonMap);
      // Provide default values for missing fields
      map['id'] = map['id'] ?? 'unknown_id';
      map['name'] = map['name'] ?? 'Unknown';
      map['img_url'] = map['img_url'] ?? 'assets/supplies/acana1.png';
      map['price'] = map['price'] ?? 0.0;
      map['brand'] = map['brand'] ?? '';
      map['rating'] = map['rating'] ?? 0.0;
      map['category'] = map['category'] ?? 'food';
      map['description'] = map['description'] ?? '';
      map['is_favorite'] = map['is_favorite'] ?? false;
      return map;
    }

    if (json is List && json.isNotEmpty) {
      return ProductModel.fromJson(ensureProductMap(json.first));
    } else if (json is Map<String, dynamic>) {
      return ProductModel.fromJson(ensureProductMap(json));
    } else {
      throw Exception('Invalid product data in cart item: $json');
    }
  }

  static dynamic _productToJson(ProductModel product) => product.toJson();

  static DateTime _dateTimeFromJson(dynamic value) {
    if (value == null) return DateTime.now();
    try {
      return DateTime.parse(value.toString());
    } catch (_) {
      return DateTime.now();
    }
  }

  static String _dateTimeToJson(DateTime dateTime) => dateTime.toIso8601String();
}
