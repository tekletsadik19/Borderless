import 'dart:math' as math;

import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/home/presentation/widgets/promo_carousel.dart';
import 'package:country_flags/country_flags.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';

// ─── Data ─────────────────────────────────────────────────────────────────────

class _Currency {
  const _Currency({
    required this.code,
    required this.name,
    required this.countryCode,
  });
  final String code;
  final String name;
  final String countryCode;
}

const _kCurrencies = <_Currency>[
  _Currency(code: 'USD', name: 'US Dollar', countryCode: 'US'),
  _Currency(code: 'ETB', name: 'Ethiopian Birr', countryCode: 'ET'),
  _Currency(code: 'EUR', name: 'Euro', countryCode: 'EU'),
  _Currency(code: 'GBP', name: 'British Pound', countryCode: 'GB'),
  _Currency(code: 'AED', name: 'UAE Dirham', countryCode: 'AE'),
  _Currency(code: 'CAD', name: 'Canadian Dollar', countryCode: 'CA'),
  _Currency(code: 'SAR', name: 'Saudi Riyal', countryCode: 'SA'),
];

const _kConverterCurrencies = <_Currency>[
  _Currency(code: 'USD', name: 'US Dollar', countryCode: 'US'),
  _Currency(code: 'ETB', name: 'Ethiopian Birr', countryCode: 'ET'),
];

const _kRates = <(String, String), double>{
  ('USD', 'ETB'): 125.50,
  ('USD', 'EUR'): 0.924,
  ('USD', 'GBP'): 0.793,
  ('USD', 'AED'): 3.673,
  ('USD', 'CAD'): 1.363,
  ('USD', 'SAR'): 3.750,
  ('EUR', 'ETB'): 138.20,
  ('GBP', 'ETB'): 161.75,
  ('AED', 'ETB'): 34.18,
  ('CAD', 'ETB'): 91.98,
  ('SAR', 'ETB'): 33.47,
  ('EUR', 'GBP'): 0.858,
  ('EUR', 'AED'): 3.979,
  ('EUR', 'CAD'): 1.475,
};

double _getRate(String from, String to) {
  if (from == to) return 1.0;
  final direct = _kRates[(from, to)];
  if (direct != null) return direct;
  final inverse = _kRates[(to, from)];
  if (inverse != null) return 1.0 / inverse;
  final fromToUsd = _kRates[(from, 'USD')] ?? 1 / (_kRates[('USD', from)] ?? 1);
  final usdToTo = _kRates[('USD', to)] ?? 1 / (_kRates[(to, 'USD')] ?? 1);
  return fromToUsd * usdToTo;
}

String _fmtRate(double r) {
  if (r >= 100) return r.toStringAsFixed(2);
  if (r >= 10) return r.toStringAsFixed(3);
  return r.toStringAsFixed(4);
}

String _fmtAmount(double v) {
  final fixed = v.toStringAsFixed(2);
  final parts = fixed.split('.');
  final intPart = parts[0];
  final buf = StringBuffer();
  for (int i = 0; i < intPart.length; i++) {
    if (i > 0 && (intPart.length - i) % 3 == 0) buf.write(',');
    buf.write(intPart[i]);
  }
  return '$buf.${parts[1]}';
}

double _parseAmount(String text) =>
    double.tryParse(text.replaceAll(',', '')) ?? 0.0;

// ─── Screen ───────────────────────────────────────────────────────────────────

class ExchangeScreen extends StatefulWidget {
  const ExchangeScreen({super.key});

  @override
  State<ExchangeScreen> createState() => _ExchangeScreenState();
}

class _ExchangeScreenState extends State<ExchangeScreen> {
  _Currency _from = _kConverterCurrencies[0];
  _Currency _to = _kConverterCurrencies[1];

  final _controller = TextEditingController(text: '1,000.00');
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  double get _rate => _getRate(_from.code, _to.code);

  String get _converted {
    final v = _parseAmount(_controller.text);
    return v == 0 ? '0.00' : _fmtAmount(v * _rate);
  }

  void _swap() => setState(() {
    final tmp = _from;
    _from = _to;
    _to = tmp;
  });

