import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class AuthSwitchMode extends StatelessWidget {
  const AuthSwitchMode({
    super.key,
    required this.text,
    required this.linkText,
    required this.onTap,
  });

  final String text;
  final String linkText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return RichText(
      textAlign: .center,
      text: TextSpan(
        style: theme.textTheme.bodyLarge?.copyWith(
          color: theme.colorScheme.onSurface.withValues(alpha: .6),
          fontWeight: .w400,
        ),
        children: [
          TextSpan(text: text.tr()),
          TextSpan(
            text: linkText.tr(),
            recognizer: TapGestureRecognizer()..onTap = onTap,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: .w600,
            ),
          ),
        ],
      ),
    );
  }
}
