import 'package:borderless/src/features/home/presentation/home_screen.dart';
import 'package:go_router/go_router.dart';

class HomeRoutes {
  const HomeRoutes._();

  static const name = 'home';
  static const path = '/home';

  static final routes = <RouteBase>[
    GoRoute(
      name: name,
      path: path,
      builder: (context, state) => const HomeScreen(),
    ),
  ];
}