  Future<void> _pickCurrency(bool isFrom) async {
    final picked = await showModalBottomSheet<_Currency>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _CurrencyPickerSheet(selected: isFrom ? _from : _to),
    );
    if (picked == null || !mounted) return;
    setState(() {
      final shouldSwap = isFrom
          ? picked.code == _to.code
          : picked.code == _from.code;

      if (shouldSwap) {
        final tmp = _from;
        _from = _to;
        _to = tmp;
        return;
      }

      if (isFrom) {
        _from = picked;
      } else {
        _to = picked;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pageBackground,
      appBar: const _ExchangeAppBar(),
      bottomNavigationBar: const _ConvertBar(),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 32.h),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (_, __) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ConverterCard(
                  from: _from,
                  to: _to,
                  controller: _controller,
                  focusNode: _focusNode,
                  converted: _converted,
                  onSwap: _swap,
                  onPickFrom: () => _pickCurrency(true),
                  onPickTo: () => _pickCurrency(false),
                ),
                SizedBox(height: 12.h),
                const PromoCarousel(items: [fxRewardPromo]),
                SizedBox(height: 24.h),
                const _LiveRatesSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ExchangeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _ExchangeAppBar();

  @override
  Size get preferredSize => Size.fromHeight(58.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppTheme.pageBackground,
      toolbarHeight: preferredSize.height,
      titleSpacing: 0,
      leadingWidth: 50.w,
      leading: Padding(
        padding: EdgeInsets.only(left: 8.w),
        child: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).maybePop(),
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedArrowLeft02,
            color: const Color(0xFF1C3142),
            size: 21.r,
            strokeWidth: 1.9,
          ),
        ),
      ),
      title: Text(
        'Convert',
        style: AppTheme.outfit(
          TextStyle(
            color: const Color(0xFF1C3142),
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            height: 1,
          ),
        ),
      ),
      actions: [
        IconButton(
          tooltip: 'Exchange info',
          onPressed: () {},
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedInformationCircle,
            color: const Color(0xFF5A7A90),
            size: 20.r,
            strokeWidth: 1.8,
          ),
        ),
        SizedBox(width: 7.w),
      ],
    );
  }
}

// ─── Converter card ───────────────────────────────────────────────────────────

class _ConverterCard extends StatelessWidget {
  const _ConverterCard({
    required this.from,
    required this.to,
    required this.controller,
    required this.focusNode,
    required this.converted,
    required this.onSwap,
    required this.onPickFrom,
    required this.onPickTo,
  });

