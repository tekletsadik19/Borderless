import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const _fallbackPromos = <PromoCarouselItem>[
  PromoCarouselItem(
    title: 'Hold multiple currencies',
    subtitle: 'Keep USD, EUR, and GBP balances in one wallet — no hidden fees.',
    backgroundImage: AssetImage('assets/promos/promo_airport_lounge.jpg'),
    imageAlignment: Alignment.center,
    accentColor: Color(0xFF6CABDD),
  ),
  PromoCarouselItem(
    title: 'Exchange at live rates',
    subtitle:
        'See the exact rate, fee, and expiry before you confirm any conversion.',
    backgroundImage: AssetImage('assets/promos/promo-coffee.jpg'),
    imageAlignment: Alignment.center,
    accentColor: Color(0xFF8ED0B4),
  ),
  PromoCarouselItem(
    eyebrow: 'Limits',
    title: 'Unlock higher limits',
    subtitle:
        'Complete verification for larger transfers and full wallet access.',
    backgroundGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      stops: [0.0, 0.55, 1.0],
      colors: [Color(0xFF07131F), Color(0xFF123452), Color(0xFF2B7FC1)],
    ),
    accentColor: Color(0xFF6CABDD),
    showPattern: true,
    ctaLabel: 'Continue',
  ),
  PromoCarouselItem(
    eyebrow: 'FX reward',
    title: '10 ETB back on FX',
    subtitle: 'Convert USD to ETB and get the reward after settlement.',
    backgroundImage: AssetImage('assets/promos/promo-gift.jpg'),
    imageAlignment: Alignment.centerRight,
    accentColor: Color(0xFFE06C54),
    badgeNumber: '10',
    badgeUnit: 'ETB',
  ),
];

class PromoCarousel extends StatefulWidget {
  const PromoCarousel({this.items = _fallbackPromos, super.key});

  final List<PromoCarouselItem> items;

  @override
  State<PromoCarousel> createState() => _PromoCarouselState();
}

class _PromoCarouselState extends State<PromoCarousel> {
  late final PageController _controller;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: 0.97);
  }

  @override
  void didUpdateWidget(covariant PromoCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.items.isNotEmpty && _page >= widget.items.length) {
      _page = widget.items.length - 1;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.items;
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    final activeIndex = _page >= items.length ? items.length - 1 : _page;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 96.h,
          child: PageView.builder(
            controller: _controller,
            clipBehavior: Clip.none,
            itemCount: items.length,
            onPageChanged: (p) => setState(() => _page = p),
            itemBuilder: (context, i) {
              return AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  var scale = 1.0;
                  if (_controller.hasClients &&
                      _controller.position.haveDimensions) {
                    final delta = ((_controller.page ?? activeIndex) - i).abs();
                    scale = (1 - delta * 0.035).clamp(0.96, 1.0);
                  }

                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 2.w),
                    child: Transform.scale(
                      alignment: Alignment.center,
                      scale: scale,
                      child: child,
                    ),
                  );
                },
                child: _PromoCard(item: items[i]),
              );
            },
          ),
        ),
        SizedBox(height: 7.h),
        _PromoPager(
          count: items.length,
          activeIndex: activeIndex,
          activeColor: items[activeIndex].accentColor,
        ),
      ],
    );
  }
}

class _PromoCard extends StatelessWidget {
  const _PromoCard({required this.item});

  final PromoCarouselItem item;

