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
import 'package:pawsy/features/home/local_data/pet_parser.dart';
import 'package:pawsy/features/home/models/register_lost_pet.dart';
import 'package:pawsy/features/home/provider/register_lost_provider.dart';
import 'package:pawsy/features/home/widgets/pet_avatar_image.dart';
import 'package:pawsy/features/home/widgets/pet_dropdown_field.dart';

class AddLostPetForm extends ConsumerStatefulWidget {
  const AddLostPetForm({super.key});

  @override
  ConsumerState<AddLostPetForm> createState() => _AddLostPetFormState();
}

class _AddLostPetFormState extends ConsumerState<AddLostPetForm> {
  final formKey = GlobalKey<FormState>();

  File? selectedImage;
  final _imagePicker = ImagePicker();

  String? selectedPetCategoryValue;
  String? selectedPetGenderValue;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final registerState = ref.watch(registerLostPetProvider);

    ref.listen<AsyncValue<void>>(registerLostPetProvider, (previous, next) {
      next.whenOrNull(
        data: (_) {
          context.showSnackBar('successLostPetRegistration'.tr());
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
      appBar: AppBar(title: Text('registerLostPet'.tr())),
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
                  PetAvatarPicker(image: selectedImage, onTap: _selectImage),
                  const SizedBox(height: SpaceSizing.xLarge24),
                  LabeledTextFormField(
                    model: AppTextformFieldModel(
                      controller: nameController,
                      hintText: 'petNameHintText',
                      label: 'petNameLabel',
                      validator: (value) =>
                          value.required('validatorPetNameRequired'.tr()),
                      autoFocus: true,
                    ),
                  ),
                  IntrinsicHeight(
                    child: Row(
                      spacing: 16,
                      children: [
                        Expanded(
                          child: AppDropdownField(
                            label: 'petCategoryLabel',
                            items: petCategoryItems
                                .map((e) => e.name)
                                .toList(),
                            selectedValue: selectedPetCategoryValue,
                            onChanged: (String? value) => setState(
                              () => selectedPetCategoryValue = value,
                            ),
                            validator: (value) => value.requiredSelection(
                              'validatorPetCategoryRequired'.tr(),
                            ),
                          ),
                        ),
                        Expanded(
                          child: AppDropdownField(
                            label: 'petGenderLabel',
                            items: petGenderItems,
                            selectedValue: selectedPetGenderValue,
                            onChanged: (String? value) =>
                                setState(() => selectedPetGenderValue = value),
                            validator: (value) => value.requiredSelection(
                              'validatorPetGenderRequired'.tr(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  LabeledTextFormField(
                    model: AppTextformFieldModel(
                      controller: descriptionController,
                      hintText: 'descriptionHintText',
                      label: 'descriptionLabel',
                      validator: (value) =>
                          value.required('validatorDescriptionRequired'.tr()),
                      textInputType: TextInputType.multiline,
                      inputAction: TextInputAction.done,
                      maxLines: 6,
                    ),
                  ),
                  const SizedBox(height: SpaceSizing.small6),
                  SizedBox(
                    width: double.infinity,
                    child: AppFilledButton(
                      isLoading: registerState.isLoading,
                      btnColor: theme.colorScheme.primary,
                      textColor: theme.colorScheme.onPrimaryContainer,
                      label: 'registerLostPetButtonLabel',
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

  Future<void> _selectImage() async {
    final image = await _imagePicker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImage = File(image.path);
      setState(() {});
    }
  }

  void _onSubmit() {
    if (formKey.currentState?.validate() == false) {
      return;
    }

    if (selectedImage == null) {
      context.showSnackBar('pleaseSelectAnImage'.tr(), isError: true);
      return;
    }

    final category = PetParser.parseCategory(selectedPetCategoryValue);
    final gender = PetParser.parseGender(selectedPetGenderValue);

    if (category == null || gender == null) {
      context.showSnackBar('invalidCategoryOrGender'.tr(), isError: true);
      return;
    }

    final lostPet = RegisterLostPetModel(
      name: nameController.text.trim(),
      category: category,
      gender: gender,
      description: descriptionController.text.trim(),
      imgUrl: '',
    );

    ref
        .read(registerLostPetProvider.notifier)
        .registerLostPet(lostPet, selectedImage!);
  }
}
