import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/data/app_textform_field_model.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/text_constants.dart';
import 'package:pawsy/common/validators/validators.dart';
import 'package:pawsy/common/widgets/app_textform_field.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/auth/provider/auth_state_provider.dart';
import 'package:pawsy/features/home/widgets/pet_dropdown_field.dart';
import 'package:pawsy/features/pets/provider/contact_provider.dart';
import 'package:phone_form_field/phone_form_field.dart';

class ContactForm extends ConsumerStatefulWidget {
  const ContactForm({super.key, required this.petId});

  final String petId;

  @override
  ConsumerState<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends ConsumerState<ContactForm> {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final PhoneController phoneController;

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
    final theme = Theme.of(context);
    final contactState = ref.watch(contactProvider);

    ref.listen<AsyncValue<void>>(contactProvider, (previous, next) {
      if (!mounted) return;

      next.whenOrNull(
        data: (_) {
          context.pop();
          _showSuccessModal();
        },
        error: (error, _) {
          context.showSnackBar('failedToSendMessage'.tr(), isError: true);
        },
      );
    });

    return SliverPadding(
      padding: const .all(16),
      sliver: SliverToBoxAdapter(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          behavior: .translucent,
          child: FocusTraversalGroup(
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
                      textInputType: .emailAddress,
                      validator: (value) => value?.validateEmail(),
                    ),
                  ),
                  FormPhoneField(phoneController: phoneController),
                  const SizedBox(height: SpaceSizing.large16),
                  SizedBox(
                    width: .infinity,
                    child: AppFilledButton(
                      isLoading: contactState.isLoading,
                      btnColor: theme.colorScheme.primary,
                      textColor: theme.colorScheme.onPrimaryContainer,
                      label: 'sendMessage',
                      onPressed: contactState.isLoading ? null : _onSubmit,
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

  void _initializeControllers() {
    final userAsync = ref.read(currentUserProvider);

    userAsync.whenData((user) {
      if (user != null && mounted) {
        final displayName = user.userMetadata?['full_name'] as String?;
        if (displayName?.isNotEmpty ?? false) {
          nameController.text = displayName!;
        }

        final email = user.email;
        if (email?.isNotEmpty ?? false) {
          emailController.text = email!;
        }

        final parsedPhone = (user.userMetadata?['phone'] as String?)
            ?.tryParsePhoneNumber();
        if (parsedPhone != null) {
          phoneController.value = parsedPhone;
        }
      }
    });
  }

  void _showSuccessModal() {
    context.showWoltModalSheet(
      context: context,
      pages: [const _ContactSuccessModal()],
    );
  }

  Future<void> _onSubmit() async {
    FocusScope.of(context).unfocus();

    if (!(formKey.currentState?.validate() ?? false)) return;

    await ref
        .read(contactProvider.notifier)
        .submitContactMessage(
          petId: widget.petId,
          fullName: nameController.text.trim(),
          email: emailController.text.trim(),
          phone: phoneController.value.international,
        );
  }
}

class _ContactSuccessModal extends StatelessWidget {
  const _ContactSuccessModal();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverPadding(
      padding: const .all(SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: Column(
          spacing: 2,
          children: [
            Image.asset(TextConstants.successGif, height: 160),
            Text(
              'messageSent'.tr(),
              style: theme.textTheme.headlineSmall,
              textAlign: .center,
            ),
            Text(
              'messageSentSubtitle'.tr(),
              style: theme.textTheme.bodyLarge,
              textAlign: .center,
            ),
            const SizedBox(height: SpaceSizing.large16),
            SizedBox(
              width: .infinity,
              child: AppFilledButton(
                btnColor: theme.colorScheme.primary,
                textColor: theme.colorScheme.onPrimaryContainer,
                onPressed: () => _onTakeMeBackHome(context),
                label: 'takeMeBackHome',
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onTakeMeBackHome(BuildContext context) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).popUntil((route) => route.isFirst);
  }
}
