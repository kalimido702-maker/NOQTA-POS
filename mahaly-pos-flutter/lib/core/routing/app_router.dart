/// App Router - Go Router configuration for app navigation.

import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/license_activation_page.dart';
import '../../features/auth/presentation/providers/auth_providers.dart';
import '../../features/home/presentation/pages/home_page.dart';

/// Route paths
class Routes {
  Routes._();

  static const login = '/login';
  static const licenseActivation = '/license-activation';
  static const home = '/';
}

/// Router provider
final routerProvider = Provider<GoRouter>((ref) {
  final isLoggedIn = ref.watch(isLoggedInProvider);

  return GoRouter(
    initialLocation: Routes.login,
    redirect: (context, state) {
      return isLoggedIn.when(
        data: (loggedIn) {
          final isLoginRoute = state.matchedLocation == Routes.login;
          final isLicenseRoute =
              state.matchedLocation == Routes.licenseActivation;

          // If not logged in and not on auth pages, redirect to login
          if (!loggedIn && !isLoginRoute && !isLicenseRoute) {
            return Routes.login;
          }

          // If logged in and on auth pages, redirect to home
          if (loggedIn && (isLoginRoute || isLicenseRoute)) {
            return Routes.home;
          }

          return null;
        },
        loading: () => null,
        error: (_, __) => Routes.login,
      );
    },
    routes: [
      // Auth Routes
      GoRoute(
        path: Routes.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: Routes.licenseActivation,
        builder: (context, state) => const LicenseActivationPage(),
      ),

      // Main App - HomePage contains TabLayout
      GoRoute(path: Routes.home, builder: (context, state) => const HomePage()),
    ],
  );
});
