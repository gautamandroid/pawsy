import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/widgets/modal_related.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';
import 'package:pawsy/features/pets/pet_description_screen.dart';
import 'package:pawsy/features/store/model/product_model.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';

extension NavigationShellExtension on BuildContext {
  void goToTab(AppRoutes route, {bool toRoot = true}) {
    final branchIndex = route.branchIndex;
    if (branchIndex == null) return;
    final navigationShell = StatefulNavigationShell.of(this);
    navigationShell.goBranch(branchIndex, initialLocation: toRoot);
  }
}

extension ProductModalExtension on BuildContext {
  void showProductDescriptionFromModel(ProductModel product) {
    WoltModalSheet.show(
      context: this,
      useRootNavigator: true,
      useSafeArea: true,
      pageListBuilder: (bottomSheetContext) => [
        SliverWoltModalSheetPage(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          isTopBarLayerAlwaysVisible: true,
          trailingNavBarWidget: ModalPageAction(
            bottomSheetContext: bottomSheetContext,
          ),
          heroImage: ModalPageImg(imgUrl: product.imgUrl),
          topBarTitle: Text(
            product.name,
            style: Theme.of(this).textTheme.headlineSmall,
          ),
          pageTitle: ModalPageTitle(name: product.name, price: product.price),
          mainContentSliversBuilder: (context) => [
            ModalPageInfo(description: product.description),
            ModalPageButton(
              productId: product.id,
              price: product.price,
              name: product.name,
            ),
          ],
        ),
      ],
    );
  }
}

extension WoltModalSheetExtension on BuildContext {
  void showWoltModalSheet({
    required BuildContext context,
    required List<Widget> pages,
    bool useRootNavigator = false,
    bool useSafeArea = true,
  }) {
    final theme = Theme.of(this);
    WoltModalSheet.show(
      context: context,
      useRootNavigator: true,
      useSafeArea: true,
      pageListBuilder: (bottomSheetContext) => [
        SliverWoltModalSheetPage(
          backgroundColor: theme.colorScheme.onPrimaryContainer,
          surfaceTintColor: theme.colorScheme.onPrimaryContainer,
          trailingNavBarWidget: ModalPageAction(
            bottomSheetContext: bottomSheetContext,
          ),
          navBarHeight: 38,
          mainContentSliversBuilder: (context) => pages,
        ),
      ],
    );
  }
}

extension PetDescriptionModalExtension on BuildContext {
  void showPetDescriptionModal({required PetModel pet, Widget? child}) {
    showGeneralDialog(
      context: this,
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (_, _, _) {
        return child ?? PetDescriptionScreen(pet: pet);
      },
    );
  }
}

extension AppAnimations on Widget {
  Widget appAnimate({
    int index = 0,
    int delayMs = 0,
    int durationMs = 400,
    bool slide = false,
    double beginY = 0.2,
    Curve curve = Curves.easeOut,
    int staggerMs = 50,
  }) {
    final delay = delayMs > 0 ? delayMs.ms : (index * staggerMs).ms;

    final animated = animate().fadeIn(duration: durationMs.ms, delay: delay);

    if (!slide) return animated;

    return animated.slideY(
      begin: beginY,
      end: 0,
      duration: durationMs.ms,
      delay: delay,
      curve: curve,
    );
  }
}

extension StaggerAnimation on Widget {
  Widget stagger(
    int index, {
    int baseDelay = 100,
    int duration = 400,
    double beginY = 0.2,
  }) {
    return appAnimate(
      delayMs: index * baseDelay,
      durationMs: duration,
      slide: true,
      beginY: beginY,
    );
  }
}

extension ContextExtension on BuildContext {
  void showSnackBar(
    String message, {
    bool isError = false,
    double? bottomMargin,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        showCloseIcon: true,
        content: Text(
          message,
          style: Theme.of(this).textTheme.bodyLarge?.copyWith(
            color: Theme.of(this).colorScheme.onPrimaryContainer,
          ),
        ),
        backgroundColor: isError
            ? Theme.of(this).colorScheme.error
            : Theme.of(this).colorScheme.secondaryContainer,
      ),
    );
  }
}

enum StoreCategory { food, toys, accessories, health }

extension StoreCategoryX on StoreCategory {
  String get displayName => switch (this) {
    StoreCategory.food => 'food',
    StoreCategory.toys => 'toys',
    StoreCategory.accessories => 'accessories',
    StoreCategory.health => 'health',
  };

  String get imageAsset => switch (this) {
    StoreCategory.food => 'assets/supplies/acana1.png',
    StoreCategory.toys => 'assets/supplies/cat_toy.png',
    StoreCategory.accessories => 'assets/supplies/bandana3.png',
    StoreCategory.health => 'assets/supplies/trixie_sprey.png',
  };

  Color get bgColor => Colors.blue.shade100;
}

extension PhoneNumberExtensions on String {
  PhoneNumber? tryParsePhoneNumber({String defaultCountryCode = '+354'}) {
    if (isEmpty) return null;

    PhoneNumber? tryParse(String number) {
      try {
        return PhoneNumber.parse(number);
      } catch (_) {
        return null;
      }
    }

    return tryParse(this) ?? tryParse('$defaultCountryCode$this');
  }
}

enum ScreenSize {
  small,
  medium,
  large;

  bool get isSmall => this == ScreenSize.small;
  bool get isMedium => this == ScreenSize.medium;
  bool get isLarge => this == ScreenSize.large;
}

extension ResponsiveExtension on BuildContext {
  ScreenSize get screenSize {
    final height = MediaQuery.sizeOf(this).height;
    if (height < 700) return ScreenSize.small;
    if (height < 900) return ScreenSize.medium;
    return ScreenSize.large;
  }

  double get screenHeight => MediaQuery.sizeOf(this).height;
  double get screenWidth => MediaQuery.sizeOf(this).width;

  T responsive<T>({required T small, T? medium, T? large}) {
    return switch (screenSize) {
      ScreenSize.small => small,
      ScreenSize.medium => medium ?? small,
      ScreenSize.large => large ?? medium ?? small,
    };
  }

  double get scaleFactor => responsive(small: 0.7, medium: 0.85, large: 1.0);
}

extension ResponsiveNum on num {
  double scaled(BuildContext context) => this * context.scaleFactor;

  T responsiveValue<T extends num>(
    BuildContext context, {
    T? small,
    T? medium,
    T? large,
  }) {
    return context.responsive(
      small: small ?? this as T,
      medium: medium ?? small ?? this as T,
      large: large ?? medium ?? small ?? this as T,
    );
  }
}
