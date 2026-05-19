import 'dart:async';

import 'package:borderless/src/app/router/routes/auth_routes.dart';
import 'package:borderless/src/features/splash/presentation/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashRoutes {
  const SplashRoutes._();

  static const name = 'splash';
  static const path = '/';
  static const duration = Duration(milliseconds: 2400);

  static final routes = <RouteBase>[
    GoRoute(
      name: name,
      path: path,
      builder: (context, state) => const _SplashRouteScreen(),
    ),
  ];
}

class _SplashRouteScreen extends StatefulWidget {
  const _SplashRouteScreen();

  @override
  State<_SplashRouteScreen> createState() => _SplashRouteScreenState();
}

class _SplashRouteScreenState extends State<_SplashRouteScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(SplashRoutes.duration, () {
      if (!mounted) {
        return;
      }

      context.goNamed(AuthRoutes.optionsName);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const SplashScreen();
  }
}
