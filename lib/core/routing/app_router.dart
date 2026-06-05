import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/profile_screen.dart';
import '../../features/learning/presentation/home_screen.dart';
import 'route_names.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RouteNames.splash,
  redirect: (context, state) {
    final user = FirebaseAuth.instance.currentUser;
    final currentPath = state.uri.path;
    final isAuthRoute = currentPath == RouteNames.login || currentPath == RouteNames.register || currentPath == RouteNames.splash;

    if (currentPath == RouteNames.splash) return null;
    if (user == null && !isAuthRoute) return RouteNames.login;
    if (user != null && (currentPath == RouteNames.login || currentPath == RouteNames.register)) return RouteNames.home;
    return null;
  },
  routes: [
    GoRoute(path: RouteNames.splash, builder: (context, state) => const SplashScreen()),
    GoRoute(path: RouteNames.login, builder: (context, state) => const LoginScreen()),
    GoRoute(path: RouteNames.register, builder: (context, state) => const RegisterScreen()),
    GoRoute(path: RouteNames.home, builder: (context, state) => const HomeScreen()),
    GoRoute(path: RouteNames.profile, builder: (context, state) => const ProfileScreen()),
  ],
);