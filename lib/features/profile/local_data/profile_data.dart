import 'package:flutter/material.dart';

//LanguageData
class LanguageData {
  final String code;
  final String title;
  final String subtitle;
  final String flagAsset;

  LanguageData({
    required this.code,
    required this.title,
    required this.subtitle,
    required this.flagAsset,
  });
}

//ProfileMenuData
enum ProfileMenuItemType { navigation, switcher }

class ProfileSection {
  final String title;
  final List<ProfileMenuItem> items;

  const ProfileSection({required this.title, required this.items});
}

class ProfileMenuItem {
  final String title;
  final IconData icon;
  final ProfileMenuItemType type;
  final VoidCallback? onTap;
  final bool? switchValue;
  final ValueChanged<bool>? onSwitchChanged;
  final Color? titleColor;
  final Color? iconColor;

  const ProfileMenuItem({
    required this.title,
    required this.icon,
    required this.type,
    this.onTap,
    this.switchValue,
    this.onSwitchChanged,
    this.titleColor,
    this.iconColor,
  });
}

//FavoriteData
enum FavoriteTypes { products, pets }

class FavoriteItemData {
  final IconData icon;
  final String title;
  final String subTitle;
  final String primaryBtnText;
  final String secondaryBtnText;
  final FavoriteTypes? favoriteType;

  const FavoriteItemData({
    required this.icon,
    required this.title,
    required this.subTitle,
    required this.primaryBtnText,
    required this.secondaryBtnText,
    this.favoriteType,
  });
}

List<LanguageData> get languages => [
  LanguageData(
    code: 'en',
    title: 'English',
    subtitle: 'English',
    flagAsset: 'assets/flags/gb.svg',
  ),
  LanguageData(
    code: 'is',
    title: 'Íslenska',
    subtitle: 'Icelandic',
    flagAsset: 'assets/flags/is.svg',
  ),
];
