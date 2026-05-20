import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/payments/presentation/widgets/load_wallet/load_wallet_common.dart';
import 'package:borderless/src/features/wallet/domain/wallet_models.dart';
import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const _kUsdToEtbRate = 132.50;

class LoadWalletReviewCard extends StatelessWidget {
  const LoadWalletReviewCard({
    required this.account,
    required this.amountLabel,
    required this.channelTitle,
    required this.usdAmount,
    super.key,
  });

  final WalletCurrencyAccount account;
  final String amountLabel;
  final String channelTitle;
  final double usdAmount;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(14.w, 14.h, 14.w, 12.h),
            child: Row(
              children: [
                Text(
                  'Review',
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF1C3142),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      height: 1,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  'Secure web checkout',
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF7E97A9),
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const LoadWalletDivider(),
          Padding(
            padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 14.h),
            child: Column(
              children: [
                _ReviewRow(label: 'Wallet receives', value: amountLabel),
                SizedBox(height: 11.h),
                _ReviewRow(
                  label: 'Destination',
                  value: '${account.currency.value} wallet',
                ),
                SizedBox(height: 11.h),
                _ReviewRow(label: 'Channel', value: channelTitle),
                SizedBox(height: 11.h),
                _ReviewRow(
                  label: 'Total to authorize',
                  value: amountLabel,
                  isEmphasized: true,
                ),
              ],
            ),
          ),
          const LoadWalletDivider(),
          Padding(
            padding: EdgeInsets.fromLTRB(14.w, 14.h, 14.w, 14.h),
            child: _EtbRateRow(usdAmount: usdAmount),
          ),
        ],
      ),
    );
  }
}

class _EtbRateRow extends StatelessWidget {
  const _EtbRateRow({required this.usdAmount});

  final double usdAmount;

  static String _formatNumber(double value) {
    final parts = value.toStringAsFixed(2).split('.');
    final intPart = parts[0];
    final buf = StringBuffer();
    for (var i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) buf.write(',');
      buf.write(intPart[i]);
    }
    return '$buf.${parts[1]}';
  }

  @override
  Widget build(BuildContext context) {
    final hasAmount = usdAmount > 0;
    final etbAmount = hasAmount
        ? _formatNumber(usdAmount * _kUsdToEtbRate)
        : '—';
    final primaryColor = hasAmount
        ? const Color(0xFF1C3142)
        : const Color(0xFFB4C6D2);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _ApproxMark(color: primaryColor),
                SizedBox(width: 6.w),
                CountryFlag.fromCountryCode(
                  'ET',
                  theme: ImageTheme(
                    width: 18.r,
                    height: 18.r,
                    shape: const Circle(),
                  ),
                ),
                SizedBox(width: 6.w),
                Text(
                  'ETB $etbAmount',
                  style: AppTheme.outfit(
                    TextStyle(
                      color: primaryColor,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                      height: 1,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 5.h),
            Text(
              'You receive in ETB',
              style: AppTheme.figtree(
                TextStyle(
                  color: const Color(0xFFB4C6D2),
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w400,
                  height: 1,
                ),
              ),
            ),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 5.h),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF2F5),
                borderRadius: BorderRadius.circular(7.r),
              ),
              child: Text(
                '1 USD = ${_kUsdToEtbRate.toStringAsFixed(2)} ETB',
                style: AppTheme.outfit(
                  TextStyle(
                    color: const Color(0xFF4A6578),
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    height: 1,
                  ),
                ),
              ),
            ),
            SizedBox(height: 5.h),
            Text(
              'Mid-market rate · indicative',
              style: AppTheme.figtree(
                TextStyle(
                  color: const Color(0xFFB4C6D2),
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w400,
                  height: 1,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ApproxMark extends StatelessWidget {
  const _ApproxMark({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ApproxMarkPainter(color),
      size: Size(16.r, 11.r),
    );
  }
}

class _ApproxMarkPainter extends CustomPainter {
  const _ApproxMarkPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.35
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    void drawWave(double y) {
      final path = Path()
        ..moveTo(size.width * 0.08, y)
        ..cubicTo(
          size.width * 0.25,
          y - size.height * 0.24,
          size.width * 0.36,
          y - size.height * 0.24,
          size.width * 0.50,
          y,
        )
        ..cubicTo(
          size.width * 0.64,
          y + size.height * 0.24,
          size.width * 0.75,
          y + size.height * 0.24,
          size.width * 0.92,
          y,
        );
      canvas.drawPath(path, paint);
    }

    drawWave(size.height * 0.36);
    drawWave(size.height * 0.66);
  }

  @override
  bool shouldRepaint(covariant _ApproxMarkPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({
    required this.label,
    required this.value,
    this.isEmphasized = false,
  });

  final String label;
  final String value;
  final bool isEmphasized;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: AppTheme.outfit(
            TextStyle(
              color: isEmphasized
                  ? const Color(0xFF1C3142)
                  : const Color(0xFF7E97A9),
              fontSize: isEmphasized ? 12.sp : 10.5.sp,
              fontWeight: isEmphasized ? FontWeight.w600 : FontWeight.w500,
              height: 1,
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTheme.outfit(
              TextStyle(
                color: const Color(0xFF1C3142),
                fontSize: isEmphasized ? 12.5.sp : 10.5.sp,
                fontWeight: isEmphasized ? FontWeight.w700 : FontWeight.w600,
                height: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
