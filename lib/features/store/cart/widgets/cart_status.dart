import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/buttons.dart';

class CartStatus extends StatelessWidget {
  const CartStatus({
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.onButtonPressed,
    super.key,
  });

  final String title;
  final String subtitle;
  final String buttonLabel;
  final VoidCallback onButtonPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      mainAxisAlignment: .center,
      crossAxisAlignment: .center,
      children: [
        Text(title.tr(), style: theme.textTheme.headlineMedium),
        const SizedBox(height: SpaceSizing.small4),
        Text(
          subtitle.tr(),
          style: theme.textTheme.bodyLarge,
          textAlign: .center,
        ),
        const SizedBox(height: SpaceSizing.large16),
        SizedBox(
          width: .infinity,
          child: AppFilledButton(
            onPressed: onButtonPressed,
            label: buttonLabel,
            btnColor: theme.colorScheme.primary,
            textColor: theme.colorScheme.onPrimaryContainer,
          ),
        ),
      ],
    );
  }
}
