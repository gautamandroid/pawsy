import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/data/app_textform_field_model.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/validators/validators.dart';
import 'package:pawsy/common/widgets/app_textform_field.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/home/models/location_data.dart';
import 'package:pawsy/features/home/models/volunteer_model.dart';
import 'package:pawsy/features/home/provider/register_volunteer_provider.dart';
import 'package:pawsy/features/home/widgets/pet_dropdown_field.dart';
import 'package:phone_form_field/phone_form_field.dart';

class AddVolunteerForm extends ConsumerStatefulWidget {
  const AddVolunteerForm({super.key});

  @override
  ConsumerState<AddVolunteerForm> createState() => _AddVolunteerFormState();
}

class _AddVolunteerFormState extends ConsumerState<AddVolunteerForm> {
  final formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final PhoneController phoneController = PhoneController();

  String? selectedVolunteerTypeValue;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final registerState = ref.watch(registerVolunteerProvider);
    final theme = Theme.of(context);
    ref.listen<AsyncValue<void>>(registerVolunteerProvider, (previous, next) {
      next.whenOrNull(
        data: (_) {
          context.showSnackBar('successVolunteerRegistration'.tr());
          Navigator.of(context).pop();
        },
        error: (error, _) {
          context.showSnackBar(
            '${'error'.tr()}: ${error.toString().tr()}',
            isError: true,
          );
        },
      );
    });

    return Scaffold(
      appBar: AppBar(title: Text('registerVolunteer'.tr())),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: .translucent,
        child: FocusTraversalGroup(
          child: Form(
            key: formKey,
            child: Padding(
              padding: const .all(SpaceSizing.large16),
              child: ListView(
                children: [
                  LabeledTextFormField(
                    model: AppTextformFieldModel(
                      controller: nameController,
                      hintText: 'nameHintText',
                      label: 'nameLabel',
                      validator: (value) =>
                          value?.validateFullName('validatorName'.tr()),
                      autoFocus: true,
                    ),
                  ),
                  AppDropdownField(
                    label: 'volunteerLocationLabel',
                    items: icelandPostCodes
                        .map((e) => '${e.code} ${e.name}')
                        .toList(),
                    selectedValue: selectedVolunteerTypeValue,
                    onChanged: (String? value) =>
                        setState(() => selectedVolunteerTypeValue = value),
                    validator: (value) => value.requiredSelection(
                      'validatorVolunteerLocationRequired'.tr(),
                    ),
                    dropdownTranslation: DropdownTranslation.noTranslate,
                  ),
                  LabeledTextFormField(
                    model: AppTextformFieldModel(
                      controller: emailController,
                      hintText: 'emailHintText',
                      label: 'emailLabel',
                      textInputType: TextInputType.emailAddress,
                      validator: (value) => value?.validateEmail(),
                      autoFocus: true,
                    ),
                  ),
                  FormPhoneField(phoneController: phoneController),
                  const SizedBox(height: SpaceSizing.large16),
                  SizedBox(
                    width: double.infinity,
                    child: AppFilledButton(
                      isLoading: registerState.isLoading,
                      btnColor: theme.colorScheme.primary,
                      textColor: theme.colorScheme.onPrimaryContainer,
                      label: 'registerVolunteerButtonLabel',
                      onPressed: registerState.isLoading ? null : _onSubmit,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onSubmit() {
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();

      final locationString = selectedVolunteerTypeValue;
      if (locationString == null) return;

      final parts = locationString.split(' ');
      if (parts.length < 2) return;

      final locationCode = parts[0];
      final locationName = parts.sublist(1).join(' ');

      final volunteer = VolunteerModel(
        fullName: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.value.international,
        location: LocationModel(code: locationCode, name: locationName),
      );

      ref.read(registerVolunteerProvider.notifier).registerVolunteer(volunteer);
    }
  }
}
