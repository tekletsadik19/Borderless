import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoadWalletSectionLabel extends StatelessWidget {
  const LoadWalletSectionLabel({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(2.w, 0, 0, 6.h),
      child: Text(
        text,
        style: AppTheme.outfit(
          TextStyle(
            color: const Color(0xFF1C3142),
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            height: 1,
          ),
        ),
      ),
    );
  }
}

class LoadWalletDivider extends StatelessWidget {
  const LoadWalletDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _LoadWalletDividerPainter(),
      child: SizedBox(height: 1.h, width: double.infinity),
    );
  }
}

class _LoadWalletDividerPainter extends CustomPainter {
  const _LoadWalletDividerPainter();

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
  bool shouldRepaint(covariant _LoadWalletDividerPainter oldDelegate) => false;
}

class LoadWalletAmountInputFormatter extends TextInputFormatter {
  final _validPattern = RegExp(r'^\d{0,9}(\.\d{0,2})?$');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.replaceAll(',', '').trim();
    if (text.isEmpty || _validPattern.hasMatch(text)) {
      return newValue.copyWith(text: text);
    }
    return oldValue;
  }
}
