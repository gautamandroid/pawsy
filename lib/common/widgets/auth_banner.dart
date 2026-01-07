import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';

class AuthBanner extends StatelessWidget {
  const AuthBanner({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const .all(SpaceSizing.medium12),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: .1),
        borderRadius: .circular(SpaceSizing.medium8),
        border: .all(color: theme.colorScheme.primary.withValues(alpha: .4)),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: theme.colorScheme.primary),
          const SizedBox(width: SpaceSizing.medium8),
          Expanded(
            child: Text(
              title.tr(),
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: .w500,
                color: theme.colorScheme.primary,
              ),
            ),
          ),
          TextButton(
            onPressed: () => context.push(AppRoutes.login.path),
            child: Text(
              'signIn'.tr(),
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: .w500,
                color: theme.colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
