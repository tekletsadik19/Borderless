import 'dart:math' as math;

import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/home/presentation/widgets/home_quick_actions.dart';
import 'package:borderless/src/features/home/presentation/widgets/home_top_bar.dart';
import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeHeroSection extends StatelessWidget {
  const HomeHeroSection({this.includeBackground = true, super.key});

  final bool includeBackground;

  @override
  Widget build(BuildContext context) {
    final content = SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(22.w, 12.h, 22.w, 28.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HomeTopBar(),
            SizedBox(height: 20.h),
            const _BalanceSection(),
            SizedBox(height: 20.h),
            const HomeQuickActions(),
          ],
        ),
      ),
    );

    if (!includeBackground) {
      return content;
    }

    return HomePremiumBackground(child: content);
  }
}

class HomePremiumBackground extends StatelessWidget {
  const HomePremiumBackground({
    required this.child,
    this.clipBehavior = Clip.hardEdge,
    super.key,
  });

  final Widget child;
  final Clip clipBehavior;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: clipBehavior,
      children: [
        // ── Base gradient ─────────────────────────
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0E1B2A),
                  Color(0xFF091420),
                  Color(0xFF0C1824),
                ],
                stops: [0.0, 0.55, 1.0],
              ),
            ),
          ),
        ),

        // ── Globe wireframe ───────────────────────
        const Positioned.fill(
          child: CustomPaint(painter: _GlobeWireframePainter()),
        ),

        // ── Grain texture ─────────────────────────
        const Positioned.fill(
          child: CustomPaint(painter: _GrainNoisePainter()),
        ),

        // ── Accent glow — top-left ────────────────
        Positioned(
          top: -140,
          left: -100,
          child: IgnorePointer(
            child: Container(
              width: 420,
              height: 420,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF2E6FC0).withValues(alpha: 0.14),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),

        // ── Bottom edge fade ──────────────────────
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: IgnorePointer(
            child: Container(
              height: 56,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    const Color(0xFF091420).withValues(alpha: 0.5),
                  ],
                ),
              ),
            ),
          ),
        ),

        // ── Bottom accent line ────────────────────
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: IgnorePointer(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    const Color(0xFF6CABDD).withValues(alpha: 0.25),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),

        // ── Content ───────────────────────────────
        child,
      ],
    );
  }
}

class HomeAuroraBackground extends StatelessWidget {
  const HomeAuroraBackground({
    required this.child,
    this.clipBehavior = Clip.hardEdge,
    super.key,
  });

  final Widget child;
  final Clip clipBehavior;

  @override
  Widget build(BuildContext context) {
    return HomePremiumBackground(clipBehavior: clipBehavior, child: child);
  }
}

// ─── Globe wireframe ──────────────────────────

class _GlobeWireframePainter extends CustomPainter {
  const _GlobeWireframePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.055)
      ..strokeWidth = 0.7
      ..style = PaintingStyle.stroke;

    final cx = size.width * 0.85;
    final cy = size.height * 0.38;
    const R = 185.0;

    canvas.save();
    canvas.clipRect(Offset.zero & size);

    canvas.drawCircle(Offset(cx, cy), R, paint);

    // Latitude lines
    for (final latDeg in [-60.0, -30.0, 0.0, 30.0, 60.0]) {
      final phi = latDeg * math.pi / 180;
      final latY = cy + R * math.sin(phi);
      final latRx = R * math.cos(phi);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(cx, latY),
          width: latRx * 2,
          height: latRx * 0.3,
        ),
        paint,
      );
    }

    // Longitude lines
    for (var lonDeg = 30.0; lonDeg < 180; lonDeg += 30) {
      final semiH = R * math.sin(lonDeg * math.pi / 180);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(cx, cy),
          width: semiH * 2,
          height: R * 2,
        ),
        paint,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_GlobeWireframePainter old) => false;
}

// ─── Grain noise texture ──────────────────────

class _GrainNoisePainter extends CustomPainter {
  const _GrainNoisePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rng = math.Random(42);
    final paint = Paint()..style = PaintingStyle.fill;
    for (var i = 0; i < 6000; i++) {
      final x = rng.nextDouble() * size.width;
      final y = rng.nextDouble() * size.height;
      paint.color = Colors.white.withValues(alpha: rng.nextDouble() * 0.05);
      canvas.drawRect(Rect.fromLTWH(x, y, 1.0, 1.0), paint);
    }
  }

  @override
  bool shouldRepaint(_GrainNoisePainter old) => false;
}

// ─── Balance section ──────────────────────────

class _BalanceSection extends StatefulWidget {
  const _BalanceSection();

  @override
  State<_BalanceSection> createState() => _BalanceSectionState();
}

class _BalanceSectionState extends State<_BalanceSection> {
  static const _wallets = [
    _Wallet(
      currency: 'USD',
      symbol: '\$',
      amount: '198',
      cents: '.00',
      countryCode: 'US',
      name: 'US Dollar',
    ),
    _Wallet(
      currency: 'ETB',
      symbol: 'ብር',
      amount: '27,450',
      cents: '.00',
      countryCode: 'ET',
      name: 'Ethiopian Birr',
    ),
  ];

