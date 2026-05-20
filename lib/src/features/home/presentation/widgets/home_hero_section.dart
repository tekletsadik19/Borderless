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

    return HomeAuroraBackground(child: content);
  }
}

class HomeAuroraBackground extends StatefulWidget {
  const HomeAuroraBackground({
    required this.child,
    this.clipBehavior = Clip.hardEdge,
    super.key,
  });

  final Widget child;
  final Clip clipBehavior;

  @override
  State<HomeAuroraBackground> createState() => _HomeAuroraBackgroundState();
}

class _HomeAuroraBackgroundState extends State<HomeAuroraBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, child) {
        final t = _ctrl.value * 2 * math.pi;
        return Stack(
          clipBehavior: widget.clipBehavior,
          children: [
            // ── Base ──────────────────────────────────
            const Positioned.fill(child: ColoredBox(color: Color(0xFF0D1820))),

            // ── Dot-grid pattern ──────────────────────
            Positioned.fill(child: CustomPaint(painter: _DotGridPainter())),
            // Vignette to dissolve edges into base
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: 1.1,
                    colors: [
                      Colors.transparent,
                      const Color(0xFF2E4A5F).withValues(alpha: 0.35),
                    ],
                  ),
                ),
              ),
            ),

            // ── Aurora 1 — city blue, top-left ────────
            Positioned(
              top: -100 + math.sin(t) * 22,
              left: -80 + math.cos(t * 0.7) * 28,
              child: _GlowBlob(
                color: const Color(0xFF6CABDD),
                size: 360 + math.sin(t * 1.3) * 18,
                opacity: 0.88,
              ),
            ),

            // ── Aurora 2 — icy blue-white, centre ─────
            Positioned(
              top: 60 + math.sin(t * 0.75 + 1.5) * 24,
              left: 40 + math.cos(t * 0.55 + 2.5) * 30,
              child: _GlowBlob(
                color: const Color(0xFFB8DEFF),
                size: 300 + math.sin(t * 1.0 + 0.8) * 20,
                opacity: 0.32,
              ),
            ),

            // ── Aurora 3 — city blue, right ───────────
            Positioned(
              top: 40 + math.sin(t * 0.8 + 2.0) * 20,
              right: -100 + math.cos(t * 0.6 + 1.0) * 24,
              child: _GlowBlob(
                color: const Color(0xFF6CABDD),
                size: 400 + math.sin(t * 0.9 + 1.5) * 22,
                opacity: 0.78,
              ),
            ),

            // ── Aurora 4 — icy blue-white, bottom-right
            Positioned(
              bottom: -40 + math.sin(t * 1.1 + 4.0) * 16,
              right: -20 + math.cos(t * 0.9 + 1.8) * 18,
              child: _GlowBlob(
                color: const Color(0xFFB8DEFF),
                size: 230 + math.sin(t * 1.4 + 3.0) * 12,
                opacity: 0.26,
              ),
            ),

            // ── Aurora 5 — city blue, bottom-left ─────
            Positioned(
              bottom: -60 + math.sin(t * 1.1 + 4.0) * 16,
              left: 20 + math.cos(t * 0.8 + 3.0) * 20,
              child: _GlowBlob(
                color: const Color(0xFF6CABDD),
                size: 280 + math.sin(t * 1.2 + 2.0) * 14,
                opacity: 0.70,
              ),
            ),

            // ── Content ───────────────────────────────
            child!,
          ],
        );
      },
      child: widget.child,
    );
  }
}

// ─── Dot-grid pattern ─────────────────────────

class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 22.0;
    const radius = 1.0;
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;

    for (var x = spacing / 2; x < size.width; x += spacing) {
      for (var y = spacing / 2; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DotGridPainter old) => false;
}

// ─── Aurora glow helper ───────────────────────

class _GlowBlob extends StatelessWidget {
  const _GlowBlob({
    required this.color,
    required this.size,
    required this.opacity,
  });

  final Color color;
  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color.withValues(alpha: opacity),
              color.withValues(alpha: 0.0),
            ],
          ),
        ),
      ),
    );
  }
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
