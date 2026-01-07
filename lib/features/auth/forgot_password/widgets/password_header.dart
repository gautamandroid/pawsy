import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';

class PasswordHeader extends StatelessWidget {
  const PasswordHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(title.tr(), style: theme.textTheme.headlineLarge),
        const SizedBox(height: SpaceSizing.medium8),
        Text(subtitle.tr(), style: theme.textTheme.bodyLarge),
        const SizedBox(height: SpaceSizing.xLarge24),
      ],
    );
  }
}
