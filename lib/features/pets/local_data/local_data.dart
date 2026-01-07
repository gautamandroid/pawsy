import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/theme/pawsy_colors.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';
import 'package:pawsy/features/profile/favorite/local_data/extensions.dart';

class PetInfoItem {
  final String value;
  final IconData icon;
  final LinearGradient gradient;

  const PetInfoItem({
    required this.value,
    required this.icon,
    required this.gradient,
  });
}

class PawsyGradients {
  static const List<LinearGradient> petInfo = [
    LinearGradient(
      colors: [PawsyColors.primary, PawsyColors.warning],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),

    LinearGradient(
      colors: [PawsyColors.success, Color(0xFF6BC4B5)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),

    LinearGradient(
      colors: [Color(0xFF616161), PawsyColors.neutralDark],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ];
}

class PetInfoMapper {
  const PetInfoMapper._();

  static List<PetInfoItem> fromPet(PetModel pet) {
    return [
      PetInfoItem(
        value: '${pet.age} ${'years'.tr()}',
        icon: Icons.cake,
        gradient: PawsyGradients.petInfo[0],
      ),
      PetInfoItem(
        value: '${pet.weight.toStringAsFixed(0)} ${'kg'.tr()}',
        icon: Icons.monitor_weight_outlined,
        gradient: PawsyGradients.petInfo[1],
      ),
      PetInfoItem(
        value: pet.gender.displayName.tr(),
        icon: pet.gender == PetGender.male ? Icons.male : Icons.female,
        gradient: PawsyGradients.petInfo[2],
      ),
    ];
  }
}
