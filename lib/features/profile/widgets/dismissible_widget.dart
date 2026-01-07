import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';

class DismissibleWidget extends StatelessWidget {
  const DismissibleWidget({
    super.key,
    required this.widget,
    required this.onDismissed,
  });

  final Widget widget;
  final VoidCallback onDismissed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Dismissible(
      key: key!,
      onDismissed: (direction) => onDismissed(),
      direction: .endToStart,
      background: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.error,
          borderRadius: .circular(SpaceSizing.medium8),
        ),
        child: Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const .all(SpaceSizing.large16),
            child: Icon(
              Icons.delete,
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ),
        ),
      ),
      child: widget,
    );
  }
}
