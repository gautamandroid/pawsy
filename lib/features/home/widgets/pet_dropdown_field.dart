import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:phone_form_field/phone_form_field.dart';

enum DropdownTranslation { translate, noTranslate }

class AppDropdownField extends StatelessWidget {
  const AppDropdownField({
    super.key,
    required this.label,
    required this.items,
    required this.selectedValue,
    required this.onChanged,
    required this.validator,
    this.dropdownTranslation = DropdownTranslation.translate,
  });

  final String label;
  final List<String> items;
  final String? selectedValue;
  final ValueChanged<String?> onChanged;
  final String? Function(String?)? validator;
  final DropdownTranslation dropdownTranslation;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          label.tr(),
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(fontWeight: .w600),
        ),
        const SizedBox(height: SpaceSizing.small6),
        AppDropdownButton(
          label: label,
          items: items,
          selectedValue: selectedValue,
          onChanged: onChanged,
          validator: validator,
          dropdownTranslation: dropdownTranslation,
        ),
      ],
    );
  }
}

class AppDropdownButton extends StatelessWidget {
  const AppDropdownButton({
    super.key,
    required this.label,
    required this.items,
    required this.selectedValue,
    required this.onChanged,
    this.focusNode,
    this.validator,
    this.dropdownTranslation = DropdownTranslation.translate,
  });

  final String label;
  final List<String> items;
  final String? selectedValue;
  final ValueChanged<String?> onChanged;
  final FocusNode? focusNode;
  final String? Function(String?)? validator;
  final DropdownTranslation dropdownTranslation;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FormField<String>(
      initialValue: selectedValue,
      validator: validator,
      builder: (field) {
        return Column(
          crossAxisAlignment: .start,
          children: [
            DropdownButtonHideUnderline(
              child: DropdownButtonFormField2<String>(
                value: field.value,
                dropdownStyleData: DropdownStyleData(
                  maxHeight: 400,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onPrimaryContainer,
                    borderRadius: .circular(SpaceSizing.small6),
                  ),
                ),
                hint: Text(
                  label.tr(),
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: .w400,
                    color: theme.colorScheme.onSurface.withValues(alpha: .5),
                  ),
                ),
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: .w400,
                  color: theme.colorScheme.onSurface,
                ),
                iconStyleData: IconStyleData(
                  icon: Icon(
                    Icons.arrow_drop_down,
                    color: theme.colorScheme.onSurface.withValues(alpha: .6),
                  ),
                ),
                validator: validator,
                decoration: InputDecoration(
                  errorText: null,
                  errorStyle: const TextStyle(height: 0, fontSize: 0),
                  hintText: label.tr(),
                  contentPadding: EdgeInsets.zero,
                  filled: true,
                  fillColor: theme.colorScheme.onPrimaryContainer,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: theme.colorScheme.onSurface.withValues(alpha: .2),
                    ),
                    borderRadius: .circular(SpaceSizing.small6),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: theme.colorScheme.error),
                    borderRadius: .circular(SpaceSizing.small6),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: theme.colorScheme.error,
                      width: 1.4,
                    ),
                    borderRadius: .circular(SpaceSizing.small6),
                  ),
                ),
                focusNode: focusNode,
                items: items
                    .map(
                      (String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          dropdownTranslation == DropdownTranslation.translate
                              ? item.tr()
                              : item,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  field.didChange(value);
                  onChanged(value);
                },
              ),
            ),
            SizedBox(height: field.hasError ? 0 : SpaceSizing.large16),
            if (field.hasError) ...[
              Padding(
                padding: const .only(left: 0),
                child: Text(
                  field.errorText!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: SpaceSizing.medium12,
                    color: theme.colorScheme.error,
                  ),
                ),
              ),
              const SizedBox(height: SpaceSizing.medium12),
            ],
          ],
        );
      },
    );
  }
}

class FormPhoneField extends StatefulWidget {
  const FormPhoneField({super.key, this.phoneController, this.initialValue});

  final PhoneController? phoneController;
  final PhoneNumber? initialValue;

  @override
  State<FormPhoneField> createState() => _FormPhoneFieldState();
}

class _FormPhoneFieldState extends State<FormPhoneField> {
  late final PhoneController _internalController;
  late final bool _usingInternalController;

  @override
  void initState() {
    super.initState();
    _usingInternalController = widget.phoneController == null;
    _internalController = widget.phoneController ?? PhoneController();

    final valueToSet = widget.initialValue ?? PhoneNumber.parse('+354');
    _internalController.value = valueToSet;
  }

  @override
  void dispose() {
    if (_usingInternalController) {
      _internalController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'phoneLabel'.tr(),
          style: theme.textTheme.bodyLarge?.copyWith(fontWeight: .w600),
        ),
        const SizedBox(height: SpaceSizing.small6),
        PhoneFormField(
          controller: _internalController,
          keyboardType: .phone,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          textInputAction: .done,
          validator: PhoneValidator.compose([
            PhoneValidator.required(
              context,
              errorText: 'validatorPhoneRequired'.tr(),
            ),
            PhoneValidator.validMobile(
              context,
              errorText: 'validatorInvalidPhone'.tr(),
            ),
          ]),
          countrySelectorNavigator: const CountrySelectorNavigator.page(),
          enabled: true,
          isCountrySelectionEnabled: true,
          isCountryButtonPersistent: true,
          countryButtonStyle: const CountryButtonStyle(
            showFlag: true,
            flagSize: 16,
          ),
          decoration: InputDecoration(
            hintStyle: theme.textTheme.bodyLarge?.copyWith(
              height: 3,
              fontWeight: .w400,
              color: theme.colorScheme.onSurface.withValues(alpha: .5),
            ),
            filled: true,
            fillColor: theme.colorScheme.onPrimaryContainer,
            alignLabelWithHint: true,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: theme.colorScheme.onSurface.withValues(alpha: .2),
              ),
              borderRadius: .circular(SpaceSizing.small6),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: theme.colorScheme.primary,
                width: 1.4,
              ),
              borderRadius: .circular(SpaceSizing.small6),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: theme.colorScheme.error),
              borderRadius: .circular(SpaceSizing.small6),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: theme.colorScheme.error,
                width: 1.4,
              ),
              borderRadius: .circular(SpaceSizing.small6),
            ),
            contentPadding: .zero,
          ),
        ),
      ],
    );
  }
}
