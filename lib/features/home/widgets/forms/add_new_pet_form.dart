import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pawsy/common/data/app_textform_field_model.dart';
import 'package:pawsy/common/data/local_data.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/validators/validators.dart';
import 'package:pawsy/common/widgets/app_textform_field.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/home/local_data/pet_characteristics.dart';
import 'package:pawsy/features/home/models/location_data.dart';
import 'package:pawsy/features/home/provider/register_pet_provider.dart';
import 'package:pawsy/features/home/provider/register_pet_stepper_provider.dart';
import 'package:pawsy/features/home/widgets/pet_avatar_image.dart';
import 'package:pawsy/features/home/widgets/pet_dropdown_field.dart';

class AddNewPetForm extends StatelessWidget {
  const AddNewPetForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('registerNewPet'.tr())),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: .translucent,
        child: const _AddPetStepper(),
      ),
    );
  }
}

class _AddPetStepper extends ConsumerStatefulWidget {
  const _AddPetStepper();

  @override
  ConsumerState<_AddPetStepper> createState() => _AddPetStepperState();
}

class _AddPetStepperState extends ConsumerState<_AddPetStepper> {
  final GlobalKey<FormState> step1FormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> step2FormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> step3FormKey = GlobalKey<FormState>();
  final ImagePicker _imagePicker = ImagePicker();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController breedController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    breedController.dispose();
    weightController.dispose();
    super.dispose();
  }

  void _resetFormFields() {
    nameController.clear();
    breedController.clear();
    descriptionController.clear();
    weightController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stepperState = ref.watch(addPetStepperProvider);
    final stepperNotifier = ref.read(addPetStepperProvider.notifier);
    final registerState = ref.watch(registerPetProvider);

    ref.listen<AsyncValue<void>>(registerPetProvider, (previous, next) {
      next.whenOrNull(
        data: (_) {
          context.showSnackBar('successPetRegistration'.tr());
          stepperNotifier.reset();
          _resetFormFields();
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

    return Stepper(
      type: .horizontal,
      currentStep: stepperState.activeStep,
      onStepContinue: () => _handleStepContinue(context, stepperState),
      onStepCancel: stepperNotifier.previousStep,
      onStepTapped: stepperNotifier.goToStep,
      controlsBuilder: (context, details) {
        final isLastStep = details.stepIndex == 2;
        return Padding(
          padding: const .only(top: SpaceSizing.large16),
          child: Row(
            children: [
              if (details.stepIndex > 0)
                TextButton(
                  onPressed: registerState.isLoading
                      ? null
                      : details.onStepCancel,

                  child: Text('back'.tr()),
                ),
              const SizedBox(width: SpaceSizing.medium8),
              AppFilledButton(
                isLoading: registerState.isLoading,
                padding: const .symmetric(
                  vertical: SpaceSizing.medium8,
                  horizontal: SpaceSizing.large16,
                ),
                btnColor: theme.colorScheme.primary,
                textColor: theme.colorScheme.onPrimaryContainer,
                label: isLastStep ? 'submit' : 'continueLabel',
                onPressed: registerState.isLoading
                    ? null
                    : details.onStepContinue,
              ),
            ],
          ),
        );
      },
      steps: [
        _buildBasicStep(stepperState, stepperNotifier),
        _buildDetailsStep(stepperState, stepperNotifier),
        _buildCharacteristicsStep(theme, stepperState, stepperNotifier),
      ],
    );
  }

  void _handleStepContinue(
    BuildContext context,
    AddPetStepperState stepperState,
  ) {
    if (!_validateCurrentStep(context, stepperState)) {
      return;
    }

    if (stepperState.activeStep == 2) {
      _submitPet(context, stepperState);
    } else {
      ref.read(addPetStepperProvider.notifier).nextStep();
    }
  }

  bool _validateCurrentStep(
    BuildContext context,
    AddPetStepperState stepperState,
  ) {
    final formKeys = {0: step1FormKey, 1: step2FormKey, 2: step3FormKey};
    final formKey = formKeys[stepperState.activeStep];

    if (formKey?.currentState?.validate() == false) {
      return false;
    }

    final stepperNotifier = ref.read(addPetStepperProvider.notifier);
    final error = stepperNotifier.validateStep(stepperState.activeStep);

    if (error != null) {
      context.showSnackBar(error, isError: true);
      return false;
    }

    return true;
  }

  void _submitPet(BuildContext context, AddPetStepperState stepperState) {
    final age = int.tryParse(stepperState.selectedPetAge!);
    final weight = double.tryParse(weightController.text.trim());

    if (age == null || weight == null) {
      context.showSnackBar('invalidWeightOrAge'.tr(), isError: true);
      return;
    }

    ref
        .read(registerPetProvider.notifier)
        .submitPet(
          name: nameController.text.trim(),
          breed: breedController.text.trim(),
          description: descriptionController.text.trim(),
          category: stepperState.selectedPetCategory!,
          gender: stepperState.selectedPetGender!,
          age: age,
          weight: weight,
          location: stepperState.selectedLocation!,
          characteristics: stepperState.selectedCharacteristics.toList(),
          image: stepperState.selectedImage!,
        );
  }

  Future<void> _selectImage(AddPetStepperNotifier stepperNotifier) async {
    final image = await _imagePicker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      stepperNotifier.setImage(File(image.path));
    }
  }

  Step _buildBasicStep(
    AddPetStepperState stepperState,
    AddPetStepperNotifier stepperNotifier,
  ) => Step(
    title: Text('basic'.tr()),
    isActive: stepperState.activeStep >= 0,
    content: Form(
      key: step1FormKey,
      child: Column(
        children: [
          PetAvatarPicker(
            image: stepperState.selectedImage,
            onTap: () => _selectImage(stepperNotifier),
          ),
          const SizedBox(height: SpaceSizing.xLarge24),
          LabeledTextFormField(
            model: AppTextformFieldModel(
              controller: nameController,
              label: 'petNameLabel',
              hintText: 'petNameHintText',
              validator: (v) => v.required('validatorPetNameRequired'.tr()),
            ),
          ),
          LabeledTextFormField(
            model: AppTextformFieldModel(
              controller: breedController,
              label: 'petBreedLabel',
              hintText: 'petBreedHintText',
              validator: (v) => v.required('validatorPetBreedRequired'.tr()),
            ),
          ),
          IntrinsicHeight(
            child: Row(
              spacing: SpaceSizing.large16,
              children: [
                Expanded(
                  child: AppDropdownField(
                    label: 'petCategoryLabel',
                    items: petCategoryItems.map((e) => e.name).toList(),
                    selectedValue: stepperState.selectedPetCategory,
                    onChanged: stepperNotifier.setCategory,
                    validator: (v) => v.requiredSelection(
                      'validatorPetCategoryRequired'.tr(),
                    ),
                  ),
                ),
                Expanded(
                  child: AppDropdownField(
                    label: 'petGenderLabel',
                    items: petGenderItems,
                    selectedValue: stepperState.selectedPetGender,
                    onChanged: stepperNotifier.setGender,
                    validator: (v) =>
                        v.requiredSelection('validatorPetGenderRequired'.tr()),
                  ),
                ),
              ],
            ),
          ),
          IntrinsicHeight(
            child: Row(
              spacing: SpaceSizing.large16,
              children: [
                Expanded(
                  child: AppDropdownField(
                    label: 'petAgeLabel',
                    items: petAgeItems,
                    selectedValue: stepperState.selectedPetAge,
                    onChanged: stepperNotifier.setAge,
                    validator: (v) =>
                        v.requiredSelection('validatorPetAgeRequired'.tr()),
                    dropdownTranslation: DropdownTranslation.noTranslate,
                  ),
                ),
                Expanded(
                  child: LabeledTextFormField(
                    model: AppTextformFieldModel(
                      controller: weightController,
                      hintText: 'petWeightHintText',
                      label: 'petWeightLabel',
                      validator: (value) =>
                          value.required('validatorPetWeightRequired'.tr()),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  Step _buildDetailsStep(
    AddPetStepperState stepperState,
    AddPetStepperNotifier stepperNotifier,
  ) => Step(
    title: Text('details'.tr()),
    isActive: stepperState.activeStep >= 1,
    content: Form(
      key: step2FormKey,
      child: Column(
        children: [
          LabeledTextFormField(
            model: AppTextformFieldModel(
              controller: descriptionController,
              label: 'descriptionLabel',
              hintText: 'descriptionHintText',
              validator: (v) => v.required('validatorDescriptionRequired'.tr()),
              maxLines: 10,
            ),
          ),
          AppDropdownField(
            label: 'volunteerLocationLabel',
            items: icelandPostCodes
                .map((e) => '${e.code} - ${e.name}')
                .toList(),
            selectedValue: stepperState.selectedLocation,
            onChanged: stepperNotifier.setLocation,
            validator: (v) =>
                v.requiredSelection('validatorVolunteerLocationRequired'.tr()),
            dropdownTranslation: DropdownTranslation.noTranslate,
          ),
        ],
      ),
    ),
  );

  Step _buildCharacteristicsStep(
    ThemeData theme,
    AddPetStepperState stepperState,
    AddPetStepperNotifier stepperNotifier,
  ) => Step(
    title: Text('characteristics'.tr()),
    isActive: stepperState.activeStep >= 2,
    content: Form(
      key: step3FormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'petCharacteristics'.tr(),
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: .w600),
          ),
          const SizedBox(height: SpaceSizing.medium12),
          Wrap(
            spacing: 8,
            children: PetCharacteristics.characteristics.map((translationKey) {
              final translatedValue = translationKey.tr();
              final isSelected = stepperState.selectedCharacteristics.contains(
                translationKey,
              );
              return FilterChip(
                label: Text(translatedValue),
                selected: isSelected,
                onSelected: (_) =>
                    stepperNotifier.toggleCharacteristic(translationKey),
                selectedColor: const Color(0xFF6BC4B5),
                checkmarkColor: theme.colorScheme.onPrimaryContainer,
                labelStyle: theme.textTheme.bodyMedium?.copyWith(
                  color: isSelected
                      ? theme.colorScheme.onPrimaryContainer
                      : theme.colorScheme.onSurface,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    ),
  );
}
