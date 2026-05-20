import 'package:borderless/src/features/exchange/presentation/exchange_screen.dart';
import 'package:go_router/go_router.dart';

class ExchangeRoutes {
  const ExchangeRoutes._();

  static const name = 'exchange';
  static const path = '/exchange';

  static final routes = <RouteBase>[
    GoRoute(
      name: name,
      path: path,
      builder: (context, state) => const ExchangeScreen(),
    ),
  ];
}
