import 'package:flutter/material.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';

extension TopOffsetExtension on BuildContext {
  double get topOffset {
    final mediaQuery = MediaQuery.of(this);
    final appBarHeight = kToolbarHeight;
    final tabBarHeight = kTextTabBarHeight;
    return (appBarHeight + tabBarHeight + mediaQuery.padding.top) / 0.7;
  }
}

extension PetGenderExtension on PetGender {
  String get displayName {
    return switch (this) {
      PetGender.male => 'male',
      PetGender.female => 'female',
    };
  }
}