  final _Currency from, to;
  final TextEditingController controller;
  final FocusNode focusNode;
  final String converted;
  final VoidCallback onSwap, onPickFrom, onPickTo;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1C3142).withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _AmountRow(
            label: 'You send',
            currency: from,
            onPickCurrency: onPickFrom,
            amount: TextField(
              controller: controller,
              focusNode: focusNode,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [_AmountFormatter()],
              textAlign: TextAlign.right,
              style: AppTheme.outfit(
                TextStyle(
                  color: const Color(0xFF1C3142),
                  fontSize: 21.sp,
                  fontWeight: FontWeight.w700,
                  height: 1,
                  letterSpacing: -0.3,
                ),
              ),
              cursorColor: const Color(0xFF1C3142),
              cursorWidth: 1.8,
              cursorRadius: const Radius.circular(2),
              decoration: InputDecoration(
                hintText: '0.00',
                hintStyle: AppTheme.outfit(
                  TextStyle(
                    color: const Color(0xFFCBD5E1),
                    fontSize: 21.sp,
                    fontWeight: FontWeight.w700,
                    height: 1,
                  ),
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isCollapsed: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),

          // Dashed seam + cloth swap button
          SizedBox(
            height: 38.h,
            child: Stack(
              alignment: Alignment.center,
              children: [
                const _DashedLine(color: Color(0xFFE2EBF2)),
                _SwapButton(onTap: onSwap),
              ],
            ),
          ),

          _AmountRow(
            label: 'You receive',
            currency: to,
            onPickCurrency: onPickTo,
            amount: Text(
              converted,
              textAlign: TextAlign.right,
              style: AppTheme.outfit(
                TextStyle(
                  color: const Color(0xFF2E7D62),
                  fontSize: 21.sp,
                  fontWeight: FontWeight.w700,
                  height: 1,
                  letterSpacing: -0.3,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({
    required this.label,
    required this.currency,
    required this.onPickCurrency,
    required this.amount,
  });

  final String label;
  final _Currency currency;
  final VoidCallback onPickCurrency;
  final Widget amount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: onPickCurrency,
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _FlagCircle(countryCode: currency.countryCode, size: 34.r),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          currency.code,
                          style: AppTheme.outfit(
                            TextStyle(
                              color: const Color(0xFF1C3142),
                              fontSize: 12.5.sp,
                              fontWeight: FontWeight.w700,
                              height: 1,
                            ),
                          ),
                        ),
                        SizedBox(width: 2.w),
                        Icon(
                          Icons.expand_more_rounded,
                          size: 14.r,
                          color: const Color(0xFF9AAEBC),
                        ),
                      ],
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      label,
                      style: AppTheme.figtree(
                        TextStyle(
                          color: const Color(0xFF9AAEBC),
                          fontSize: 9.5.sp,
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(child: amount),
        ],
      ),
    );
  }
}

// ─── Swap button ──────────────────────────────────────────────────────────────

class _SwapButton extends StatefulWidget {
  const _SwapButton({required this.onTap});
  final VoidCallback onTap;

  @override
  State<_SwapButton> createState() => _SwapButtonState();
}

class _SwapButtonState extends State<_SwapButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 380),
  );

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _anim.forward(from: 0);
        widget.onTap();
      },
      child: AnimatedBuilder(
        animation: _anim,
        builder: (_, child) => Transform.rotate(
          angle: _anim.value * math.pi,
          child: child,
        ),
        child: Container(
          width: 44.r,
          height: 44.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF1C3142).withValues(alpha: 0.06),
                blurRadius: 12,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: CustomPaint(
            painter: _ClothButtonPainter(),
            child: Center(
              child: Icon(
                FluentIcons.arrow_swap_24_regular,
                size: 15.r,
                color: const Color(0xFF2A4A60),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ClothButtonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width / 2;

    // White fill
    canvas.drawCircle(
      Offset(cx, cy),
      r,
      Paint()..color = Colors.white,
    );

    // Dashed seam line through center (horizontal)
    final seamPaint = Paint()
      ..color = const Color(0xFFCDD9E4)
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round;
    const dashW = 3.5, gapW = 3.5;
    var x = 0.0;
    while (x < size.width) {
      final ex = (x + dashW).clamp(0.0, size.width);
      canvas.drawLine(Offset(x, cy), Offset(ex, cy), seamPaint);
      x += dashW + gapW;
    }

    // Dashed circular border (stitching)
    final stitchPaint = Paint()
      ..color = const Color(0xFFCDD9E4)
      ..strokeWidth = 1.1
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final borderPath = Path()
      ..addOval(Rect.fromCircle(center: Offset(cx, cy), radius: r - 1.0));
    const segLen = 3.5, segGap = 3.5;
    for (final m in borderPath.computeMetrics()) {
      var d = 0.0;
      while (d < m.length) {
        final end = (d + segLen).clamp(0.0, m.length);
        canvas.drawPath(m.extractPath(d, end), stitchPaint);
        d += segLen + segGap;
      }
    }
  }

  @override
  bool shouldRepaint(_ClothButtonPainter _) => false;
}

// ─── Live rates section ───────────────────────────────────────────────────────

class _LiveRatesSection extends StatelessWidget {
  const _LiveRatesSection();

  static const _pairs = <(String, String, double, double)>[
    ('USD', 'ETB', 125.50, 0.32),
    ('EUR', 'ETB', 138.20, -0.18),
    ('GBP', 'ETB', 161.75, 0.57),
    ('AED', 'ETB', 34.18, -0.09),
    ('CAD', 'ETB', 91.98, 0.14),
    ('SAR', 'ETB', 33.47, 0.22),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 2.w, bottom: 10.h),
          child: Text(
            'Live rates',
            style: AppTheme.outfit(
              TextStyle(
                color: const Color(0xFF1C3142),
                fontSize: 13.sp,
                fontWeight: FontWeight.w700,
                height: 1,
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
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: _pairs.length,
            separatorBuilder: (_, __) => const _RateDivider(),
            itemBuilder: (_, i) {
              final (from, to, rate, change) = _pairs[i];
              return _RateRow(from: from, to: to, rate: rate, change: change);
            },
          ),
        ),
      ],
    );
  }
}

