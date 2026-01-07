import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';

class FavoriteSection extends StatelessWidget {
  const FavoriteSection({
    super.key,
    required this.isLoading,
    required this.onTap,
    required this.isFavorited,
  });

  final bool isLoading;
  final VoidCallback onTap;
  final bool isFavorited;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      borderRadius: .circular(SpaceSizing.medium12),
      onTap: isLoading ? null : () => onTap(),
      child: isLoading
          ? SizedBox(
              width: SpaceSizing.xLarge26,
              height: SpaceSizing.xLarge26,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: theme.colorScheme.onSurface.withValues(alpha: .4),
              ),
            )
          : Icon(
              isFavorited ? Icons.favorite : Icons.favorite_border,
              color: isFavorited
                  ? theme.colorScheme.error
                  : theme.colorScheme.onSurface.withValues(alpha: .4),
              size: 26,
            ),
    );
  }
}
