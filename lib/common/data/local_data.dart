import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PetCategoryModel {
  final String name;
  final String imageUrl;
  final Color bgColor;
  final bool isSelected;

  PetCategoryModel({
    required this.name,
    required this.imageUrl,
    required this.bgColor,
    this.isSelected = false,
  });

  PetCategoryModel copyWith({
    String? name,
    String? imageUrl,
    Color? bgColor,
    bool? isSelected,
  }) {
    return PetCategoryModel(
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      bgColor: bgColor ?? this.bgColor,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}

// English values for database storage
const List<String> petCategoryEnglishValues = ['dog', 'cat'];
const List<String> petGenderEnglishValues = ['male', 'female'];

// Translated display values
List<String> get petCategoryTranslatedItems =>
    petCategoryEnglishValues.map((e) => e.tr()).toList();
List<String> get petGenderTranslatedItems =>
    petGenderEnglishValues.map((e) => e.tr()).toList();

final List<PetCategoryModel> petCategoryItems = [
  PetCategoryModel(
    name: 'dog',
    imageUrl: 'assets/icons/dog.png',
    bgColor: Colors.blue.shade100,
    isSelected: false,
  ),
  PetCategoryModel(
    name: 'cat',
    imageUrl: 'assets/icons/cat.png',
    bgColor: Colors.red.shade100,
    isSelected: false,
  ),
];

final List<String> petAgeItems = [
  '1',
  '2',
  '3',
  '4',
  '5',
  '6',
  '7',
  '8',
  '9',
  '10+',
];
final List<String> petGenderItems = petGenderEnglishValues;
