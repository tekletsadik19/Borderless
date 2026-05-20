import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AuthGradientShell extends StatelessWidget {
  const AuthGradientShell({
    required this.child,
    this.isLight = false,
    super.key,
  });

  final Widget child;
  final bool isLight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Theme(
      data: AppTheme.auth(theme),
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: isLight ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
        child: Scaffold(
          backgroundColor: isLight ? Colors.white : null,
          body: Stack(
            children: [
              if (isLight)
                const Positioned.fill(child: ColoredBox(color: Colors.white))
              else
                const Positioned.fill(child: _AuthGradientBackground()),
              SafeArea(child: child),
            ],
          ),
        ),
      ),
    );
  }
}

class _AuthGradientBackground extends StatelessWidget {
  const _AuthGradientBackground();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _AuthGradientBackgroundPainter(),
      child: const SizedBox.expand(),
    );
  }
}

class _AuthGradientBackgroundPainter extends CustomPainter {
  const _AuthGradientBackgroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final basePaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.fromARGB(255, 19, 53, 80),
          Color.fromARGB(255, 39, 105, 149),
          Color.fromARGB(255, 72, 130, 169),
          Color.fromARGB(255, 71, 116, 152),
        ],
        stops: [0, 0.46, 0.80, 1],
      ).createShader(bounds);

    canvas.drawRect(bounds, basePaint);

    final upperRibbon = Path()
      ..moveTo(0, size.height * 0.07)
      ..cubicTo(
        size.width * 0.26,
        size.height * 0.04,
        size.width * 0.62,
        size.height * 0.03,
        size.width,
        0,
      )
      ..lineTo(size.width, size.height * 0.20)
      ..cubicTo(
        size.width * 0.70,
        size.height * 0.23,
        size.width * 0.30,
        size.height * 0.27,
        0,
        size.height * 0.33,
      )
      ..close();
    canvas.drawPath(
      upperRibbon,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0x12FFFFFF), Color(0x366CABDD), Color(0x14B7DCF4)],
        ).createShader(bounds),
    );

    final lowerSweep = Path()
      ..moveTo(0, size.height * 0.80)
      ..cubicTo(
        size.width * 0.22,
        size.height * 0.72,
        size.width * 0.58,
        size.height * 0.68,
        size.width,
        size.height * 0.57,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      lowerSweep,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0x526CABDD), Color(0x243F8DBD), Color(0x3A143F62)],
        ).createShader(bounds),
    );

    final horizon = Rect.fromLTWH(0, size.height * 0.58, size.width, 180);
    canvas.drawRect(
      horizon,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x006CABDD), Color(0x2E9CCAE7), Color(0x00143F62)],
        ).createShader(horizon),
    );

    canvas.drawRect(
      bounds,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x36143F62), Color(0x00143F62), Color(0x42143F62)],
          stops: [0, 0.48, 1],
        ).createShader(bounds),
    );
  }

  @override
  bool shouldRepaint(_AuthGradientBackgroundPainter oldDelegate) => false;
}