  @override
  Widget build(BuildContext context) {
    final hasImage = item.backgroundImage != null;
    final hasDarkBg = hasImage || item.backgroundGradient != null;

    return Container(
      margin: EdgeInsets.zero,
      decoration: BoxDecoration(
        color: item.backgroundGradient == null ? item.backgroundColor : null,
        gradient: item.backgroundGradient,
        borderRadius: BorderRadius.circular(18.r),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (hasImage) ...[
            Positioned.fill(
              child: Image(
                image: item.backgroundImage!,
                fit: BoxFit.cover,
                alignment: item.imageAlignment,
              ),
            ),
            const _ImageReadabilityOverlay(),
          ],
          if (item.showPattern)
            Positioned.fill(
              child: CustomPaint(painter: _DiagonalStripesPainter()),
            ),
          Padding(
            padding: EdgeInsets.fromLTRB(14.w, 10.h, 11.w, 10.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: _PromoCopy(item: item, onImage: hasDarkBg),
                ),
                if (item.badgeNumber != null) ...[
                  SizedBox(width: 10.w),
                  _RewardBadge(
                    number: item.badgeNumber!,
                    unit: item.badgeUnit,
                    accentColor: item.accentColor,
                    onImage: hasDarkBg,
                  ),
                ],
                if (item.ctaLabel != null) ...[
                  SizedBox(width: 10.w),
                  _CtaButton(
                    label: item.ctaLabel!,
                    onTap: item.onCta,
                    accentColor: item.accentColor,
                    onImage: hasDarkBg,
                  ),
                ],
                if (item.onDismiss != null) ...[
                  SizedBox(width: 10.w),
                  _DismissButton(
                    onPressed: item.onDismiss!,
                    accentColor: item.accentColor,
                    onImage: hasImage,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PromoCopy extends StatelessWidget {
  const _PromoCopy({required this.item, required this.onImage});

  final PromoCarouselItem item;
  final bool onImage;

  @override
  Widget build(BuildContext context) {
    final titleColor = onImage ? Colors.white : const Color(0xFF1C3142);
    final subtitleColor = onImage
        ? Colors.white.withValues(alpha: 0.78)
        : const Color(0xFF5A7A90);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (item.eyebrow != null) ...[
          _PromoEyebrow(
            label: item.eyebrow!,
            accentColor: item.accentColor,
            onImage: onImage,
          ),
          SizedBox(height: 5.h),
        ],
        Text(
          item.title,
          style: AppTheme.outfit(
            TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              color: titleColor,
              height: 1.18,
            ),
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 3.h),
        Text(
          item.subtitle,
          style: AppTheme.outfit(
            TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w400,
              color: subtitleColor,
              height: 1.32,
            ),
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _DismissButton extends StatelessWidget {
  const _DismissButton({
    required this.onPressed,
    required this.accentColor,
    required this.onImage,
  });

  final VoidCallback onPressed;
  final Color accentColor;
  final bool onImage;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = onImage
        ? Colors.white.withValues(alpha: 0.18)
        : AppTheme.softSurface;
    final iconColor = onImage
        ? Colors.white.withValues(alpha: 0.86)
        : const Color(0xFF8FA5B5);

    return Semantics(
      button: true,
      label: 'Dismiss promotion',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: Container(
          width: 26.r,
          height: 26.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: backgroundColor,
            border: Border.all(color: accentColor.withValues(alpha: 0.20)),
          ),
          child: Icon(
            FluentIcons.dismiss_24_regular,
            size: 14.r,
            color: iconColor,
          ),
        ),
      ),
    );
  }
}

class _PromoEyebrow extends StatelessWidget {
  const _PromoEyebrow({
    required this.label,
    required this.accentColor,
    required this.onImage,
  });

  final String label;
  final Color accentColor;
  final bool onImage;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: onImage
            ? Colors.white.withValues(alpha: 0.13)
            : accentColor.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999.r),
        border: Border.all(
          color: onImage
              ? Colors.white.withValues(alpha: 0.13)
              : accentColor.withValues(alpha: 0.16),
        ),
      ),
      child: Text(
        label.toUpperCase(),
        style: AppTheme.outfit(
          TextStyle(
            fontSize: 8.2.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.7,
            color: onImage ? Colors.white : accentColor,
            height: 1,
          ),
        ),
      ),
    );
  }
}

class _RewardBadge extends StatelessWidget {
  const _RewardBadge({
    required this.number,
    required this.accentColor,
    required this.onImage,
    this.unit,
  });

  final String number;
  final String? unit;
  final Color accentColor;
  final bool onImage;

  @override
  Widget build(BuildContext context) {
    final foreground = onImage ? Colors.white : const Color(0xFF1C3142);
    final unitColor = onImage
        ? Colors.white.withValues(alpha: 0.70)
        : const Color(0xFF5A7A90);

    return Container(
      width: 54.r,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: onImage
            ? Colors.white.withValues(alpha: 0.14)
            : Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: onImage
              ? Colors.white.withValues(alpha: 0.16)
              : accentColor.withValues(alpha: 0.16),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            number,
            style: AppTheme.outfit(
              TextStyle(
                fontSize: 17.sp,
                fontWeight: FontWeight.w700,
                color: foreground,
                height: 1,
              ),
            ),
          ),
          if (unit != null) ...[
            SizedBox(height: 4.h),
            Text(
              unit!,
              style: AppTheme.outfit(
                TextStyle(
                  fontSize: 8.8.sp,
                  fontWeight: FontWeight.w500,
                  color: unitColor,
                  height: 1,
                ),
              ),
              maxLines: 1,
            ),
          ],
        ],
      ),
    );
  }
}

