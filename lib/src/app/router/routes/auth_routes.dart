import 'package:borderless/src/features/auth/presentation/auth_options_screen.dart';
import 'package:borderless/src/shared/widgets/empty_state.dart';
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
        return CustomTransitionPage<void>(
          key: state.pageKey,
          child: AuthOptionsScreen(
            onLoginPressed: () => context.goNamed(loginName),
            onSignUpPressed: () => context.goNamed(signupName),
          ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              ),
              child: child,
            );
          },
        );
      },
    ),
    GoRoute(
      name: loginName,
      path: loginPath,
      builder: (context, state) {
        return const Scaffold(
          body: EmptyState(
            title: 'Log in',
            message: 'Login flow route is ready.',
          ),
        );
      },
    ),
    GoRoute(
      name: signupName,
      path: signupPath,
      builder: (context, state) {
        return const Scaffold(
          body: EmptyState(
            title: 'Sign up',
            message: 'Signup flow route is ready.',
          ),
        );
      },
    ),
  ];
}
