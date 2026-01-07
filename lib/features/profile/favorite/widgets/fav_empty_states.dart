import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/profile/favorite/local_data/extensions.dart';

class PetErrorState extends StatelessWidget {
  const PetErrorState({super.key, required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      error: error,
      title: 'petErrorTitle',
      subtitle: 'petErrorSubtitle',
      btnText: 'petErrorBtnText',
      icon: Icons.error_outline,
    );
  }
}

class PetEmptyState extends StatelessWidget {
  const PetEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      title: 'petEmptyTitle',
      onTap: () => _onTap(context),
      subtitle: 'petEmptySubtitle',
      btnText: 'petEmptyBtnText',
      icon: Icons.favorite_border,
    );
  }

  void _onTap(BuildContext context) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).popUntil((route) => route.isFirst);
    context.goNamed(AppRoutes.pets.name);
  }
}

class ProductErrorState extends StatelessWidget {
  const ProductErrorState({super.key, required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      error: error,
      title: 'productErrorTitle',
      subtitle: 'productErrorSubtitle',
      btnText: 'productErrorBtnText',
      icon: Icons.error_outline,
    );
  }
}

class ProductEmptyState extends StatelessWidget {
  const ProductEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      title: 'productEmptyTitle',
      onTap: () => _onTap(context),
      subtitle: 'productEmptySubtitle',
      btnText: 'productEmptyBtnText',
      icon: Icons.favorite_border,
    );
  }

  void _onTap(BuildContext context) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).popUntil((route) => route.isFirst);
    context.goNamed(AppRoutes.store.name);
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    required this.subtitle,
    required this.btnText,
    required this.icon,
    this.onTap,
    this.error,
  });

  final String title;
  final String subtitle;
  final String btnText;
  final IconData icon;
  final VoidCallback? onTap;
  final Object? error;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: .only(
        bottom: context.topOffset,
        left: SpaceSizing.large16,
        right: SpaceSizing.large16,
      ),
      child: Column(
        mainAxisSize: .min,
        mainAxisAlignment: .center,
        children: [
          Icon(icon, size: 64, color: theme.colorScheme.outline),
          const SizedBox(height: SpaceSizing.large16),
          Text(title.tr(), style: theme.textTheme.headlineMedium),
          const SizedBox(height: SpaceSizing.medium8),
          Padding(
            padding: const .symmetric(horizontal: 32),
            child: Text(
              subtitle.tr(),
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              textAlign: .center,
            ),
          ),
          const SizedBox(height: SpaceSizing.large16),
          SizedBox(
            width: .infinity,
            child: AppFilledButton(
              onPressed: onTap,
              label: btnText.tr(),
              btnColor: theme.colorScheme.primary,
              textColor: theme.colorScheme.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
