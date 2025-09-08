import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:gdg_ica/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:gdg_ica/features/features.dart';
import 'package:gdg_ica/features/auth/presentation/screens/login_screen.dart';
import 'package:gdg_ica/core/navigation/persistent_navigation.dart';
import 'package:go_router/go_router.dart';

GoRouter createRouter(AuthBloc authBloc) {
  return GoRouter(
    initialLocation: '/login',
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
    redirect: (context, state) {
      final authState = authBloc.state;

      final goingToLogin = state.matchedLocation == '/login';

      if ((authState.authStatus == AuthStatus.notAuthenticated) &&
          !goingToLogin) {
        return '/login';
      }

      if ((authState.authStatus == AuthStatus.authenticated ||
              authState.authStatus == AuthStatus.guest) &&
          goingToLogin) {
        return '/home';
      }

      return null;
    },
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            PersistentNavigation(shell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                name: 'home-screen',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/team',
                builder: (context, state) => const TeamScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/tickets',
                builder: (context, state) => const TicketsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/memories',
                builder: (context, state) => const MemoriesScreen(),
              ),
            ],
          ),
        ],
      ),

      GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
    ],
  );
}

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
