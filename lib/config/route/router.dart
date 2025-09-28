import 'package:civic_solution_mobile/config/route/route_names.dart';
import 'package:civic_solution_mobile/data/models/ui/forgot_pass_data.dart';
import 'package:civic_solution_mobile/presentation/forgot_password/forgot_pass_view.dart';
import 'package:civic_solution_mobile/presentation/login/login_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final navigatorKey = GlobalKey<NavigatorState>();
final _shellHomeNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: navigatorKey,
  routes: [
    // StatefulShellRoute.indexedStack(
    //     builder: (context, state, navigationShell) =>
    //         NavBar(navigationShell: navigationShell),
    //     branches: [
    //       StatefulShellBranch(
    //           navigatorKey: _shellHomeNavigatorKey,
    //           routes: <RouteBase>[
    //             GoRoute(
    //               path: RouteNames.homeRoute,
    //               pageBuilder: (context, state) =>
    //               const MaterialPage(child: HomeView()),
    //             ),
    //           ]),
    //     ]),
    GoRoute(
      parentNavigatorKey: navigatorKey,
      path: RouteNames.loginRoute,
      builder: (context, state) {
        return const LoginView();
      },
    ),
    GoRoute(
      parentNavigatorKey: navigatorKey,
      path: RouteNames.forgotPasswordRoute,
      builder: (context, state) {
        final data = state.extra as ForgotPasswordData;
        return ForgotPassView(data: data);
      },
    ),
  ],
  initialLocation: RouteNames.loginRoute,
);
