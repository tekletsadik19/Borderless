import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/wallet/domain/wallet_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WalletCardCarousel extends StatefulWidget {
  const WalletCardCarousel({
    required this.cards,
    required this.selectedIndex,
    required this.onCardChanged,
    super.key,
  });

  final List<WalletPaymentCard> cards;
  final int selectedIndex;
  final ValueChanged<int> onCardChanged;

  @override
  State<WalletCardCarousel> createState() => _WalletCardCarouselState();
}

class _WalletCardCarouselState extends State<WalletCardCarousel> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController(
      viewportFraction: 0.94,
      initialPage: widget.selectedIndex,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.cards.isEmpty) return const SizedBox.shrink();

    final isWide = MediaQuery.sizeOf(context).width >= 600;
    final cardHeight = isWide ? 280.0 : 210.h;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(18.w, 0, 18.w, 8.h),
          child: Row(
            children: [
              Text(
                'Cards',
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
                '${widget.cards.length} cards',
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
        SizedBox(
          height: cardHeight,
          child: PageView.builder(
            controller: _controller,
            clipBehavior: Clip.none,
            itemCount: widget.cards.length,
            onPageChanged: widget.onCardChanged,
            itemBuilder: (context, index) {
              final card = widget.cards[index];
              return AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  var scale = 1.0;
                  if (_controller.hasClients &&
                      _controller.position.haveDimensions) {
                    final page =
                        _controller.page ?? widget.selectedIndex.toDouble();
                    scale = (1 - (page - index).abs() * 0.045)
                        .clamp(0.94, 1.0)
                        .toDouble();
                  }
                  return Transform.scale(scale: scale, child: child);
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: _PaymentCardFace(card: card),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 8.h),
        _CardPager(
          count: widget.cards.length,
          activeIndex: widget.selectedIndex,
        ),
      ],
    );
  }
}

// ─── Card theme ───────────────────────────────

class _CardTheme {
  const _CardTheme({
    required this.gradient,
    required this.accent,
    required this.accentSoft,
    required this.text,
    required this.muted,
  });

  final List<Color> gradient;
  final Color accent;
  final Color accentSoft;
  final Color text;
  final Color muted;

  // Virtual card — dark navy deepening into city blue
  static const midnight = _CardTheme(
    gradient: [Color(0xFF07111F), Color(0xFF0D3060), Color(0xFF1A6BAD)],
    accent: Color(0xFF6CABDD),
    accentSoft: Color(0xFF2870B8),
    text: Color(0xFFFFFFFF),
    muted: Color(0xBFD8EBF8),
  );

  // Physical card — rich royal blue fading to city blue
  static const forest = _CardTheme(
    gradient: [Color(0xFF05090F), Color(0xFF0A2458), Color(0xFF1755A8)],
    accent: Color(0xFF6CABDD),
    accentSoft: Color(0xFF1A5499),
    text: Color(0xFFFFFFFF),
    muted: Color(0xBFD0E5F8),
  );
}

// ─── Card face ────────────────────────────────

class _PaymentCardFace extends StatelessWidget {
  const _PaymentCardFace({required this.card});

  final WalletPaymentCard card;

  @override
  Widget build(BuildContext context) {
    final isPhysical = card.type == WalletCardType.physical;
    final theme = isPhysical ? _CardTheme.forest : _CardTheme.midnight;

    return ClipRRect(
      borderRadius: BorderRadius.circular(22.r),
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: theme.gradient,
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: RepaintBoundary(
              child: CustomPaint(
                painter: isPhysical
                    ? _AxumPatternPainter(tileSize: Size(28.r, 34.r))
                    : _LalibelaPatternPainter(tileSize: Size(20.r, 20.r)),
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    theme.gradient.first.withValues(alpha: 0.62),
                    theme.gradient[1].withValues(alpha: 0.48),
                    theme.gradient.last.withValues(alpha: 0.70),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
                borderRadius: BorderRadius.circular(22.r),
              ),
            ),
          ),
          Positioned(
            top: 1.h,
            left: 0,
            right: 0,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withValues(alpha: 0),
                    theme.accent.withValues(alpha: 0.44),
                    Colors.white.withValues(alpha: 0),
                  ],
                ),
              ),
              child: SizedBox(height: 1.h),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(18.w, 15.h, 18.w, 15.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Borderless',
                            style: AppTheme.outfit(
                              TextStyle(
                                color: theme.text,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w700,
                                height: 1,
                              ),
                            ),
                          ),
                          SizedBox(height: 6.h),
                          _CardTypeTag(
                            label: isPhysical ? 'Physical' : 'Virtual',
                            color: theme.accent,
                          ),
                        ],
                      ),
                    ),
                    const _MastercardMark(),
                  ],
                ),
                const Spacer(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _CardChip(theme: theme),
                    const Spacer(),
                    _CardStatusPill(label: _statusLabel(card.status)),
                  ],
                ),
                SizedBox(height: 13.h),
                Text(
                  '**** **** **** ${card.lastFour}',
                  style: AppTheme.outfit(
                    TextStyle(
                      color: theme.text,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      height: 1,
                      letterSpacing: 2.1,
                    ),
                  ),
                ),
                SizedBox(height: 13.h),
                Row(
                  children: [
                    Expanded(
                      child: _CardMeta(
                        label: 'CARDHOLDER',
                        value: card.cardholderName,
                        theme: theme,
                      ),
                    ),
                    SizedBox(width: 14.w),
                    _CardMeta(
                      label: 'EXPIRES',
                      value: card.expiryLabel,
                      theme: theme,
                    ),
                    SizedBox(width: 14.w),
                    _CardMeta(
                      label: 'CURRENCY',
                      value: card.linkedCurrency.value,
                      theme: theme,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _statusLabel(WalletCardStatus status) {
    return switch (status) {
      WalletCardStatus.active => 'Active',
      WalletCardStatus.frozen => 'Frozen',
      WalletCardStatus.pendingActivation => 'Pending',
    };
  }
}

// ─── Card patterns ────────────────────────────

abstract class _CardPatternPainter extends CustomPainter {
  const _CardPatternPainter({required this.tileSize, required this.opacity});

  final Size tileSize;
  final double opacity;

  void paintTile(Canvas canvas, Size tileSize);

  Paint _paint(PaintingStyle style) {
    return Paint()
      ..color = Colors.white.withValues(alpha: opacity)
      ..style = style
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (tileSize.width <= 0 || tileSize.height <= 0) return;

    final cols = (size.width / tileSize.width).ceil() + 1;
    final rows = (size.height / tileSize.height).ceil() + 1;

    for (var row = 0; row < rows; row++) {
      for (var col = 0; col < cols; col++) {
        canvas.save();
        canvas.translate(col * tileSize.width, row * tileSize.height);
        paintTile(canvas, tileSize);
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CardPatternPainter oldDelegate) {
    return oldDelegate.tileSize != tileSize || oldDelegate.opacity != opacity;
  }
}

class _AxumPatternPainter extends _CardPatternPainter {
  const _AxumPatternPainter({required super.tileSize}) : super(opacity: 0.09);

  @override
  void paintTile(Canvas canvas, Size tileSize) {
    final fill = _paint(PaintingStyle.fill);
    final stroke = _paint(PaintingStyle.stroke);

    final tileW = tileSize.width;
    final tileH = tileSize.height;
    final scale = tileW / 28;
    final beamH = 4 * scale;
    final headRadius = 3.5 * scale;
    final windowInsetH = 5 * scale;
    final windowTop = beamH + 5 * scale;
    final windowBottom = tileH - beamH - 4 * scale;
    final windowCornerR = Radius.circular(2 * scale);

    canvas.drawRect(Rect.fromLTWH(0, 0, tileW, beamH), fill);
    canvas.drawRect(Rect.fromLTWH(0, tileH - beamH, tileW, beamH), fill);
    canvas.drawCircle(Offset(tileW / 2, beamH), headRadius, fill);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(
          windowInsetH,
          windowTop,
          tileW - windowInsetH,
          windowBottom,
        ),
        windowCornerR,
      ),
      stroke,
    );
  }
}

class _LalibelaPatternPainter extends _CardPatternPainter {
  const _LalibelaPatternPainter({required super.tileSize})
    : super(opacity: 0.22);

  @override
  void paintTile(Canvas canvas, Size tileSize) {
    final stroke = _paint(PaintingStyle.stroke)
      ..strokeWidth = tileSize.width * 0.045
      ..strokeJoin = StrokeJoin.round;

    final tileW = tileSize.width;
    final tileH = tileSize.height;
    final armW = tileW / 4;
    final a = (tileW - armW) / 2;
    final b = (tileW + armW) / 2;

    final path = Path()
      ..moveTo(a, 0)
      ..lineTo(b, 0)
      ..lineTo(b, a)
      ..lineTo(tileW, a)
      ..lineTo(tileW, b)
      ..lineTo(b, b)
      ..lineTo(b, tileH)
      ..lineTo(a, tileH)
      ..lineTo(a, b)
      ..lineTo(0, b)
      ..lineTo(0, a)
      ..lineTo(a, a)
      ..close();

    canvas.drawPath(path, stroke);
  }
}

// ─── Card type tag ────────────────────────────

class _CardTypeTag extends StatelessWidget {
  const _CardTypeTag({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.5.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(5.r),
        border: Border.all(color: color.withValues(alpha: 0.26), width: 0.5),
      ),
      child: Text(
        label.toUpperCase(),
        style: AppTheme.outfit(
          TextStyle(
            color: Colors.white.withValues(alpha: 0.88),
            fontSize: 8.sp,
            fontWeight: FontWeight.w700,
            height: 1,
            letterSpacing: 0.8,
          ),
        ),
      ),
    );
  }
}

// ─── Card meta field ──────────────────────────

class _CardMeta extends StatelessWidget {
  const _CardMeta({
    required this.label,
    required this.value,
    required this.theme,
  });

  final String label;
  final String value;
  final _CardTheme theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTheme.outfit(
            TextStyle(
              color: theme.muted.withValues(alpha: 0.70),
              fontSize: 7.sp,
              fontWeight: FontWeight.w600,
              height: 1,
              letterSpacing: 0.4,
            ),
          ),
        ),
        SizedBox(height: 3.h),
        Text(
          value,
          style: AppTheme.outfit(
            TextStyle(
              color: theme.text.withValues(alpha: 0.92),
              fontSize: 9.5.sp,
              fontWeight: FontWeight.w700,
              height: 1,
            ),
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

// ─── Mastercard mark ─────────────────────────

class _MastercardMark extends StatelessWidget {
  const _MastercardMark();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 46.w,
      height: 27.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 0,
            child: Container(
              width: 25.r,
              height: 25.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFEB001B).withValues(alpha: 0.86),
              ),
            ),
          ),
          Positioned(
            right: 0,
            child: Container(
              width: 25.r,
              height: 25.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFF79E1B).withValues(alpha: 0.86),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Chip and status ──────────────────────────

class _CardChip extends StatelessWidget {
  const _CardChip({required this.theme});

  final _CardTheme theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 31.w,
      height: 23.h,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(7.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 6.w,
            top: 0,
            bottom: 0,
            child: Container(
              width: 1,
              color: Colors.white.withValues(alpha: 0.28),
            ),
          ),
          Center(
            child: Container(
              width: 17.w,
              height: 1.2.h,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.30),
                borderRadius: BorderRadius.circular(999.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CardStatusPill extends StatelessWidget {
  const _CardStatusPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.12),
          width: 0.5,
        ),
      ),
      child: Text(
        label,
        style: AppTheme.outfit(
          TextStyle(
            color: Colors.white.withValues(alpha: 0.78),
            fontSize: 8.5.sp,
            fontWeight: FontWeight.w700,
            height: 1,
          ),
        ),
      ),
    );
  }
}

// ─── Page indicator ───────────────────────────

class _CardPager extends StatelessWidget {
  const _CardPager({required this.count, required this.activeIndex});

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            margin: EdgeInsets.symmetric(horizontal: 3.w),
            width: i == activeIndex ? 16.w : 5.r,
            height: 5.r,
            decoration: BoxDecoration(
              color: i == activeIndex
                  ? const Color(0xFF6CABDD)
                  : const Color(0xFFD6E1EA),
              borderRadius: BorderRadius.circular(999.r),
            ),
          ),
      ],
    );
  }
}
