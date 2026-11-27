import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentation/home_screen.dart';
import '../../features/login/presentation/login_screen.dart';
import '../../features/register/presentation/register_screen.dart';
import '../../shared/state/app_state.dart';

/// One route per screen; the first screen is the home route. Guards read the app state, so the router lives in a provider
/// and re-runs its redirects whenever a variable a guard reads changes.
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.onDispose(refresh.dispose);
  ref.listen(authProvider, (_, __) => refresh.value++);
  return GoRouter(
    initialLocation: '/login',
    refreshListenable: refresh,
    redirect: (context, state) {
      final path = state.fullPath;
      if (path == null) return null;
      // AdminGuard
      if (path != '/login' && !{'/login', '/register'}.contains(path) && (!(ref.read(authProvider) == true))) return '/login';
      return null;
    },
    routes: <RouteBase>[
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/register', builder: (context, state) => const RegisterScreen()),
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    ],
  );
});
