import 'dart:math' as math;

import 'package:borderless/src/app/router/routes/exchange_routes.dart';
import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/shared/widgets/app_action_button.dart';
import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ExchangeRatesSection extends StatelessWidget {
  const ExchangeRatesSection({super.key});

  static const _rates = <_RateEntry>[
    _RateEntry(
      fromCode: 'USD',
      fromCountry: 'US',
      toCode: 'ETB',
      toCountry: 'ET',
      rate: 125.50,
      change: 0.32,
    ),
    _RateEntry(
      fromCode: 'EUR',
      fromCountry: 'EU',
      toCode: 'ETB',
      toCountry: 'ET',
      rate: 138.20,
      change: -0.18,
    ),
    _RateEntry(
      fromCode: 'GBP',
      fromCountry: 'GB',
      toCode: 'ETB',
      toCountry: 'ET',
      rate: 161.75,
      change: 0.57,
    ),
    _RateEntry(
      fromCode: 'AED',
      fromCountry: 'AE',
      toCode: 'ETB',
      toCountry: 'ET',
      rate: 34.18,
      change: -0.09,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(2.w, 0, 0, 6.h),
          child: Text(
            'Exchange Rates',
            style: AppTheme.outfit(
              TextStyle(
                color: const Color(0xFF1C3142),
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: AppTheme.cardShadow,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 4.h, bottom: 6.h),
                child: Column(
                  children: List.generate(_rates.length, (i) {
                    return Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: _RateRow(entry: _rates[i]),
                        ),
                        if (i < _rates.length - 1) const _RateDivider(),
                      ],
                    );
                  }),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 14.h),
                child: const _ConvertButton(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Individual rate row ──────────────────────

class _RateRow extends StatelessWidget {
  const _RateRow({required this.entry});

  final _RateEntry entry;

  String _formatRate(double rate) {
    if (rate >= 100) return rate.toStringAsFixed(2);
    if (rate >= 10) return rate.toStringAsFixed(3);
    return rate.toStringAsFixed(4);
  }

  @override
  Widget build(BuildContext context) {
    final isUp = entry.change >= 0;
    final changeColor = isUp
        ? const Color(0xFF16A34A)
        : const Color(0xFFDC2626);
    final changeBg = isUp ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2);
    final changeSign = isUp ? '+' : '';

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 9.h),
      child: Row(
        children: [
          _FlagPair(fromCode: entry.fromCountry, toCode: entry.toCountry),
          SizedBox(width: 11.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      entry.fromCode,
                      style: AppTheme.outfit(
                        TextStyle(
                          fontSize: 11.5.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1C3142),
                          height: 1,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5.w),
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        size: 10.r,
                        color: const Color(0xFFCBD5E1),
                      ),
                    ),
                    Text(
                      entry.toCode,
                      style: AppTheme.outfit(
                        TextStyle(
                          fontSize: 11.5.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1C3142),
                          height: 1,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
                Text(
                  '1 ${entry.fromCode} = ${_formatRate(entry.rate)} ${entry.toCode}',
                  style: AppTheme.outfit(
                    TextStyle(
                      fontSize: 9.5.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF94A3B8),
                      height: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _formatRate(entry.rate),
                style: AppTheme.outfit(
                  TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1C3142),
                    height: 1,
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: changeBg,
                  borderRadius: BorderRadius.circular(999.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isUp ? Icons.north_rounded : Icons.south_rounded,
                      size: 7.r,
                      color: changeColor,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      '$changeSign${entry.change.toStringAsFixed(2)}%',
                      style: AppTheme.outfit(
                        TextStyle(
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500,
                          color: changeColor,
                          height: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FlagBadge extends StatelessWidget {
  const _FlagBadge({required this.countryCode, required this.size});

  final String countryCode;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (countryCode == 'EU') {
      return CustomPaint(size: Size(size, size), painter: _EuFlagPainter());
    }
    return CountryFlag.fromCountryCode(
      countryCode,
      theme: ImageTheme(width: size, height: size, shape: const Circle()),
    );
  }
}

class _FlagPair extends StatelessWidget {
  const _FlagPair({required this.fromCode, required this.toCode});

  final String fromCode;
  final String toCode;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 54.r,
      height: 36.r,
      child: Stack(
        children: [
          Positioned(
            right: 0,
            child: _FlagBadge(countryCode: toCode, size: 34.r),
          ),
          Positioned(
            left: 0,
            child: Container(
              width: 36.r,
              height: 36.r,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: _FlagBadge(countryCode: fromCode, size: 34.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── EU flag — 12-star circle per official spec ───────────────

class _EuFlagPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Clip to circle
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: radius)),
    );

    // Reflex blue background
    canvas.drawCircle(center, radius, Paint()..color = const Color(0xFF003399));

    // 12 gold stars arranged in a circle
    final starPaint = Paint()
      ..color = const Color(0xFFFFCC00)
      ..style = PaintingStyle.fill;

    final ringRadius = radius * 0.59;
    final starOuter = radius * 0.175;
    final starInner = starOuter * 0.40;

    for (var i = 0; i < 12; i++) {
      final angle = (i * 30 - 90) * math.pi / 180;
      final starCenter = Offset(
        center.dx + ringRadius * math.cos(angle),
        center.dy + ringRadius * math.sin(angle),
      );
      _drawStar(canvas, starCenter, starOuter, starInner, starPaint);
    }
  }

  void _drawStar(
    Canvas canvas,
    Offset center,
    double outerR,
    double innerR,
    Paint paint,
  ) {
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final angle = (i * 36 - 90) * math.pi / 180;
      final r = i.isEven ? outerR : innerR;
      final x = center.dx + r * math.cos(angle);
      final y = center.dy + r * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_EuFlagPainter old) => false;
}

class _RateDivider extends StatelessWidget {
  const _RateDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: DecoratedBox(
        decoration: const BoxDecoration(color: Color(0xFFEAF0F5)),
        child: SizedBox(height: 1.h, width: double.infinity),
      ),
    );
  }
}

// ─── Convert CTA ─────────────────────────────

class _ConvertButton extends StatelessWidget {
  const _ConvertButton();

  @override
  Widget build(BuildContext context) {
    return AppActionButton.surface(
      label: 'Convert Currency',
      onPressed: () => context.pushNamed(ExchangeRoutes.name),
    );
  }
}

// ─── Data model ───────────────────────────────

class _RateEntry {
  const _RateEntry({
    required this.fromCode,
    required this.fromCountry,
    required this.toCode,
    required this.toCountry,
    required this.rate,
    required this.change,
  });

  final String fromCode;
  final String fromCountry;
  final String toCode;
  final String toCountry;
  final double rate;
  final double change;
}
