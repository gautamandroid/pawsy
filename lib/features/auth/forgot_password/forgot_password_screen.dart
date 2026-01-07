import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/data/app_textform_field_model.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/validators/validators.dart';
import 'package:pawsy/common/widgets/app_textform_field.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/auth/forgot_password/widgets/password_header.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(title: Text('forgotPassword'.tr())),
        body: SafeArea(
          child: Padding(
            padding: const .all(SpaceSizing.large16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  const PasswordHeader(
                    title: 'resetPassword',
                    subtitle: 'enterEmailToResetPassword',
                  ).stagger(0),
                  LabeledTextFormField(
                    model: AppTextformFieldModel(
                      controller: _emailController,
                      label: 'emailLabel',
                      hintText: 'emailHintText',
                      autoFocus: true,
                      prefixIcon: Icon(
                        Icons.email_outlined,
                        color: theme.colorScheme.onSecondary.withValues(
                          alpha: .4,
                        ),
                      ),
                      validator: (value) => value?.validateEmail(),
                    ),
                  ).stagger(1),
                  SizedBox(
                    width: double.infinity,
                    child: AppFilledButton(
                      onPressed: () =>
                          context.goNamed(AppRoutes.forgotPasswordLink.name),
                      label: 'sendResetLink',
                      btnColor: theme.colorScheme.primary,
                      textColor: theme.colorScheme.onPrimaryContainer,
                    ),
                  ).stagger(2),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