class _CtaButton extends StatelessWidget {
  const _CtaButton({
    required this.label,
    required this.accentColor,
    required this.onImage,
    this.onTap,
  });

  final String label;
  final Color accentColor;
  final bool onImage;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: accentColor,
          borderRadius: BorderRadius.circular(999.r),
        ),
        child: Text(
          label,
          style: AppTheme.outfit(
            TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              height: 1,
            ),
          ),
          maxLines: 1,
        ),
      ),
    );
  }
}

class _PromoPager extends StatelessWidget {
  const _PromoPager({
    required this.count,
    required this.activeIndex,
    required this.activeColor,
  });

  final int count;
  final int activeIndex;
  final Color activeColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (i) => AnimatedContainer(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          margin: EdgeInsets.symmetric(horizontal: 3.w),
          width: activeIndex == i ? 18.w : 5.w,
          height: 5.h,
          decoration: BoxDecoration(
            color: activeIndex == i
                ? activeColor
                : const Color(0xFFCBD5E1).withValues(alpha: 0.72),
            borderRadius: BorderRadius.circular(999.r),
          ),
        ),
      ),
    );
  }
}

class PromoCarouselItem {
  const PromoCarouselItem({
    required this.title,
    required this.subtitle,
    this.eyebrow,
    this.backgroundImage,
    this.imageAlignment = Alignment.center,
    this.backgroundGradient,
    this.accentColor = const Color(0xFF6CABDD),
    this.backgroundColor = const Color(0xDFFFFFFF),
    this.showPattern = false,
    this.onDismiss,
    this.ctaLabel,
    this.onCta,
    this.badgeNumber,
    this.badgeUnit,
  });

  final String title;
  final String subtitle;
  final String? eyebrow;
  final ImageProvider? backgroundImage;
  final Alignment imageAlignment;
  final LinearGradient? backgroundGradient;
  final Color accentColor;
  final Color backgroundColor;
  final bool showPattern;
  final VoidCallback? onDismiss;
  final String? ctaLabel;
  final VoidCallback? onCta;
  final String? badgeNumber;
  final String? badgeUnit;
}

class _DiagonalStripesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Concentric arcs from top-right corner
    final arcPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.09)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width * 1.08, -size.height * 0.4);
    for (var i = 0; i < 6; i++) {
      canvas.drawCircle(center, size.height * (0.65 + i * 0.42), arcPaint);
    }

    // Soft sky-blue radial glow top-right
    final glowPaint = Paint()
      ..shader =
          RadialGradient(
            colors: [
              const Color(0xFF5CB8E4).withValues(alpha: 0.22),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.88, size.height * 0.05),
              radius: size.height * 1.4,
            ),
          );
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), glowPaint);
  }

  @override
  bool shouldRepaint(_DiagonalStripesPainter old) => false;
}

class _ImageReadabilityOverlay extends StatelessWidget {
  const _ImageReadabilityOverlay();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              const Color(0xFF07131F).withValues(alpha: 0.78),
              const Color(0xFF07131F).withValues(alpha: 0.44),
              const Color(0xFF07131F).withValues(alpha: 0.12),
            ],
          ),
        ),
      ),
    );
  }
}
