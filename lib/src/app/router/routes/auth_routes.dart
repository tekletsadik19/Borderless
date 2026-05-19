import 'package:borderless/src/features/auth/presentation/auth_options_screen.dart';
import 'package:borderless/src/features/auth/presentation/login_screen.dart';
import 'package:borderless/src/features/auth/presentation/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AuthRoutes {
  const AuthRoutes._();

  static const rootPath = '/auth';
  static const optionsName = 'auth-options';
  static const optionsPath = '$rootPath/options';
  static const loginName = 'auth-login';
  static const loginPath = '$rootPath/login';
  static const signupName = 'auth-signup';
  static const signupPath = '$rootPath/signup';

  static final routes = <RouteBase>[
    GoRoute(path: rootPath, redirect: (context, state) => optionsPath),
    GoRoute(
      name: optionsName,
      path: optionsPath,
      pageBuilder: (context, state) {
        return _authPage(
          state: state,
          child: AuthOptionsScreen(
            onLoginPressed: () => context.goNamed(loginName),
            onSignUpPressed: () => context.goNamed(signupName),
          ),
        );
      },
    ),
    GoRoute(
      name: loginName,
      path: loginPath,
      pageBuilder: (context, state) {
        return _authPage(
          state: state,
          child: LoginScreen(
            onBackPressed: () => context.goNamed(optionsName),
            onSignUpPressed: () => context.goNamed(signupName),
          ),
        );
      },
    ),
    GoRoute(
      name: signupName,
      path: signupPath,
      pageBuilder: (context, state) {
        return _authPage(
          state: state,
          child: SignUpScreen(
            onBackPressed: () => context.goNamed(optionsName),
            onLoginPressed: () => context.goNamed(loginName),
          ),
        );
      },
    ),
  ];

  static CustomTransitionPage<void> _authPage({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );

        return FadeTransition(
          opacity: curvedAnimation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.03),
              end: Offset.zero,
            ).animate(curvedAnimation),
            child: child,
          ),
        );
      },
    );
  }
}
