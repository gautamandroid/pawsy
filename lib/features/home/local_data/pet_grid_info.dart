import 'package:flutter/material.dart';

class PetGridInfo {
  final String name;
  final String imgUrl;
  final int age;
  final double weight;
  final IconData genderIcon;
  final VoidCallback onTap;

  const PetGridInfo({
    required this.name,
    required this.imgUrl,
    required this.age,
    required this.weight,
    required this.genderIcon,
    required this.onTap,
  });
}
