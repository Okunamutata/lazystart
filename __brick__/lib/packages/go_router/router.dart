import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:{{name.snakeCase()}}/features/auth/presentation/screens/login_screen.dart';
import 'package:{{name.snakeCase()}}/features/home/presentation/screens/home_screen.dart';
import 'package:{{name.snakeCase()}}/features/search/presentation/screens/search_screen.dart';
import 'package:{{name.snakeCase()}}/features/splash_screen/presentation/screens/splash_screen.dart';
import 'package:{{name.snakeCase()}}/packages/go_router/bottom_navigation/bottom_navigation_scaffold.dart';

part 'bottom_navigation/i_bottom_tab.dart';

/// The single GoRouter instance for the app.
///
/// {@category Routing}
final GoRouter router = GoRouter(
  initialLocation: SplashScreen.path,
  redirect: _globalRedirect,
  routes: <RouteBase>[
    GoRoute(
      path: SplashScreen.path,
      name: SplashScreen.name,
      builder: (BuildContext context, GoRouterState state) => const SplashScreen(),
    ),
    ..._authRoutes,
    _shellRoute
  ],
);

String? _globalRedirect(BuildContext context, GoRouterState state) {
  // Add auth guard logic here.
  // Example:
  //   final bool loggedIn = serviceLocator<Database>().getApiToken() != null;
  //   final bool onAuthPage = state.matchedLocation == LoginScreen.path;
  //   if (!loggedIn && !onAuthPage) return LoginScreen.path;
  return null;
}

final List<GoRoute> _authRoutes = <GoRoute>[
  GoRoute(
    path: LoginScreen.path,
    name: LoginScreen.name,
    builder: (BuildContext context, GoRouterState state) => const LoginScreen(),
  ),
];

final StatefulShellRoute _shellRoute = StatefulShellRoute.indexedStack(
  restorationScopeId: 'BottomNav',
  builder: (BuildContext context, GoRouterState state, StatefulNavigationShell shell) {
    return BottomNavScaffold(shell: shell);
  },
  branches: IBottomTab.tabs.values.map((IBottomTab tab) => tab.shellBranch).toList(),
);
