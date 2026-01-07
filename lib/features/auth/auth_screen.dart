import 'package:flutter/material.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/text_constants.dart';
import 'package:pawsy/features/auth/shared/auth_switch_mode.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({
    super.key,
    required this.headline,
    required this.subtext,
    required this.form,
    required this.switchText,
    required this.switchLinkText,
    required this.onSwitch,
  });

  final String headline;
  final String subtext;
  final Widget form;
  final String switchText;
  final String switchLinkText;
  final VoidCallback onSwitch;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const .all(SpaceSizing.large16),
            child: ListView(
              children: [
                const SizedBox(height: SpaceSizing.xLarge30),
                RepaintBoundary(
                  child: Image.asset(
                    TextConstants.logo,
                    height: 100,
                    width: 100,
                  ),
                ).stagger(0),
                const SizedBox(height: SpaceSizing.xxLarge60),
                Text(
                  headline,
                  style: theme.textTheme.headlineLarge?.copyWith(
                    color: theme.primaryColor,
                  ),
                ).stagger(1),
                const SizedBox(height: SpaceSizing.tiny2),
                Text(
                  subtext,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSecondary.withValues(alpha: .6),
                    fontWeight: .w400,
                  ),
                ).stagger(2),
                form,
                AuthSwitchMode(
                  text: switchText,
                  linkText: switchLinkText,
                  onTap: onSwitch,
                ).stagger(3),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
