import 'package:flutter/material.dart';
import 'package:pawsy/common/theme/pawsy_colors.dart';

class PawsyTextTheme {
  PawsyTextTheme._();

  static TextTheme textTheme = const TextTheme(
    headlineLarge: TextStyle(
      fontSize: 24,
      color: PawsyColors.text,
      fontWeight: .w600,
      fontFamily: 'Comfortaa',
    ),
    headlineMedium: TextStyle(
      fontSize: 20,
      color: PawsyColors.text,
      fontWeight: .w600,
      fontFamily: 'Comfortaa',
    ),
    headlineSmall: TextStyle(
      fontSize: 18,
      color: PawsyColors.text,
      fontWeight: .w600,
      fontFamily: 'Comfortaa',
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      color: PawsyColors.text,
      fontFamily: 'Inter',
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      color: PawsyColors.text,
      fontFamily: 'Inter',
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      color: PawsyColors.text,
      fontFamily: 'Inter',
    ),
  );
}
