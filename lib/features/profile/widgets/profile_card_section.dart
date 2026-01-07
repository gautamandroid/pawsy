import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/features/profile/local_data/profile_data.dart';

enum TilePosition { first, middle, last }

class ProfileCardSection extends StatelessWidget {
  const ProfileCardSection({super.key, required this.section});

  final ProfileSection section;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: SpaceSizing.large16),
        Text(section.title, style: theme.textTheme.headlineMedium),
        const SizedBox(height: SpaceSizing.medium12),
        Card(
          child: Column(
            children: List.generate(section.items.length, (index) {
              final item = section.items[index];
              final position = _getTilePosition(index, section.items.length);

              return _ProfileListTile(menuItem: item, position: position);
            }),
          ),
        ),
      ],
    );
  }

  TilePosition _getTilePosition(int index, int totalItems) {
    if (totalItems == 1) return TilePosition.first;
    if (index == 0) return TilePosition.first;
    if (index == totalItems - 1) return TilePosition.last;
    return TilePosition.middle;
  }
}

class _ProfileListTile extends StatelessWidget {
  const _ProfileListTile({
    required this.menuItem,
    this.position = TilePosition.middle,
  });

  final ProfileMenuItem menuItem;
  final TilePosition position;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool isFirst = position == TilePosition.first;
    final bool isLast = position == TilePosition.last;

    return ListTile(
      onTap: menuItem.type == ProfileMenuItemType.navigation
          ? menuItem.onTap
          : null,
      leading: Icon(
        menuItem.icon,
        color: menuItem.iconColor ?? theme.colorScheme.onSurface,
      ),
      title: Text(
        menuItem.title,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: menuItem.titleColor ?? theme.colorScheme.onSurface,
        ),
      ),
      trailing: _buildTrailing(theme),
      shape: RoundedRectangleBorder(
        borderRadius: .vertical(
          top: isFirst ? const .circular(SpaceSizing.medium8) : Radius.zero,
          bottom: isLast ? const .circular(SpaceSizing.medium8) : Radius.zero,
        ),
      ),
    );
  }

  Widget? _buildTrailing(ThemeData theme) {
    return switch (menuItem.type) {
      ProfileMenuItemType.navigation => Icon(
        Icons.arrow_forward_ios,
        size: SpaceSizing.large16,
        color:
            menuItem.titleColor ??
            theme.colorScheme.onSurface.withValues(alpha: .4),
      ),
      ProfileMenuItemType.switcher => Switch.adaptive(
        value: menuItem.switchValue ?? false,
        onChanged: menuItem.onSwitchChanged,
      ),
    };
  }
}
