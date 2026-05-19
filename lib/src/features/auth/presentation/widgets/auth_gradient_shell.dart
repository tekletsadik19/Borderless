import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AuthGradientShell extends StatelessWidget {
  const AuthGradientShell({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Theme(
      data: theme.copyWith(
        textTheme: theme.textTheme.apply(fontFamily: AppTheme.buttonFontFamily),
        primaryTextTheme: theme.primaryTextTheme.apply(
          fontFamily: AppTheme.buttonFontFamily,
        ),
      ),
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Scaffold(
          body: Stack(
            children: [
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
        colors: [Color(0xFF061424), Color(0xFF12334B), AppTheme.cityBlue],
        stops: [0, 0.68, 1],
      ).createShader(bounds);

    canvas.drawRect(bounds, basePaint);

    final topBand = Path()
      ..moveTo(0, size.height * 0.10)
      ..lineTo(size.width, size.height * 0.02)
      ..lineTo(size.width, size.height * 0.16)
      ..lineTo(0, size.height * 0.25)
      ..close();
    canvas.drawPath(topBand, Paint()..color = const Color(0x14FFFFFF));

    final lowerBand = Path()
      ..moveTo(0, size.height * 0.76)
      ..lineTo(size.width, size.height * 0.62)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(lowerBand, Paint()..color = const Color(0x1A6CABDD));
  }

  @override
  bool shouldRepaint(_AuthGradientBackgroundPainter oldDelegate) => false;
}
