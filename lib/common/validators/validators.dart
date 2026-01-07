import 'package:easy_localization/easy_localization.dart';
import 'package:pawsy/common/validators/validation_patterns.dart';

extension StringValidators on String? {
  String? required([String? message]) {
    if (this == null || this!.trim().isEmpty) {
      return message ?? 'validatorFieldRequired'.tr();
    }
    return null;
  }

  String? validateFullName([String? message]) {
    if (this == null || this!.trim().isEmpty) {
      return 'nameRequired'.tr();
    }
    final parts = this!.trim().split(ValidationPatterns.whitespace);
    if (parts.length < 2) return message ?? 'validatorName'.tr();
    if (!ValidationPatterns.fullName.hasMatch(this!)) {
      return message ?? 'validatorName'.tr();
    }
    return null;
  }

  String? validatePhone([String? message]) {
    if (this == null || this!.trim().isEmpty) {
      return 'validatorPhoneRequired'.tr();
    }
    if (!ValidationPatterns.phone.hasMatch(this!.trim())) {
      return message ?? 'validatorFieldPhone'.tr();
    }
    return null;
  }

  String? validatePassword([String? message]) {
    if (this == null || this!.trim().isEmpty) {
      return 'passwordRequired'.tr();
    }
    if (!ValidationPatterns.password.hasMatch(this!.trim())) {
      return message ?? 'validatorFieldPassword'.tr();
    }
    return null;
  }

  String? confirmPassword(String password, [String? message]) {
    if (this == null || this!.trim().isEmpty) {
      return 'confirmPasswordRequired'.tr();
    }
    if (this != password) {
      return message ?? 'validatorFieldConfirmPassword'.tr();
    }
    return null;
  }

  String? validateAmount(String? value, {int? selectedIndex}) {
    if (selectedIndex == null && (value == null || value.isEmpty)) {
      return 'validatorAmount'.tr();
    }
    if (value != null && value.isNotEmpty) {
      final amount = double.tryParse(value);
      if (amount == null || amount <= 0) {
        return 'validatorAmount'.tr();
      }
    }
    return null;
  }

  String? validateEmail({String? message}) {
    if (this == null || this!.trim().isEmpty) {
      return 'pleaseEnterYourEmail'.tr();
    }

    if (!ValidationPatterns.email.hasMatch(this!.trim())) {
      return message ?? 'pleaseEnterAValidEmail'.tr();
    }

    return null;
  }

  String? validatePostalCode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'validatorPostalCodeRequired'.tr();
    }

    if (value.trim().length < 3) {
      return 'validatorInvalidPostalCode'.tr();
    }
    return null;
  }
}

extension DropdownValidator on String? {
  String? requiredSelection([String? message]) {
    if (this == null || this!.trim().isEmpty) {
      return message ?? 'dropdownRequired'.tr();
    }
    return null;
  }
}
