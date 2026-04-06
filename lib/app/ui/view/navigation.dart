import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sample_app/example_feature/ui/view/example_feature_page.dart';
import 'package:sample_app/home/home.dart';
import 'package:sample_app/splash_screen/splash_screen.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

final router = GoRouter(
  initialLocation: '/${SplashPage.routeName}',
  observers: [SentryNavigatorObserver()],
  routes: [
    GoRoute(
      name: SplashPage.routeName,
      path: '/${SplashPage.routeName}',
      builder: (context, routerState) => const SplashPage(),
    ),
    StatefulShellRoute.indexedStack(
      pageBuilder: (context, routerState, navigationShell) {
        // Fade transition coming from the SplashPage.
        return CustomTransitionPage<void>(
          key: routerState.pageKey,
          child: AdaptiveNavigationShell(navigationShell: navigationShell),
          transitionDuration: const Duration(milliseconds: 400),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
              child: child,
            );
          },
        );
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: HomePage.routeName,
              path: '/${HomePage.routeName}',
              builder: (context, routerState) => const HomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: ExampleFeaturePage.routeName,
              path: '/${ExampleFeaturePage.routeName}',
              builder: (context, routerState) => const ExampleFeaturePage(),
            ),
          ],
        ),
      ],
    ),
  ],
);
