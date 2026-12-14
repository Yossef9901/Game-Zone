import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/game_model.dart';
import '../providers/session_provider.dart';
import '../screens/cart_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/game_details_screen.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/main_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/splash_screen.dart';

abstract final class AppRoutes {
  static const splash = 'splash';
  static const login = 'login';
  static const home = 'home';
  static const details = 'details';
  static const favorites = 'favorites';
  static const cart = 'cart';
  static const profile = 'profile';
}

GoRouter createAppRouter(
  SessionProvider session, {
  required Future<void> Function() onRestore,
  String initialLocation = '/',
}) {
  final rootNavigator = GlobalKey<NavigatorState>();
  return GoRouter(
    navigatorKey: rootNavigator,
    initialLocation: initialLocation,
    refreshListenable: session,
    redirect: (context, state) {
      final path = state.uri.path;
      final atSplash = path == '/';
      final atLogin = path == '/login';

      if (!session.ready) {
        if (atSplash) return null;
        return Uri(
          path: '/',
          queryParameters: {'next': state.uri.toString()},
        ).toString();
      }

      if (!session.signedIn) {
        if (atLogin) return null;
        return '/login';
      }

      if (atSplash) {
        return _destinationAfterSplash(state.uri);
      }
      if (atLogin) return '/home';
      return null;
    },
    errorBuilder: (_, _) =>
        const _RouteMessage('This page could not be found.'),
    routes: [
      GoRoute(
        name: AppRoutes.splash,
        path: '/',
        builder: (_, _) => SplashScreen(onRestore: onRestore),
      ),
      GoRoute(
        name: AppRoutes.login,
        path: '/login',
        builder: (_, _) => const LoginScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, navigation) => MainScreen(navigation: navigation),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: AppRoutes.home,
                path: '/home',
                builder: (_, _) => const HomeScreen(),
                routes: [
                  GoRoute(
                    parentNavigatorKey: rootNavigator,
                    name: AppRoutes.details,
                    path: 'game/:id',
                    builder: (_, state) {
                      final game = state.extra;
                      if (game is Game &&
                          game.id == state.pathParameters['id']) {
                        return GameDetailsScreen(game: game);
                      }
                      return const _RouteMessage(
                        'Open a deal from the catalog to see its details.',
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: AppRoutes.favorites,
                path: '/favorites',
                builder: (_, _) => const FavoritesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: AppRoutes.cart,
                path: '/cart',
                builder: (_, _) => const CartScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: AppRoutes.profile,
                path: '/profile',
                builder: (_, _) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

String _destinationAfterSplash(Uri splashUri) {
  final savedLocation = splashUri.queryParameters['next'];
  if (savedLocation == null) return '/home';

  final destination = Uri.tryParse(savedLocation);
  if (destination == null) return '/home';

  // Only resume internal routes, and never send a signed-in user back to login.
  if (destination.hasAuthority || destination.hasScheme) return '/home';
  final path = destination.path;
  if (!path.startsWith('/') || path == '/' || path == '/login') {
    return '/home';
  }
  return destination.toString();
}

class _RouteMessage extends StatelessWidget {
  const _RouteMessage(this.message);
  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GameZone')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message, textAlign: TextAlign.center),
              TextButton(
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.goNamed(AppRoutes.home);
                  }
                },
                child: const Text('Go back'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