  final _pageCtrl = PageController();
  int _page = 0;

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  void _selectWallet(int i) {
    setState(() => _page = i);
    _pageCtrl.animateToPage(
      i,
      duration: const Duration(milliseconds: 340),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Label ───────────────────────────────────
        Text(
          'TOTAL BALANCE',
          style: AppTheme.outfit(
            TextStyle(
              color: Colors.white.withValues(alpha: 0.38),
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.8,
            ),
          ),
        ),

        SizedBox(height: 6.h),

        // ── Balance + vertical chips ─────────────────
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Balance (swipeable)
            Expanded(
              child: SizedBox(
                height: 54.h,
                child: PageView.builder(
                  controller: _pageCtrl,
                  itemCount: _wallets.length,
                  onPageChanged: (p) => setState(() => _page = p),
                  itemBuilder: (_, i) => _WalletAmount(wallet: _wallets[i]),
                ),
              ),
            ),

            // Single container with dashed divider
            Container(
              width: 112.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                color: Colors.white.withValues(alpha: 0.07),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _WalletChipItem(
                    wallet: _wallets[0],
                    active: _page == 0,
                    isTop: true,
                    onTap: () => _selectWallet(0),
                    flagBuilder: _circularFlag,
                  ),
                  // Dashed divider
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: CustomPaint(
                      size: Size(double.infinity, 1),
                      painter: _DashedLinePainter(
                        color: Colors.white.withValues(alpha: 0.15),
                      ),
                    ),
                  ),
                  _WalletChipItem(
                    wallet: _wallets[1],
                    active: _page == 1,
                    isTop: false,
                    onTap: () => _selectWallet(1),
                    flagBuilder: _circularFlag,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  // EU isn't in the package's country-code map; render a styled fallback.
  Widget _circularFlag(String countryCode, double size) {
    if (countryCode == 'EU') {
      return Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFF003399),
        ),
        child: Center(
          child: Text(
            '★',
            style: TextStyle(
              color: const Color(0xFFFFCC00),
              fontSize: size * 0.48,
              height: 1,
            ),
          ),
        ),
      );
    }
    return CountryFlag.fromCountryCode(
      countryCode,
      theme: ImageTheme(width: size, height: size, shape: const Circle()),
    );
  }
}

class _WalletChipItem extends StatelessWidget {
  const _WalletChipItem({
    required this.wallet,
    required this.active,
    required this.isTop,
    required this.onTap,
    required this.flagBuilder,
  });

  final _Wallet wallet;
  final bool active;
  final bool isTop;
  final VoidCallback onTap;
  final Widget Function(String, double) flagBuilder;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.vertical(
            top: isTop ? Radius.circular(16.r) : Radius.zero,
            bottom: isTop ? Radius.zero : Radius.circular(16.r),
          ),
          color: active
              ? const Color(0xFF6CABDD).withValues(alpha: 0.14)
              : Colors.transparent,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            flagBuilder(wallet.countryCode, 22.r),
            SizedBox(width: 8.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    wallet.currency,
                    style: AppTheme.outfit(
                      TextStyle(
                        color: active
                            ? const Color(0xFF6CABDD)
                            : Colors.white.withValues(alpha: 0.75),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4,
                        height: 1,
                      ),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    wallet.name,
                    style: AppTheme.figtree(
                      TextStyle(
                        color: Colors.white.withValues(alpha: 0.35),
                        fontSize: 9.sp,
                        height: 1,
                      ),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  const _DashedLinePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    const dashWidth = 4.0;
    const dashSpace = 4.0;
    var x = 0.0;
    while (x < size.width) {
      canvas.drawLine(Offset(x, 0), Offset(x + dashWidth, 0), paint);
      x += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(_DashedLinePainter old) => old.color != color;
}

class _WalletAmount extends StatelessWidget {
  const _WalletAmount({required this.wallet});

  final _Wallet wallet;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 7.h),
            child: Text(
              wallet.symbol,
              style: AppTheme.outfit(
                TextStyle(
                  color: Colors.white.withValues(alpha: 0.55),
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  height: 1.0,
                ),
              ),
            ),
          ),
          SizedBox(width: 3.w),
          Text(
            wallet.amount,
            style: AppTheme.outfit(
              TextStyle(
                color: Colors.white,
                fontSize: 48.sp,
                fontWeight: FontWeight.w700,
                height: 1.0,
                letterSpacing: -1.5,
              ),
            ),
          ),
          SizedBox(width: 3.w),
          Padding(
            padding: EdgeInsets.only(top: 10.h),
            child: Text(
              wallet.cents,
              style: AppTheme.outfit(
                TextStyle(
                  color: Colors.white.withValues(alpha: 0.3),
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Wallet {
  const _Wallet({
    required this.currency,
    required this.symbol,
    required this.amount,
    required this.cents,
    required this.countryCode,
    required this.name,
  });

  final String currency;
  final String symbol;
  final String amount;
  final String cents;
  final String countryCode;
  final String name;
}
