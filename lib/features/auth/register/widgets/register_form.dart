import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/data/app_textform_field_model.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/validators/validators.dart';
import 'package:pawsy/common/widgets/app_textform_field.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/auth/register/provider/register_provider.dart';

class RegisterForm extends ConsumerStatefulWidget {
  const RegisterForm({super.key});

  @override
  ConsumerState<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends ConsumerState<RegisterForm> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool obscureText = true;
  bool obscureConfirmPassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final registerState = ref.watch(registerProvider);

    ref.listen<AsyncValue<void>>(registerProvider, (previous, next) {
      if (previous is AsyncLoading && next is AsyncData) {
        context.go(AppRoutes.login.path);
      }

      if (next is AsyncError && previous is! AsyncError) {
        context.showSnackBar(next.error.toString(), isError: true);
      }
    });

    return Form(
      key: formKey,
      child: Column(
        children: [
          const SizedBox(height: SpaceSizing.xxLarge32),
          LabeledTextFormField(
            model: AppTextformFieldModel(
              controller: emailController,
              hintText: 'emailHintText'.tr(),
              label: 'emailLabel'.tr(),
              textInputType: TextInputType.emailAddress,
              prefixIcon: Icon(
                Icons.email_outlined,
                color: theme.colorScheme.onSecondary.withValues(alpha: .4),
              ),
              validator: (value) => value.validateEmail(),
              autoFocus: true,
            ),
          ).stagger(0),
          LabeledTextFormField(
            model: AppTextformFieldModel(
              controller: passwordController,
              hintText: 'passwordHintText'.tr(),
              label: 'passwordLabel'.tr(),
              obscureText: obscureText,
              prefixIcon: Icon(
                Icons.lock_outlined,
                color: theme.colorScheme.onSecondary.withValues(alpha: .4),
              ),
              suffixIcon: IconButton(
                onPressed: () => setState(() => obscureText = !obscureText),
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 150),
                  child: Icon(
                    obscureText
                        ? Icons.visibility_off_outlined
                        : Icons.visibility,
                    key: ValueKey(obscureText),
                    color: theme.colorScheme.onSecondary.withValues(alpha: .4),
                  ),
                ),
              ),
              validator: (value) => value.validatePassword(),
            ),
          ).stagger(2),
          LabeledTextFormField(
            model: AppTextformFieldModel(
              controller: confirmPasswordController,
              hintText: 'passwordHintText',
              label: 'confirmPasswordLabel',
              obscureText: obscureConfirmPassword,
              prefixIcon: Icon(
                Icons.lock_outlined,
                color: theme.colorScheme.onSecondary.withValues(alpha: .4),
              ),
              suffixIcon: IconButton(
                onPressed: () => setState(
                  () => obscureConfirmPassword = !obscureConfirmPassword,
                ),
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 150),
                  child: Icon(
                    obscureConfirmPassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility,
                    key: ValueKey(obscureConfirmPassword),
                    color: theme.colorScheme.onSecondary.withValues(alpha: .4),
                  ),
                ),
              ),
              validator: (value) =>
                  value.confirmPassword(passwordController.text),
            ),
          ).stagger(3),
          SizedBox(
            width: .infinity,
            child: AppFilledButton(
              btnColor: theme.colorScheme.primary,
              textColor: theme.colorScheme.onPrimaryContainer,
              label: 'signUp',
              isLoading: registerState.isLoading,
              onPressed: _onRegister,
            ),
          ).stagger(4),
          const SizedBox(height: SpaceSizing.large16),
        ],
      ),
    );
  }

  void _onRegister() {
    FocusScope.of(context).unfocus();

    if (formKey.currentState?.validate() ?? false) {
      ref
          .read(registerProvider.notifier)
          .register(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          );
    }
  }
}
