import 'package:flutter/material.dart';
import 'package:gastos_app/provider/auth_provider.dart';
import 'package:gastos_app/screens/help_screen.dart';
import 'package:gastos_app/screens/home_screen.dart';
import 'package:gastos_app/screens/login_screen.dart';
import 'package:gastos_app/screens/register_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

GoRouter setupRouter(BuildContext context) {
  final authProvider = context.read<AuthProvider>();
  return GoRouter(
    initialLocation: "/",
    routes: [
      GoRoute(
        path: "/",
        builder: (context, state) => const HomeScreen(),
        routes: [
          GoRoute(
            path: "/help",
            builder: (context, state) => const HelpScreen(),
          ),
        ],
      ),
      GoRoute(path: "/login", builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: "/register",
        builder: (context, state) => const RegisterScreen(),
      ),
    ],
    redirect: (context, state) {
      final authProvider = context.read<AuthProvider>();
      final isAuthenticated = authProvider.isAutheticated;

      final publicRoutes = ["/login", "/register"];

      final isGoingToPublicRoute = publicRoutes.contains(state.matchedLocation);

      if (!isAuthenticated) {
        return isGoingToPublicRoute ? null : "/login";
      }

      if (authProvider.isAuthTokenExpiredAndHandled() && isAuthenticated) {
        return "/login";
      }

      if (isAuthenticated && isGoingToPublicRoute) {
        return "/";
      }

      return null;
    },

    refreshListenable: authProvider,
  );
}
