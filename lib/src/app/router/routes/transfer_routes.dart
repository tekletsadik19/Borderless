import 'package:borderless/src/features/payments/presentation/send_to_bank_screen.dart';
import 'package:go_router/go_router.dart';

class TransferRoutes {
  const TransferRoutes._();

  static const sendToBankName = 'send-to-bank';
  static const sendToBankPath = '/send-to-bank';

  static final routes = <RouteBase>[
    GoRoute(
      name: sendToBankName,
      path: sendToBankPath,
      builder: (context, state) => const SendToBankScreen(),
    ),
  ];
}
