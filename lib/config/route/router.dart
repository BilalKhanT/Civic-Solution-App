import 'package:civic_solution_mobile/config/local/preferences/secure_preferences.dart';
import 'package:civic_solution_mobile/config/route/route_names.dart';
import 'package:civic_solution_mobile/data/models/ui/forgot_pass_data.dart';
import 'package:civic_solution_mobile/presentation/camera/camera_view.dart';
import 'package:civic_solution_mobile/presentation/forgot_password/forgot_pass_view.dart';
import 'package:civic_solution_mobile/presentation/login/login_view.dart';
import 'package:civic_solution_mobile/presentation/sign_up/sign_up_view.dart';
import 'package:civic_solution_mobile/presentation/visitor/visitor_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/home/home_view.dart';
import '../../presentation/widgets/cstm_nav_bar.dart';

final navigatorKey = GlobalKey<NavigatorState>();
final _shellHomeNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: navigatorKey,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          NavBar(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          navigatorKey: _shellHomeNavigatorKey,
          routes: <RouteBase>[
            GoRoute(
              path: RouteNames.homeRoute,
              pageBuilder: (context, state) =>
                  const MaterialPage(child: HomeView()),
            ),
          ],
        ),
      ],
    ),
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
    GoRoute(
      parentNavigatorKey: navigatorKey,
      path: RouteNames.cameraRoute,
      builder: (context, state) {
        return const CameraView();
      },
    ),
    GoRoute(
      parentNavigatorKey: navigatorKey,
      path: RouteNames.signupRoute,
      builder: (context, state) {
        final data = state.extra as String;
        return SignUpView(cnic: data);
      },
    ),
    GoRoute(
      parentNavigatorKey: navigatorKey,
      path: RouteNames.visitorRoute,
      builder: (context, state) {
        return const VisitorView();
      },
    ),
  ],
  initialLocation: SecurePreferences.instance.isLoggedInCached
      ? RouteNames.homeRoute
      : RouteNames.loginRoute,
);
