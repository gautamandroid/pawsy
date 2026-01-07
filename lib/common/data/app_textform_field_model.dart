import 'package:flutter/material.dart';

class AppTextformFieldModel {
  final TextEditingController controller;
  final String hintText;
  final String? label;
  final FormFieldValidator<String>? validator;
  final TextInputType textInputType;
  final TextInputAction inputAction;
  final bool autoFocus;
  final int maxLines;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final ValueChanged<String>? onChanged;
  final bool obscureText;
  final bool readOnly;
  final VoidCallback? onTap;

  AppTextformFieldModel({
    required this.controller,
    required this.hintText,
    this.label,
    this.validator,
    this.textInputType = TextInputType.text,
    this.inputAction = TextInputAction.next,
    this.autoFocus = false,
    this.maxLines = 1,
    this.suffixIcon,
    this.prefixIcon,
    this.onChanged,
    this.obscureText = false,
    this.readOnly = false,
    this.onTap,
  });
}
