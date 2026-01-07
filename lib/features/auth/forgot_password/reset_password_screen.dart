import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/data/app_textform_field_model.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/app_textform_field.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/auth/forgot_password/widgets/password_header.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final _formKey = GlobalKey<FormState>();
  bool _passwordObscure = true;
  bool _confirmPasswordObscure = true;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const .all(SpaceSizing.large16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  const SizedBox(height: SpaceSizing.xxLarge32),
                  const PasswordHeader(
                    title: 'createNewPassword',
                    subtitle: 'enterNewPassword',
                  ).stagger(0),
                  LabeledTextFormField(
                    model: AppTextformFieldModel(
                      controller: _passwordController,
                      label: 'passwordLabel',
                      hintText: 'passwordHintText',
                      obscureText: true,
                      autoFocus: true,
                      prefixIcon: Icon(
                        Icons.lock_outlined,
                        color: theme.colorScheme.onSecondary.withValues(
                          alpha: .4,
                        ),
                      ),
                      suffixIcon: IconButton(
                        onPressed: () => setState(
                          () => _passwordObscure = !_passwordObscure,
                        ),
                        icon: Icon(
                          _passwordObscure
                              ? Icons.visibility_off_outlined
                              : Icons.visibility,
                          color: theme.colorScheme.onSecondary.withValues(
                            alpha: .4,
                          ),
                        ),
                      ),
                    ),
                  ).stagger(1),
                  LabeledTextFormField(
                    model: AppTextformFieldModel(
                      controller: _confirmPasswordController,
                      label: 'confirmPasswordLabel',
                      hintText: 'confirmPasswordHintText',
                      obscureText: true,
                      prefixIcon: Icon(
                        Icons.lock_outlined,
                        color: theme.colorScheme.onSecondary.withValues(
                          alpha: .4,
                        ),
                      ),
                      suffixIcon: IconButton(
                        onPressed: () => setState(
                          () => _confirmPasswordObscure =
                              !_confirmPasswordObscure,
                        ),
                        icon: Icon(
                          _confirmPasswordObscure
                              ? Icons.visibility_off_outlined
                              : Icons.visibility,
                          color: theme.colorScheme.onSecondary.withValues(
                            alpha: .4,
                          ),
                        ),
                      ),
                    ),
                  ).stagger(2),
                  SizedBox(
                    width: .infinity,
                    child: AppFilledButton(
                      onPressed: () => context.go(AppRoutes.login.path),
                      btnColor: theme.colorScheme.primary,
                      textColor: theme.colorScheme.onPrimaryContainer,
                      label: 'resetPassword',
                    ),
                  ).stagger(3),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
