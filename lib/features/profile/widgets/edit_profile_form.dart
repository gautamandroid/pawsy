import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/data/app_textform_field_model.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/validators/validators.dart';
import 'package:pawsy/common/widgets/app_textform_field.dart';
import 'package:pawsy/common/widgets/modal_button_row.dart';
import 'package:pawsy/features/auth/provider/auth_state_provider.dart';
import 'package:pawsy/features/home/widgets/pet_dropdown_field.dart';
import 'package:pawsy/features/profile/provider/profile_provider.dart';
import 'package:phone_form_field/phone_form_field.dart';

class EditProfileForm extends ConsumerStatefulWidget {
  const EditProfileForm({super.key});

  @override
  ConsumerState<EditProfileForm> createState() => _EditProfileFormState();
}

class _EditProfileFormState extends ConsumerState<EditProfileForm> {
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final PhoneController phoneController;

  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = PhoneController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeControllers();
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(profileProvider);

    ref.listen<AsyncValue<bool?>>(profileProvider, (previous, next) {
      if (!mounted) return;

      if (previous is AsyncLoading && next is AsyncData) {
        context.pop();
        final emailChanged = next.value ?? false;
        context.showSnackBar(
          emailChanged
              ? 'emailUpdatedSuccessfully'.tr()
              : 'profileUpdatedSuccessfully'.tr(),
        );
      } else if (next is AsyncError && previous is! AsyncError) {
        context.showSnackBar(next.error.toString(), isError: true);
      }
    });

    return SliverPadding(
      padding: const .all(SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: Form(
          key: formKey,
          child: Column(
            children: [
              LabeledTextFormField(
                model: AppTextformFieldModel(
                  controller: nameController,
                  hintText: 'nameHintText',
                  label: 'nameLabel',
                  validator: (value) => value?.validateFullName(),
                  autoFocus: true,
                ),
              ),
              LabeledTextFormField(
                model: AppTextformFieldModel(
                  controller: emailController,
                  hintText: 'emailHintText',
                  label: 'emailLabel',
                  validator: (value) => value?.validateEmail(),
                ),
              ),
              FormPhoneField(
                phoneController: phoneController,
                initialValue: phoneController.value,
              ),
              const SizedBox(height: SpaceSizing.large16),
              ModalButtonRow(
                label: 'saveProfile',
                secondaryLabel: 'cancel',
                onPressed: _onSaveProfile,
                isLoading: profileState.isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _initializeControllers() {
    final userAsync = ref.read(currentUserProvider);

    userAsync.whenData((user) {
      if (user != null && mounted) {
        nameController.text = user.userMetadata?['full_name'] as String? ?? '';
        emailController.text = user.email ?? '';

        final phoneString = user.userMetadata?['phone'] as String?;
        final parsedPhone = phoneString?.tryParsePhoneNumber();
        if (parsedPhone != null) {
          phoneController.value = parsedPhone;
        }
      }
    });
  }

  void _onSaveProfile() {
    FocusScope.of(context).unfocus();

    if (!(formKey.currentState?.validate() ?? false)) return;

    final phoneValue = phoneController.value;
    final phoneString = phoneValue.international;

    ref
        .read(profileProvider.notifier)
        .updateProfile(
          email: emailController.text.trim(),
          name: nameController.text.trim().isNotEmpty
              ? nameController.text.trim()
              : null,
          phone: phoneString.isNotEmpty ? phoneString : null,
        );
  }
}
