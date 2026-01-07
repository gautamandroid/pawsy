import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/root.dart';
import 'package:pawsy/features/auth/forgot_password/forgot_password_link_screen.dart';
import 'package:pawsy/features/auth/forgot_password/forgot_password_screen.dart';
import 'package:pawsy/features/auth/forgot_password/reset_password_screen.dart';
import 'package:pawsy/features/auth/login/login_screen.dart';
import 'package:pawsy/features/auth/provider/auth_state_provider.dart';
import 'package:pawsy/features/auth/register/register_screen.dart';
import 'package:pawsy/features/home/donation_screen.dart';
import 'package:pawsy/features/home/home_screen.dart';
import 'package:pawsy/features/landing/landing_screen.dart';
import 'package:pawsy/features/pets/pet_screen.dart';
import 'package:pawsy/features/profile/profile_screen.dart';
import 'package:pawsy/features/store/cart/cart_screen.dart';
import 'package:pawsy/features/store/checkout/checkout_screen.dart';
import 'package:pawsy/features/store/search_screen.dart';
import 'package:pawsy/features/store/store_screen.dart';

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

enum AppRoutes {
  landing,
  login,
  register,
  forgotPassword,
  forgotPasswordLink,
  resetPassword,
  home,
  donation,
  pets,
  store,
  search,
  cart,
  checkout,
  profile,
}

extension AppRouteExtension on AppRoutes {
  String get path => switch (this) {
    AppRoutes.landing => '/landing',
    AppRoutes.login => '/login',
    AppRoutes.register => '/register',
    AppRoutes.forgotPassword => 'forgot_password',
    AppRoutes.forgotPasswordLink => 'forgot_password_link',
    AppRoutes.resetPassword => 'reset_password',
    AppRoutes.home => '/',
    AppRoutes.donation => 'donation',
    AppRoutes.pets => '/pets',
    AppRoutes.store => '/store',
    AppRoutes.search => 'search',
    AppRoutes.cart => 'cart',
    AppRoutes.checkout => 'checkout',
    AppRoutes.profile => '/profile',
  };

  String get name => toString().split('.').last;

  int? get branchIndex => switch (this) {
    AppRoutes.home => 0,
    AppRoutes.pets => 1,
    AppRoutes.store => 2,
    AppRoutes.profile => 3,
    _ => null,
  };
}

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);
final GlobalKey<StatefulNavigationShellState> _shellKey =
    GlobalKey<StatefulNavigationShellState>(debugLabel: 'shell');

final GlobalKey<NavigatorState> _homeNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'home',
);
final GlobalKey<NavigatorState> _petsNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'pets',
);
final GlobalKey<NavigatorState> _storeNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'store',
);
final GlobalKey<NavigatorState> _profileNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'profile');

StatefulShellBranch buildShellBranch(
  AppRoutes route,
  Widget screen, {
  GlobalKey<NavigatorState>? navigatorKey,
  List<RouteBase>? routes,
}) {
  return StatefulShellBranch(
    navigatorKey: navigatorKey,
    routes: <RouteBase>[
      GoRoute(
        path: route.path,
        name: route.name,
        builder: (BuildContext context, GoRouterState state) => screen,
        routes: routes ?? <RouteBase>[],
      ),
    ],
  );
}

String? redirectLogic(BuildContext context, GoRouterState state) {
  final isAuth = ProviderScope.containerOf(
    context,
    listen: true,
  ).read(isAuthenticatedProvider);

  final location = state.uri.toString();

  if (isAuth &&
      (location == AppRoutes.landing.path ||
          location == AppRoutes.login.path ||
          location == AppRoutes.register.path)) {
    return '/';
  }

  return null;
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: initialIsAuthenticated
        ? AppRoutes.home.path
        : AppRoutes.landing.path,
    refreshListenable: GoRouterRefreshStream(ref.read(authStreamProvider)),
    redirect: redirectLogic,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.landing.path,
        name: AppRoutes.landing.name,
        builder: (BuildContext context, GoRouterState state) =>
            const LandingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login.path,
        name: AppRoutes.login.name,
        builder: (BuildContext context, GoRouterState state) =>
            const LoginScreen(),
        routes: [
          GoRoute(
            path: AppRoutes.forgotPassword.path,
            name: AppRoutes.forgotPassword.name,
            builder: (BuildContext context, GoRouterState state) =>
                const ForgotPasswordScreen(),
            routes: [
              GoRoute(
                path: AppRoutes.forgotPasswordLink.path,
                name: AppRoutes.forgotPasswordLink.name,
                builder: (BuildContext context, GoRouterState state) =>
                    const ForgotPasswordLinkScreen(),
                routes: [
                  GoRoute(
                    path: AppRoutes.resetPassword.path,
                    name: AppRoutes.resetPassword.name,
                    builder: (BuildContext context, GoRouterState state) =>
                        const ResetPasswordScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.register.path,
        name: AppRoutes.register.name,
        builder: (BuildContext context, GoRouterState state) =>
            const RegisterScreen(),
      ),
      StatefulShellRoute.indexedStack(
        key: _shellKey,
        builder: (context, state, navShell) => ScaffoldWithNavbar(navShell),
        branches: <StatefulShellBranch>[
          buildShellBranch(
            AppRoutes.home,
            const HomeScreen(),
            navigatorKey: _homeNavigatorKey,
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.donation.path,
                name: AppRoutes.donation.name,
                builder: (BuildContext context, GoRouterState state) =>
                    const DonationScreen(),
              ),
            ],
          ),
          buildShellBranch(
            AppRoutes.pets,
            const PetsScreen(),
            navigatorKey: _petsNavigatorKey,
          ),
          buildShellBranch(
            AppRoutes.store,
            const StoreScreen(),
            navigatorKey: _storeNavigatorKey,
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.search.path,
                name: AppRoutes.search.name,
                builder: (BuildContext context, GoRouterState state) =>
                    const SearchScreen(),
              ),
              GoRoute(
                path: AppRoutes.cart.path,
                name: AppRoutes.cart.name,
                builder: (BuildContext context, GoRouterState state) =>
                    const CartScreen(),
              ),
              GoRoute(
                path: AppRoutes.checkout.path,
                name: AppRoutes.checkout.name,
                builder: (BuildContext context, GoRouterState state) =>
                    const CheckoutScreen(),
              ),
            ],
          ),
          buildShellBranch(
            AppRoutes.profile,
            const ProfileScreen(),
            navigatorKey: _profileNavigatorKey,
          ),
        ],
      ),
    ],
  );
});
