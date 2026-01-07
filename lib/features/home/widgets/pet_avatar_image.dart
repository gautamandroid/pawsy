import 'dart:io';

import 'package:flutter/material.dart';
import 'package:pawsy/common/widgets/buttons.dart';

class PetAvatarPicker extends StatelessWidget {
  const PetAvatarPicker({super.key, required this.image, required this.onTap});

  final File? image;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: .none,
      children: [
        Material(
          elevation: 2,
          shape: const CircleBorder(),
          child: CircleAvatar(
            radius: 56,
            backgroundImage: image != null ? FileImage(image!) : null,
            child: image == null ? const Icon(Icons.pets) : null,
          ),
        ),
        Positioned(
          bottom: 0,
          right: -14,
          child: AppIconButton(
            onPressed: onTap,
            icon: Icons.camera_alt,
            variant: AppIconButtonVariant.outlined,
          ),
        ),
      ],
    );
  }
}
