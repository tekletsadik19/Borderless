import 'package:borderless/src/app/router/routes/home_routes.dart';
import 'package:borderless/src/features/auth/presentation/auth_options_screen.dart';
import 'package:borderless/src/features/auth/presentation/create_passcode_screen.dart';
import 'package:borderless/src/features/auth/presentation/login_screen.dart';
import 'package:borderless/src/features/auth/presentation/otp_screen.dart';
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
  static const otpName = 'auth-otp';
  static const otpPath = '$rootPath/otp';
  static const createPasscodeName = 'auth-create-passcode';
  static const createPasscodePath = '$rootPath/create-passcode';

  static final routes = <RouteBase>[
    GoRoute(path: rootPath, redirect: (context, state) => optionsPath),
    GoRoute(
      name: optionsName,
      path: optionsPath,
      pageBuilder: (context, state) {
        return _authPage(
          state: state,
          child: AuthOptionsScreen(
            onLoginPressed: () => context.pushNamed(loginName),
            onSignUpPressed: () => context.pushNamed(signupName),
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
            onBackPressed: () => context.pop(),
            onSignUpPressed: () => context.goNamed(signupName),
            onOtpRequested: (args) => context.pushNamed(
              otpName,
              extra: args,
              queryParameters: {'flow': args.flow.name},
            ),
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
            onBackPressed: () => context.pop(),
            onLoginPressed: () => context.goNamed(loginName),
            onOtpRequested: (args) => context.pushNamed(
              otpName,
              extra: args,
              queryParameters: {'flow': args.flow.name},
            ),
          ),
        );
      },
    ),
    GoRoute(
      name: otpName,
      path: otpPath,
      pageBuilder: (context, state) {
        final flowParam = AuthOtpFlow.values
            .asNameMap()[state.uri.queryParameters['flow']];
        final args = state.extra is AuthOtpArgs
            ? state.extra! as AuthOtpArgs
            : AuthOtpArgs(
                flow: flowParam ?? AuthOtpFlow.signup,
                destination: 'your phone',
              );

        return _authPage(
          state: state,
          child: OtpScreen(
            args: args,
            onBackPressed: () => context.pop(),
            onVerified: () {
              switch (args.flow) {
                case AuthOtpFlow.signup:
                  context.pushNamed(createPasscodeName);
                case AuthOtpFlow.login:
                  context.goNamed(HomeRoutes.name);
              }
            },
          ),
        );
      },
    ),
    GoRoute(
      name: createPasscodeName,
      path: createPasscodePath,
      pageBuilder: (context, state) {
        return _authPage(
          state: state,
          child: CreatePasscodeScreen(
            onBackPressed: () => context.pop(),
            onPasscodeCreated: (_) {
              context.goNamed(HomeRoutes.name);
            },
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