class _RateDivider extends StatelessWidget {
  const _RateDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: const _DashedLine(color: Color(0xFFEAF0F5)),
    );
  }
}

class _RateRow extends StatelessWidget {
  const _RateRow({
    required this.from,
    required this.to,
    required this.rate,
    required this.change,
  });

  final String from, to;
  final double rate, change;

  @override
  Widget build(BuildContext context) {
    final isUp = change >= 0;
    final changeColor = isUp
        ? const Color(0xFF2E7D62)
        : const Color(0xFFAD4A4A);
    final fromC = _kCurrencies.firstWhere(
      (c) => c.code == from,
      orElse: () => _kCurrencies[0],
    );
    final toC = _kCurrencies.firstWhere(
      (c) => c.code == to,
      orElse: () => _kCurrencies[1],
    );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        children: [
          _FlagPair(fromCode: fromC.countryCode, toCode: toC.countryCode),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$from / $to',
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF1C3142),
                      fontSize: 11.5.sp,
                      fontWeight: FontWeight.w600,
                      height: 1,
                    ),
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  '1 $from = ${_fmtRate(rate)} $to',
                  style: AppTheme.figtree(
                    TextStyle(
                      color: const Color(0xFF9AAEBC),
                      fontSize: 9.5.sp,
                      fontWeight: FontWeight.w400,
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
                _fmtRate(rate),
                style: AppTheme.outfit(
                  TextStyle(
                    color: const Color(0xFF1C3142),
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    height: 1,
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isUp ? Icons.north_rounded : Icons.south_rounded,
                    size: 10.r,
                    color: changeColor,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    '${isUp ? '+' : ''}${change.toStringAsFixed(2)}%',
                    style: AppTheme.figtree(
                      TextStyle(
                        color: changeColor,
                        fontSize: 9.5.sp,
                        fontWeight: FontWeight.w600,
                        height: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Convert bottom bar ───────────────────────────────────────────────────────

class _ConvertBar extends StatelessWidget {
  const _ConvertBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16.w,
        12.h,
        16.w,
        MediaQuery.paddingOf(context).bottom + 12.h,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFFFBFCFD),
        border: Border(top: BorderSide(color: Color(0xFFEEF2F5))),
      ),
      child: SizedBox(
        height: 50.h,
        width: double.infinity,
        child: FilledButton(
          onPressed: () {},
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF1C3142),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999.r),
            ),
          ),
          child: Text(
            'Convert now',
            style: AppTheme.outfit(
              TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
                height: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Currency picker sheet ────────────────────────────────────────────────────

class _CurrencyPickerSheet extends StatelessWidget {
  const _CurrencyPickerSheet({required this.selected});

  final _Currency selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.paddingOf(context).bottom + 16.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 12.h),
          Container(
            width: 36.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: const Color(0xFFE2EAF0),
              borderRadius: BorderRadius.circular(999.r),
            ),
          ),
          SizedBox(height: 18.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              'Select currency',
              style: AppTheme.outfit(
                TextStyle(
                  color: const Color(0xFF1C3142),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
            ),
          ),
          SizedBox(height: 10.h),
          ..._kConverterCurrencies.map(
            (c) => _PickerRow(
              currency: c,
              isSelected: c.code == selected.code,
              onTap: () => Navigator.of(context).pop(c),
            ),
          ),
        ],
      ),
    );
  }
}

class _PickerRow extends StatelessWidget {
  const _PickerRow({
    required this.currency,
    required this.isSelected,
    required this.onTap,
  });

