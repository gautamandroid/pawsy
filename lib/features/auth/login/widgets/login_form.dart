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
import 'package:pawsy/features/auth/login/provider/login_provider.dart';

class LoginForm extends ConsumerStatefulWidget {
  const LoginForm({super.key});

  @override
  ConsumerState<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends ConsumerState<LoginForm> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscureText = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loginState = ref.watch(loginProvider);

    ref.listen<AsyncValue<void>>(loginProvider, (previous, next) {
      if (previous is AsyncLoading && next is AsyncData) {
        context.go(AppRoutes.home.path);
      }

      if (next is AsyncError && previous is! AsyncError) {
        context.showSnackBar(next.error.toString().tr(), isError: true);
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
              hintText: 'emailHintText',
              label: 'emailLabel',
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
              hintText: 'passwordHintText',
              label: 'passwordLabel',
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
          Align(
            alignment: .centerRight,
            child: AppTextButton(
              label: 'forgotPassword',
              shrinkWrap: true,
              padding: .zero,
              color: theme.colorScheme.onSecondary.withValues(alpha: .6),
              textStyle: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: .w400,
              ),
              onPressed: () => context.goNamed(AppRoutes.forgotPassword.name),
            ),
          ).stagger(3),
          const SizedBox(height: SpaceSizing.large16),
          SizedBox(
            width: .infinity,
            child: AppFilledButton(
              btnColor: theme.colorScheme.primary,
              textColor: theme.colorScheme.onPrimaryContainer,
              label: 'logIn',
              isLoading: loginState.isLoading,
              onPressed: _onLogin,
            ),
          ).stagger(4),
          const SizedBox(height: SpaceSizing.large16),
        ],
      ),
    );
  }

  void _onLogin() {
    FocusScope.of(context).unfocus();

    if (formKey.currentState?.validate() ?? false) {
      ref
          .read(loginProvider.notifier)
          .login(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          );
    }
  }
}
