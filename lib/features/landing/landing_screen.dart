import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/text_constants.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/landing/local_data/local_data.dart';

class LandingScreen extends ConsumerWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const .all(SpaceSizing.large16),
                  child: Column(
                    children: [
                      Image.asset(
                        TextConstants.logo,
                        height: 80.scaled(context),
                        width: 80.scaled(context),
                      ).stagger(0),
                      SizedBox(height: SpaceSizing.xxLarge36.scaled(context)),
                      const _LandingImage().stagger(1),
                      SizedBox(height: SpaceSizing.xxLarge36.scaled(context)),
                      const _LandingText().stagger(2),
                      SizedBox(height: SpaceSizing.xxLarge36.scaled(context)),
                      const _LandingButtons().stagger(3),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _LandingText extends StatelessWidget {
  const _LandingText();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          'bePartOfSomethingPawSome'.tr(),
          style: theme.textTheme.headlineLarge?.copyWith(
            color: theme.colorScheme.primary,
            fontSize: context.responsive(small: 20.0, medium: 24.0),
          ),
          textAlign: .center,
        ),
        const SizedBox(height: SpaceSizing.medium8),
        Text(
          'togetherWeHelpPetsHumansAndHeartsFindEachOther'.tr(),
          style: theme.textTheme.headlineSmall?.copyWith(
            fontSize: context.responsive(small: 14.0, medium: 16.0),
            fontWeight: .w400,
          ),
          textAlign: .center,
        ),
      ],
    );
  }
}

class _LandingButtons extends StatelessWidget {
  const _LandingButtons();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        SizedBox(
          width: .infinity,
          child: AppFilledButton(
            onPressed: () => context.go(AppRoutes.register.path),
            label: 'signUp',
            btnColor: theme.colorScheme.primary,
            textColor: theme.colorScheme.onPrimaryContainer,
          ),
        ),
        const SizedBox(height: SpaceSizing.large16),
        SizedBox(
          width: .infinity,
          child: AppOutlinedButton(
            onPressed: () => context.go(AppRoutes.login.path),
            label: 'logIn',
            borderColor: theme.colorScheme.primary,
            textColor: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(height: SpaceSizing.medium8),
        SizedBox(
          width: .infinity,
          child: AppTextButton(
            onPressed: () => context.go(AppRoutes.home.path),
            label: 'skip',
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    );
  }
}

class _LandingImage extends StatelessWidget {
  const _LandingImage();

  static const avatarPositions = [
    AvatarPosition(top: -15, right: -15, image: TextConstants.catImage),
    AvatarPosition(left: -25, top: 90, image: TextConstants.dogImage1),
    AvatarPosition(bottom: -10, right: -10, image: TextConstants.dogImage2),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scaleFactor = context.scaleFactor;
    final containerWidth = 260 * scaleFactor;
    final containerHeight = 300 * scaleFactor;

    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        Container(
          width: containerWidth,
          height: containerHeight,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.25),
            borderRadius: .circular(SpaceSizing.xLarge30 * scaleFactor),
          ),
          child: Stack(
            children: [
              ..._buildStars(context),
              Positioned(
                bottom: 0,
                right: 0,
                left: 0,
                child: Image.asset(
                  TextConstants.dogImage1,
                  height: 260 * scaleFactor,
                  fit: .contain,
                ),
              ),
            ],
          ),
        ),
        ...avatarPositions.map(
          (position) => Positioned(
            left: position.left != null ? position.left! * scaleFactor : null,
            right: position.right != null
                ? position.right! * scaleFactor
                : null,
            top: position.top != null ? position.top! * scaleFactor : null,
            bottom: position.bottom != null
                ? position.bottom! * scaleFactor
                : null,
            child: _circleAvatar(position.image, context),
          ),
        ),
      ],
    );
  }

  Widget _circleAvatar(String url, BuildContext context) {
    final theme = Theme.of(context);
    final scaleFactor = context.scaleFactor;
    return CircleAvatar(
      radius: SpaceSizing.xLarge30 * scaleFactor,
      backgroundColor: theme.colorScheme.onPrimaryContainer,
      child: CircleAvatar(
        radius: SpaceSizing.xLarge24 * scaleFactor,
        backgroundImage: AssetImage(url),
      ),
    );
  }

  List<Widget> _buildStars(BuildContext context) {
    final theme = Theme.of(context);
    final scaleFactor = context.scaleFactor;
    final positions = [
      Offset(122 * scaleFactor, 20 * scaleFactor),
      Offset(48 * scaleFactor, 40 * scaleFactor),
      Offset(32 * scaleFactor, 140 * scaleFactor),
      Offset(210 * scaleFactor, 160 * scaleFactor),
      Offset(230 * scaleFactor, 80 * scaleFactor),
    ];

    return positions
        .map(
          (offset) => Positioned(
            left: offset.dx,
            top: offset.dy,
            child: Icon(
              Icons.star,
              color: theme.colorScheme.onPrimaryContainer,
              size: SpaceSizing.xLarge24 * scaleFactor,
            ),
          ),
        )
        .toList();
  }
}
