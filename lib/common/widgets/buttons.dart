import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/loading_heart.dart';

class AppFilledButton extends StatelessWidget {
  const AppFilledButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.padding,
    required this.btnColor,
    required this.textColor,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final EdgeInsetsGeometry? padding;
  final Color btnColor;
  final Color textColor;
  final String label;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FilledButton(
      onPressed: isLoading ? null : onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: btnColor,
        foregroundColor: theme.colorScheme.onPrimaryContainer,
        padding: padding ?? const .symmetric(vertical: SpaceSizing.large16),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(SpaceSizing.small6),
        ),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 150),
        child: isLoading
            ? const SizedBox(
                height: SpaceSizing.large20,
                width: SpaceSizing.large20,
                child: LoadingHeart(size: SpaceSizing.xLarge24),
              )
            : Text(
                label.tr(),
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: .w600,
                  color: textColor,
                ),
              ),
      ),
    );
  }
}

class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    super.key,
    required this.onPressed,
    required this.label,
    required this.borderColor,
    required this.textColor,
    this.isLoading = false,
    this.size = 50,
  });

  final VoidCallback? onPressed;
  final Color borderColor;
  final Color textColor;
  final String label;
  final bool isLoading;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: theme.colorScheme.onPrimaryContainer,
        side: BorderSide(color: borderColor, width: 1.2),
        padding: const .symmetric(vertical: SpaceSizing.large16),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(SpaceSizing.small6),
        ),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 150),
        child: isLoading
            ? SizedBox(
                height: SpaceSizing.large20,
                width: SpaceSizing.large20,
                child: LoadingHeart(size: size),
              )
            : Text(
                label.tr(),
                style: theme.textTheme.bodyLarge?.copyWith(color: textColor),
              ),
      ),
    );
  }
}

class AppTextButton extends StatelessWidget {
  const AppTextButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color,
    this.padding,
    this.textStyle,
    this.shrinkWrap = false,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color? color;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;
  final bool shrinkWrap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextButton(
      onPressed: isLoading ? null : onPressed,
      style: TextButton.styleFrom(
        padding: padding ?? const .symmetric(vertical: SpaceSizing.large16),
        minimumSize: shrinkWrap ? .zero : null,
        tapTargetSize: shrinkWrap
            ? MaterialTapTargetSize.shrinkWrap
            : MaterialTapTargetSize.padded,
        side: const BorderSide(color: Colors.transparent, width: 1.2),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(SpaceSizing.small6),
        ),
        foregroundColor: color ?? theme.colorScheme.primary,
        textStyle:
            textStyle ??
            theme.textTheme.bodyLarge?.copyWith(
              color: color ?? theme.colorScheme.primary,
            ),
      ),
      child: Text(
        label.tr(),
        style: theme.textTheme.bodyLarge?.copyWith(
          color: color ?? theme.colorScheme.primary,
        ),
      ),
    );
  }
}

enum AppIconButtonVariant { filled, outlined }

class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.variant = AppIconButtonVariant.filled,
    this.backgroundColor,
    this.foregroundColor,
    this.iconColor,
    this.size = 22,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final AppIconButtonVariant variant;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? iconColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final background = backgroundColor ?? scheme.primary;
    final foreground = foregroundColor ?? scheme.onPrimary;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(color: background, shape: .circle),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, size: size, color: iconColor),
        style: IconButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: foreground,
          minimumSize: const Size(40, 40),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: variant == AppIconButtonVariant.outlined
              ? CircleBorder(
                  side: BorderSide(color: foreground, width: SpaceSizing.tiny2),
                )
              : const CircleBorder(),
        ),
      ),
    );
  }
}
