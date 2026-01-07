import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/text_constants.dart';
import 'package:pawsy/features/auth/provider/auth_state_provider.dart';

class ScaffoldWithNavbar extends ConsumerWidget {
  const ScaffoldWithNavbar(this.navigationShell, {super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isAuthenticated = ref.watch(isAuthenticatedProvider);

    final destinations = <NavigationDestination>[
      NavigationDestination(
        icon: const Icon(Icons.home_outlined),
        selectedIcon: Icon(Icons.home, color: theme.colorScheme.surface),
        label: 'home'.tr(),
      ),
      NavigationDestination(
        icon: Image.asset(TextConstants.pawOutlined, height: 22),
        selectedIcon: Image.asset(TextConstants.pawFilled, height: 22),
        label: 'pets'.tr(),
      ),
      NavigationDestination(
        icon: const Icon(Icons.shopping_bag_outlined),
        selectedIcon: Icon(
          Icons.shopping_bag,
          color: theme.colorScheme.surface,
        ),
        label: 'store'.tr(),
      ),
    ];

    if (isAuthenticated) {
      destinations.add(
        NavigationDestination(
          icon: const Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person, color: theme.colorScheme.surface),
          label: 'profile'.tr(),
        ),
      );
    }

    final displayedIndex = isAuthenticated
        ? navigationShell.currentIndex
        : navigationShell.currentIndex.clamp(0, 2);

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: displayedIndex,
        onDestinationSelected: (index) => _onTap(index),
        indicatorColor: theme.colorScheme.primary,
        destinations: destinations,
      ),
    );
  }

  void _onTap(int displayedIndex) {
    navigationShell.goBranch(
      displayedIndex,
      initialLocation: displayedIndex == navigationShell.currentIndex,
    );
  }
}
