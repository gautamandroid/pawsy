import 'package:json_annotation/json_annotation.dart';
import 'package:pawsy/common/extensions.dart';

part 'product_model.g.dart';

@JsonSerializable()
class ProductModel {
  final String id;
  final String name;
  final String brand;
  final double price;
  final double rating;

  @JsonKey(name: 'img_url')
  final String imgUrl;

  @JsonKey(fromJson: categoryFromString, toJson: _categoryToJson)
  final StoreCategory category;

  @JsonKey(name: 'is_favorite')
  final bool isFavorite;

  final String description;

  const ProductModel({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.rating,
    required this.imgUrl,
    required this.category,
    this.isFavorite = false,
    required this.description,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);

  ProductModel copyWith({bool? isFavorite}) {
    return ProductModel(
      id: id,
      name: name,
      brand: brand,
      price: price,
      rating: rating,
      imgUrl: imgUrl,
      category: category,
      isFavorite: isFavorite ?? this.isFavorite,
      description: description,
    );
  }

  static String _categoryToJson(StoreCategory category) => category.name;
}

StoreCategory categoryFromString(String value) {
  return switch (value.toLowerCase()) {
    'food' => StoreCategory.food,
    'toys' => StoreCategory.toys,
    'accessories' => StoreCategory.accessories,
    'health' => StoreCategory.health,
    _ => StoreCategory.food,
  };
}
