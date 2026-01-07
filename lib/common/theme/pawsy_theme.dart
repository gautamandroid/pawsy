import 'package:flutter/material.dart';
import 'package:pawsy/common/theme/pawsy_colors.dart';
import 'package:pawsy/common/theme/pawsy_text_theme.dart';

final ThemeData pawsyLightTheme = ThemeData(
  brightness: Brightness.light,
  colorScheme: const ColorScheme(
    brightness: Brightness.light,
    primary: PawsyColors.primary,
    onPrimary: PawsyColors.neutralLight, // Text/icons on primary
    secondary: PawsyColors.secondary,
    onSecondary: PawsyColors.text, // Text/icons on secondary
    tertiary: PawsyColors.tertiary,
    onTertiary: PawsyColors.text,
    error: PawsyColors.error,
    onError: PawsyColors.neutralLight, // Default background
    surface: PawsyColors.neutral, // Cards, surfaces
    onSurface: PawsyColors.text, // Text/icons on surface
    secondaryContainer: PawsyColors.success,
    onPrimaryContainer: Colors.white, // Text on primary container
  ),
  scaffoldBackgroundColor: Colors.white,
  textTheme: PawsyTextTheme.textTheme,
  cardTheme: CardThemeData(
    margin: EdgeInsets.zero,
    color: PawsyColors.neutralLight,
    shape: RoundedRectangleBorder(borderRadius: .circular(8)),
  ),
  listTileTheme: ListTileThemeData(
    shape: RoundedRectangleBorder(borderRadius: .circular(8)),
  ),
  dividerTheme: const DividerThemeData(
    color: Colors.black26,
    thickness: 1,
    space: 32,
  ),
);

final ThemeData pawsyDarkTheme = ThemeData(
  brightness: Brightness.dark,
  colorScheme: const ColorScheme(
    brightness: Brightness.dark,
    primary: PawsyColorsDark.primary,
    onPrimary: PawsyColorsDark.text, // Text/icons on orange
    secondary: PawsyColorsDark.secondary,
    onSecondary: PawsyColorsDark.text, // Text/icons on lighter brown
    tertiary: PawsyColorsDark.tertiary,
    onTertiary: PawsyColorsDark.text,
    error: PawsyColorsDark.error,
    onError: PawsyColorsDark.neutral, // Dark background
    surface: PawsyColorsDark.surface, // Dark surface / cards
    onSurface: PawsyColorsDark.text, // Light text
    secondaryContainer: PawsyColorsDark.success,
    onPrimaryContainer: PawsyColorsDark.text, // Text on primary container
  ),
  scaffoldBackgroundColor: PawsyColorsDark.neutral,
  textTheme: PawsyTextTheme.textTheme.apply(
    bodyColor: PawsyColorsDark.text,
    displayColor: PawsyColorsDark.text,
  ),
  cardTheme: CardThemeData(
    margin: EdgeInsets.zero,
    color: PawsyColorsDark.surface,
    shape: RoundedRectangleBorder(borderRadius: .circular(8)),
  ),
  listTileTheme: ListTileThemeData(
    shape: RoundedRectangleBorder(borderRadius: .circular(8)),
    textColor: PawsyColorsDark.text,
    iconColor: PawsyColorsDark.text,
  ),
  dividerTheme: const DividerThemeData(
    color: Colors.white24,
    thickness: 1,
    space: 32,
  ),
);
