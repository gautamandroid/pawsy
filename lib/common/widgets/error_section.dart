import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';

class ErrorSection extends StatelessWidget {
  const ErrorSection({
    super.key,
    required this.onTap,
    required this.title,
    required this.buttonText,
  });

  final VoidCallback onTap;
  final String title;
  final String buttonText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverToBoxAdapter(
      child: Padding(
        padding: const .all(SpaceSizing.xxLarge32),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title.tr(),
                style: theme.textTheme.bodyLarge,
                textAlign: .center,
              ),
              const SizedBox(height: SpaceSizing.large16),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: theme.colorScheme.primary),
                ),
                onPressed: onTap,
                child: Text(
                  buttonText.tr(),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: .w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
