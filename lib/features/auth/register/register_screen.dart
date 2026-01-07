import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/features/auth/auth_screen.dart';
import 'package:pawsy/features/auth/register/widgets/register_form.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScreen(
      headline: 'letGetYouPawsy'.tr(),
      subtext: 'signUpAndStartMakingADifference'.tr(),
      form: const RegisterForm(),
      switchText: '${'alreadyHaveAnAccount'.tr()} ',
      switchLinkText: 'signIn'.tr(),
      onSwitch: () => context.go(AppRoutes.login.path),
    );
  }
}
