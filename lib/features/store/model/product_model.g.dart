// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) => ProductModel(
  id: json['id'] as String,
  name: json['name'] as String,
  brand: json['brand'] as String,
  price: (json['price'] as num).toDouble(),
  rating: (json['rating'] as num).toDouble(),
  imgUrl: json['img_url'] as String,
  category: categoryFromString(json['category'] as String),
  isFavorite: json['is_favorite'] as bool? ?? false,
  description: json['description'] as String,
);

Map<String, dynamic> _$ProductModelToJson(ProductModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'brand': instance.brand,
      'price': instance.price,
      'rating': instance.rating,
      'img_url': instance.imgUrl,
      'category': ProductModel._categoryToJson(instance.category),
      'is_favorite': instance.isFavorite,
      'description': instance.description,
    };
