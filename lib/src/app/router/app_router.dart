import 'package:borderless/src/app/router/routes/auth_routes.dart';
import 'package:borderless/src/app/router/routes/exchange_routes.dart';
import 'package:borderless/src/app/router/routes/home_routes.dart';
import 'package:borderless/src/app/router/routes/splash_routes.dart';
import 'package:borderless/src/app/router/routes/transaction_routes.dart';
import 'package:borderless/src/app/router/routes/transfer_routes.dart';
import 'package:borderless/src/shared/widgets/empty_state.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  const AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: SplashRoutes.path,
    routes: <RouteBase>[
      ...SplashRoutes.routes,
      ...AuthRoutes.routes,
      ...HomeRoutes.routes,
      ...ExchangeRoutes.routes,
      ...TransactionRoutes.routes,
      ...TransferRoutes.routes,
    ],
    errorBuilder: (context, state) {
      return Scaffold(
        body: EmptyState(title: 'Page not found', message: state.uri.path),
      );
    },
  );
}