  final _Currency currency;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        child: Row(
          children: [
            _FlagCircle(countryCode: currency.countryCode, size: 38.r),
            SizedBox(width: 13.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currency.code,
                    style: AppTheme.outfit(
                      TextStyle(
                        color: const Color(0xFF1C3142),
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                        height: 1,
                      ),
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    currency.name,
                    style: AppTheme.figtree(
                      TextStyle(
                        color: const Color(0xFF8FA5B5),
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w400,
                        height: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle_rounded,
                size: 20.r,
                color: const Color(0xFF1C3142),
              ),
          ],
        ),
      ),
    );
  }
}

// ─── Flag widgets ─────────────────────────────────────────────────────────────

class _FlagCircle extends StatelessWidget {
  const _FlagCircle({required this.countryCode, required this.size});

  final String countryCode;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (countryCode == 'EU') {
      return SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: _EuFlagPainter()),
      );
    }
    return CountryFlag.fromCountryCode(
      countryCode,
      theme: ImageTheme(width: size, height: size, shape: const Circle()),
    );
  }
}

class _FlagPair extends StatelessWidget {
  const _FlagPair({required this.fromCode, required this.toCode});

  final String fromCode, toCode;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 54.r,
      height: 36.r,
      child: Stack(
        children: [
          Positioned(
            right: 0,
            child: _FlagCircle(countryCode: toCode, size: 34.r),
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
                child: _FlagCircle(countryCode: fromCode, size: 34.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EuFlagPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: radius)),
    );
    canvas.drawCircle(center, radius, Paint()..color = const Color(0xFF003399));
    final starPaint = Paint()
      ..color = const Color(0xFFFFCC00)
      ..style = PaintingStyle.fill;
    final ringRadius = radius * 0.59;
    final starOuter = radius * 0.175;
    final starInner = starOuter * 0.40;
    for (var i = 0; i < 12; i++) {
      final angle = (i * 30 - 90) * math.pi / 180;
      final sc = Offset(
        center.dx + ringRadius * math.cos(angle),
        center.dy + ringRadius * math.sin(angle),
      );
      _drawStar(canvas, sc, starOuter, starInner, starPaint);
    }
  }

  void _drawStar(
    Canvas canvas,
    Offset c,
    double outerR,
    double innerR,
    Paint p,
  ) {
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final angle = (i * 36 - 90) * math.pi / 180;
      final r = i.isEven ? outerR : innerR;
      if (i == 0) {
        path.moveTo(c.dx + r * math.cos(angle), c.dy + r * math.sin(angle));
      } else {
        path.lineTo(c.dx + r * math.cos(angle), c.dy + r * math.sin(angle));
      }
    }
    path.close();
    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(_EuFlagPainter _) => false;
}

// ─── Dashed divider ───────────────────────────────────────────────────────────

class _DashedLine extends StatelessWidget {
  const _DashedLine({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 1.h,
      width: double.infinity,
      child: CustomPaint(painter: _DashedPainter(color: color)),
    );
  }
}

class _DashedPainter extends CustomPainter {
  const _DashedPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;
    const dashWidth = 5.0, gapWidth = 5.0;
    var x = 0.0;
    while (x < size.width) {
      final end = (x + dashWidth).clamp(0.0, size.width);
      canvas.drawLine(Offset(x, 0), Offset(end, 0), paint);
      x += dashWidth + gapWidth;
    }
  }

  @override
  bool shouldRepaint(_DashedPainter old) => old.color != color;
}

// ─── Amount input formatter ───────────────────────────────────────────────────

class _AmountFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final raw = newValue.text.replaceAll(',', '');
    if (raw.isEmpty) return newValue.copyWith(text: '');

    final parts = raw.split('.');
    if (parts.length > 2) return oldValue;
    if (parts[0].length > 10) return oldValue;

    final intFormatted = _commas(parts[0]);
    final result = parts.length == 2
        ? '$intFormatted.${parts[1]}'
        : intFormatted;

    return newValue.copyWith(
      text: result,
      selection: TextSelection.collapsed(offset: result.length),
    );
  }

  String _commas(String s) {
    if (s.isEmpty) return s;
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}
