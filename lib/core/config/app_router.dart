import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:presupuest/core/db/models/workspace.dart';
import 'package:presupuest/core/providers/workspace_provider.dart';
import 'package:presupuest/modules/auth/pages/auth_page.dart';
import 'package:presupuest/modules/home/pages/home_page.dart';
import 'package:presupuest/modules/onboarding/pages/onboarding_page.dart';
import 'package:presupuest/modules/profile/pages/profile_page.dart';

class RouterNotifier extends ChangeNotifier {
  RouterNotifier(Ref ref) {
    ref.listen(activeWorkspaceProvider, (previous, next) {
      notifyListeners();
    });
  }
}

final routerNotifierProvider = Provider<RouterNotifier>((ref) {
  return RouterNotifier(ref);
});

final routerProvider = Provider<GoRouter>((ref) {
  final notifier = ref.watch(routerNotifierProvider);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: notifier,
    redirect: (context, state) {
      final activeWorkspace = ref.read(activeWorkspaceProvider);

      final goingToOnboarding = state.matchedLocation == '/onboarding';
      final goingToAuth = state.matchedLocation == '/auth';

      // 1. If no workspace is active, redirect to onboarding
      if (activeWorkspace == null) {
        return goingToOnboarding ? null : '/onboarding';
      }

      // 2. If remote workspace but not authenticated (no token), redirect to auth
      final isRemote =
          activeWorkspace.type == WorkspaceType.remote ||
          activeWorkspace.type == WorkspaceType.selfHosted;
      final isUnauthenticated =
          isRemote &&
          (activeWorkspace.token == null || activeWorkspace.token!.isEmpty);

      if (isUnauthenticated) {
        return goingToAuth ? null : '/auth';
      }

      // 3. If authenticated or local, block onboarding & auth pages
      if (goingToOnboarding || goingToAuth) {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomePage()),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(path: '/auth', builder: (context, state) => const AuthPage()),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfilePage(),
      ),
    ],
  );
});
