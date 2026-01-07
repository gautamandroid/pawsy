import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';

class QuantitySelector extends StatelessWidget {
  const QuantitySelector({
    super.key,
    required this.quantity,
    required this.onQuantityChanged,
  });

  final int quantity;
  final ValueChanged<int> onQuantityChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const .only(right: SpaceSizing.large16),
      child: Container(
        padding: const .symmetric(
          horizontal: SpaceSizing.medium12,
          vertical: SpaceSizing.small6,
        ),
        decoration: BoxDecoration(
          borderRadius: .circular(SpaceSizing.small4),
          border: .all(
            color: theme.colorScheme.onSurface.withValues(alpha: .2),
          ),
        ),
        child: Row(
          mainAxisSize: .min,
          spacing: SpaceSizing.large16,
          children: [
            GestureDetector(
              onTap: () => onQuantityChanged(quantity - 1),
              child: const Icon(Icons.remove, size: SpaceSizing.large20),
            ),
            Text(
              '$quantity',
              style: theme.textTheme.bodyLarge?.copyWith(fontWeight: .w600),
            ),
            GestureDetector(
              onTap: () => onQuantityChanged(quantity + 1),
              child: const Icon(Icons.add, size: SpaceSizing.large20),
            ),
          ],
        ),
      ),
    );
  }
}
