import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(title.tr(), style: theme.textTheme.headlineMedium),
        InkWell(
          onTap: onTap,
          child: Row(
            children: [
              Text(
                'seeAll'.tr(),
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSecondary.withValues(alpha: .8),
                ),
              ),
              const SizedBox(width: SpaceSizing.small4),
              Icon(
                Icons.arrow_forward,
                size: 16,
                color: theme.colorScheme.onSecondary.withValues(alpha: .8),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class SliverHeader extends StatelessWidget {
  const SliverHeader({super.key, required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const .only(
        top: SpaceSizing.xLarge24,
        bottom: SpaceSizing.small6,
        left: SpaceSizing.large16,
        right: SpaceSizing.large16,
      ),
      sliver: SliverToBoxAdapter(
        child: HomeHeader(title: title, onTap: onTap),
      ),
    );
  }
}

class SliverSectionHeader extends StatelessWidget {
  const SliverSectionHeader({
    super.key,
    required this.title,
    this.padding = const .symmetric(horizontal: SpaceSizing.large16),
  });

  final String title;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SliverPadding(
      padding: padding,
      sliver: SliverToBoxAdapter(
        child: Text(title.tr(), style: textTheme.headlineMedium),
      ),
    );
  }
}
