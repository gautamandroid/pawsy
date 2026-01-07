import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/text_constants.dart';
import 'package:pawsy/features/home/donation_screen.dart';

class HomePromotionsSection extends StatelessWidget {
  const HomePromotionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate([
        const SizedBox(height: SpaceSizing.large22),
        Padding(
          padding: const .symmetric(horizontal: SpaceSizing.large16),
          child: const _PromotionalBanner().appAnimate(),
        ),
        const SizedBox(height: SpaceSizing.xLarge24),
      ]),
    );
  }
}

class _PromotionalBanner extends StatelessWidget {
  const _PromotionalBanner();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => _onDonateTap(context),
      child: Container(
        height: 180,
        decoration: BoxDecoration(
          color: theme.colorScheme.secondary,
          borderRadius: .circular(SpaceSizing.medium8),
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [theme.colorScheme.secondary, const Color(0xFF4A3F3F)],
          ),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const .all(SpaceSizing.large16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      mainAxisAlignment: .center,
                      children: [
                        RichText(
                          textAlign: .start,
                          text: TextSpan(
                            text: '${'donate'.tr()} \n',
                            style: theme.textTheme.headlineLarge?.copyWith(
                              color: theme.colorScheme.primary,
                              fontSize: SpaceSizing.xLarge28,
                            ),
                            children: [
                              TextSpan(
                                text: 'donateWithHeart'.tr(),
                                style: theme.textTheme.headlineLarge?.copyWith(
                                  color: theme.colorScheme.onPrimaryContainer,
                                  fontWeight: .w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: SpaceSizing.large16),
                        Container(
                          height: 36,
                          width: 160,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            borderRadius: .circular(66),
                          ),
                          child: Row(
                            mainAxisAlignment: .center,
                            spacing: SpaceSizing.medium8,
                            children: [
                              Text(
                                'makeTailsWag'.tr(),
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onPrimaryContainer,
                                  fontWeight: .w600,
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward,
                                color: theme.colorScheme.onPrimaryContainer,
                                size: SpaceSizing.large20,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: -20,
              bottom: 0,
              child: Image.asset(
                TextConstants.mandog,
                height: 240,
                fit: .cover,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onDonateTap(BuildContext context) {
    context.showWoltModalSheet(
      context: context,
      pages: [const DonationScreen()],
    );
  }
}
