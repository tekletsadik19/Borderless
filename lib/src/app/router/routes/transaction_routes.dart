import 'package:borderless/src/shared/widgets/empty_state.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TransactionRoutes {
  const TransactionRoutes._();

  static const listName = 'transactions';
  static const listPath = '/transactions';

  static final routes = <RouteBase>[
    GoRoute(
      name: listName,
      path: listPath,
      builder: (context, state) {
        return const Scaffold(
          body: EmptyState(
            title: 'Transactions',
            message: 'Transaction routes are ready for the next flow.',
          ),
        );
      },
    ),
  ];
}
