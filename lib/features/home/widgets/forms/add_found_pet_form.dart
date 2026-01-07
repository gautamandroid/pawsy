import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/data/app_textform_field_model.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/validators/validators.dart';
import 'package:pawsy/common/widgets/app_textform_field.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/home/models/found_pet_model.dart';
import 'package:pawsy/features/home/provider/register_found_provider.dart';
import 'package:pawsy/features/home/widgets/pet_dropdown_field.dart';
import 'package:phone_form_field/phone_form_field.dart';

class AddFoundPetForm extends ConsumerStatefulWidget {
  const AddFoundPetForm({super.key});

  @override
  ConsumerState<AddFoundPetForm> createState() => _AddFoundPetFormState();
}

class _AddFoundPetFormState extends ConsumerState<AddFoundPetForm> {
  final formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final PhoneController phoneController = PhoneController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final registerState = ref.watch(registerFoundPetProvider);
    final theme = Theme.of(context);
    ref.listen<AsyncValue<void>>(registerFoundPetProvider, (previous, next) {
      next.whenOrNull(
        data: (_) {
          context.showSnackBar('successFoundPetRegistration'.tr());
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
      appBar: AppBar(title: Text('registerFoundPet'.tr())),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: .translucent,
        child: FocusTraversalGroup(
          child: Form(
            key: formKey,
            child: Padding(
              padding: const .all(SpaceSizing.large16),
              child: Column(
                children: [
                  LabeledTextFormField(
                    model: AppTextformFieldModel(
                      controller: nameController,
                      hintText: 'nameHintText',
                      label: 'nameLabel',
                      validator: (value) => value.validateFullName(),
                      autoFocus: true,
                    ),
                  ),
                  LabeledTextFormField(
                    model: AppTextformFieldModel(
                      controller: emailController,
                      hintText: 'emailHintText',
                      label: 'emailLabel',
                      textInputType: TextInputType.emailAddress,
                      validator: (value) => value.validateEmail(),
                      autoFocus: true,
                    ),
                  ),
                  const FormPhoneField(),
                  const SizedBox(height: SpaceSizing.large16),
                  SizedBox(
                    width: double.infinity,
                    child: AppFilledButton(
                      isLoading: registerState.isLoading,
                      btnColor: theme.colorScheme.primary,
                      textColor: Colors.white,
                      label: 'continueButtonLabel',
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
    if (formKey.currentState?.validate() == false) {
      return;
    }

    final foundPet = FoundPetModel(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.value.international,
    );

    ref.read(registerFoundPetProvider.notifier).registerFoundPet(foundPet);
  }
}
