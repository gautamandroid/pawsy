import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/widgets/buttons.dart';

class ModalButtonRow extends StatelessWidget {
  const ModalButtonRow({
    super.key,
    required this.label,
    required this.secondaryLabel,
    required this.onPressed,
    this.isLoading = false,
    this.btnColor,
  });

  final String label;
  final String secondaryLabel;
  final Function()? onPressed;
  final bool isLoading;
  final Color? btnColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      spacing: 16,
      children: [
        Expanded(
          child: AppOutlinedButton(
            borderColor: theme.colorScheme.onSurface.withValues(alpha: .4),
            textColor: theme.colorScheme.onSurface,
            onPressed: () => context.pop(),
            label: secondaryLabel.tr(),
          ),
        ),
        Expanded(
          child: AppFilledButton(
            btnColor: btnColor ?? theme.colorScheme.primary,
            textColor: theme.colorScheme.onPrimaryContainer,
            onPressed: onPressed,
            isLoading: isLoading,
            label: label.tr(),
          ),
        ),
      ],
    );
  }
}
