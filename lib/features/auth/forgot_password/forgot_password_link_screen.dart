import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/auth/forgot_password/widgets/password_header.dart';

class ForgotPasswordLinkScreen extends StatelessWidget {
  const ForgotPasswordLinkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const .all(SpaceSizing.large16),
          child: Column(
            children: [
              Column(
                crossAxisAlignment: .start,
                children: [
                  Icon(
                    Icons.email,
                    size: 64,
                    color: theme.colorScheme.primary,
                  ).stagger(0),
                  const SizedBox(height: SpaceSizing.large16),
                  PasswordHeader(
                    title: 'checkYourEmail'.tr(),
                    subtitle: 'weveSentALinkToResetYourPasswordToYourEmail'
                        .tr(),
                  ).stagger(1),
                  SizedBox(
                    width: double.infinity,
                    child: AppFilledButton(
                      onPressed: () =>
                          context.goNamed(AppRoutes.resetPassword.name),
                      label: 'openEmailApp',
                      btnColor: theme.colorScheme.primary,
                      textColor: theme.colorScheme.onPrimaryContainer,
                    ),
                  ).stagger(2),
                  Center(
                    child: AppTextButton(
                      label: 'skipCheckEmailLater',
                      color: theme.colorScheme.onSecondary.withValues(
                        alpha: .6,
                      ),
                      textStyle: theme.textTheme.bodyLarge,
                      onPressed: () => context.go(AppRoutes.login.path),
                    ),
                  ).stagger(3),
                ],
              ),
              const Spacer(),
              const _DidNotReceiveEmailSection().stagger(4),
            ],
          ),
        ),
      ),
    );
  }
}

class _DidNotReceiveEmailSection extends StatelessWidget {
  const _DidNotReceiveEmailSection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return RichText(
      textAlign: .center,
      text: TextSpan(
        style: theme.textTheme.bodyLarge?.copyWith(
          color: theme.colorScheme.onSecondary.withValues(alpha: .6),
        ),
        children: [
          const TextSpan(text: '${'didNotReceiveEmail'} \n'),
          TextSpan(
            text: 'tryAnotherEmail'.tr(),
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.primary,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () => context.goNamed(AppRoutes.forgotPassword.name),
          ),
        ],
      ),
    );
  }
}
