import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/features/auth/auth_screen.dart';
import 'package:pawsy/features/auth/login/widgets/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScreen(
      headline: 'welcomeBackToPawsy'.tr(),
      subtext: 'letContinueHelpingPetsFindTheirHappyHomes'.tr(),
      form: const LoginForm(),
      switchText: '${'dontHaveAnAccount'.tr()} ',
      switchLinkText: 'signUp'.tr(),
      onSwitch: () => context.go(AppRoutes.register.path),
    );
  }
}
