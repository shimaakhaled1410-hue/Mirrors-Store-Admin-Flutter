import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mirrors_admin_app/core/routing/auth_refresh_notifier.dart';
import 'package:mirrors_admin_app/presentation/admin_main_shell_view.dart';
import '../../presentation/auth/admin_login_view.dart';
import '../../presentation/admin/admin_orders_view.dart';
import '../../presentation/production/admin_production_view.dart';

abstract class AppRoutes {
  static const String main = '/';
  static const String login = '/login';
  static const String orders = '/orders';
  static const String production = '/production';
}

final GlobalKey<NavigatorState> _rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');

final AuthRefreshNotifier _authRefresh = AuthRefreshNotifier();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: AppRoutes.main,
  refreshListenable: _authRefresh,
  // Only a real (email + password) account may open the app. Customers'
  // anonymous accounts are not accepted here.
  redirect: (context, state) {
    final user = FirebaseAuth.instance.currentUser;
    final signedIn = user != null && !user.isAnonymous;
    final atLogin = state.matchedLocation == AppRoutes.login;

    if (!signedIn) return atLogin ? null : AppRoutes.login;
    if (atLogin) return AppRoutes.main;
    return null;
  },
  routes: [
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const AdminLoginView(),
    ),
    GoRoute(
      path: AppRoutes.main,
      builder: (context, state) => const AdminMainShellView(),
    ),
    GoRoute(
      path: AppRoutes.orders,
      builder: (context, state) => const AdminOrdersView(),
    ),
    GoRoute(
      path: AppRoutes.production,
      builder: (context, state) => const AdminProductionView(),
    ),
  ],
);