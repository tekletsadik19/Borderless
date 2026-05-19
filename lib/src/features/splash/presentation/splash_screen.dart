import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  static const brandMarkAsset = 'assets/branding/brand_mark.png';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFF6CABDD),
        body: SizedBox.expand(
          child: CustomPaint(
            painter: const _AppIconBackgroundPainter(),
            child: SafeArea(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Center(
                    child: Transform.translate(
                      offset: const Offset(0, -64),
                      child: const _AnimatedBrandMark(asset: brandMarkAsset),
                    ),
                  ),
                  Positioned(
                    left: 32,
                    right: 32,
                    bottom: 52,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Borderless',
                          textAlign: TextAlign.center,
                          style: textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            height: 1,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Money without borders',
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium?.copyWith(
                            color: const Color(0xE6FFFFFF),
                            fontWeight: FontWeight.w500,
                            height: 1.1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedBrandMark extends StatefulWidget {
  const _AnimatedBrandMark({required this.asset});

  final String asset;

  @override
  State<_AnimatedBrandMark> createState() => _AnimatedBrandMarkState();
}

class _AnimatedBrandMarkState extends State<_AnimatedBrandMark>
    with TickerProviderStateMixin {
  late final AnimationController _revealController;
  late final AnimationController _shineController;
  late final Animation<double> _reveal;

  @override
  void initState() {
    super.initState();
    _revealController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1450),
    );
    _shineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
    _reveal = CurvedAnimation(
      parent: _revealController,
      curve: Curves.easeOutCubic,
    );

    _revealController.forward();
    _revealController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _shineController.repeat();
      }
    });
  }

  @override
  void dispose() {
    _revealController.dispose();
    _shineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_revealController, _shineController]),
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Opacity(
              opacity: 0.12,
              child: Image.asset(
                widget.asset,
                width: 184,
                height: 184,
                fit: BoxFit.contain,
              ),
            ),
            ClipPath(
              clipper: _BrandMarkRevealClipper(_reveal.value),
              child: ShaderMask(
                blendMode: BlendMode.srcATop,
                shaderCallback: (bounds) {
                  final sweep = _shineController.isAnimating
                      ? _shineController.value
                      : 0.0;
                  final center = -0.6 + (sweep * 2.2);

                  return LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: const [
                      Color(0xFFFFFFFF),
                      Color(0xFFFFFFFF),
                      Color(0xFFEAF8FF),
                      Color(0xFFFFFFFF),
                      Color(0xFFFFFFFF),
                    ],
                    stops: [
                      0,
                      (center - 0.12).clamp(0.0, 1.0).toDouble(),
                      center.clamp(0.0, 1.0).toDouble(),
                      (center + 0.12).clamp(0.0, 1.0).toDouble(),
                      1,
                    ],
                  ).createShader(bounds);
                },
                child: Image.asset(
                  widget.asset,
                  width: 184,
                  height: 184,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _BrandMarkRevealClipper extends CustomClipper<Path> {
  const _BrandMarkRevealClipper(this.progress);

  final double progress;

  @override
  Path getClip(Size size) {
    final width = size.width * progress.clamp(0.0, 1.0);
    final slant = size.width * 0.12;

    return Path()
      ..moveTo(0, 0)
      ..lineTo(width, 0)
      ..lineTo(width + slant, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(_BrandMarkRevealClipper oldClipper) {
    return oldClipper.progress != progress;
  }
}

class _AppIconBackgroundPainter extends CustomPainter {
  const _AppIconBackgroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;

    final basePaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFA8DFF7), Color(0xFF6CABDD), Color(0xFF5AA6D2)],
        stops: [0, 0.54, 1],
      ).createShader(bounds);
    canvas.drawRect(bounds, basePaint);

    _drawGlow(
      canvas,
      size,
      center: Offset(size.width * 0.76, size.height * 0.14),
      radius: size.shortestSide * 0.52,
      color: const Color(0x33FFFFFF),
    );
    _drawGlow(
      canvas,
      size,
      center: Offset(size.width * 0.16, size.height * 0.78),
      radius: size.shortestSide * 0.46,
      color: const Color(0x241C2C5B),
    );

    final lowerBand = Path()
      ..moveTo(0, size.height * 0.69)
      ..lineTo(size.width, size.height * 0.54)
      ..lineTo(size.width, size.height * 0.61)
      ..lineTo(0, size.height * 0.77)
      ..close();
    canvas.drawPath(lowerBand, Paint()..color = const Color(0x261C2C5B));

    final upperBand = Path()
      ..moveTo(0, size.height * 0.60)
      ..lineTo(size.width, size.height * 0.44)
      ..lineTo(size.width, size.height * 0.51)
      ..lineTo(0, size.height * 0.68)
      ..close();
    canvas.drawPath(upperBand, Paint()..color = const Color(0x2EFFFFFF));
  }

  void _drawGlow(
    Canvas canvas,
    Size size, {
    required Offset center,
    required double radius,
    required Color color,
  }) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [color, const Color(0x00000000)],
      ).createShader(rect);

    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(_AppIconBackgroundPainter oldDelegate) => false;
}
