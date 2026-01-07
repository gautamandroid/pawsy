import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';

class SearchStatus extends StatelessWidget {
  const SearchStatus({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const .all(SpaceSizing.large16),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(title.tr(), style: theme.textTheme.headlineSmall),
            const SizedBox(height: SpaceSizing.medium8),
            Text(
              subtitle.tr(),
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSecondary.withValues(alpha: .6),
              ),
              textAlign: .center,
            ),
          ],
        ),
      ),
    );
  }
}
