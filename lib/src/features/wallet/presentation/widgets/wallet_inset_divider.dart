import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WalletInsetDivider extends StatelessWidget {
  const WalletInsetDivider({this.left = 0, this.right = 0, super.key});

  final double left;
  final double right;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: left, right: right),
      child: CustomPaint(
        painter: const _WalletDividerPainter(),
        child: SizedBox(height: 1.h, width: double.infinity),
      ),
    );
  }
}

class _WalletDividerPainter extends CustomPainter {
  const _WalletDividerPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE1E8EF)
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;

    const dashWidth = 5.0;
    const gapWidth = 5.0;
    var x = 0.0;

    while (x < size.width) {
      final end = (x + dashWidth).clamp(0.0, size.width);
      canvas.drawLine(Offset(x, 0), Offset(end, 0), paint);
      x += dashWidth + gapWidth;
    }
  }

  @override
  bool shouldRepaint(covariant _WalletDividerPainter oldDelegate) => false;
}
