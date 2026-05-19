import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const _fallbackPromos = <PromoCarouselItem>[
  PromoCarouselItem(
    title: 'A new look for your wallet',
    subtitle: 'Unlock the Retro virtual card collection for 1,000 points',
    accentColor: Color(0xFF6CABDD),
  ),
  PromoCarouselItem(
    title: 'Earn miles on every purchase',
    subtitle: 'Book flights and hotels using your Borderless points',
    accentColor: Color(0xFF6CABDD),
  ),
  PromoCarouselItem(
    title: 'Refer a friend',
    subtitle: 'Get 500 bonus points for every successful referral',
    accentColor: Color(0xFFB8DEFF),
  ),
  PromoCarouselItem(
    title: 'Exclusive lounges await',
    subtitle: 'Access 1,300+ airport lounges worldwide with your plan',
    accentColor: Color(0xFF6CABDD),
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
    return Container(
      margin: EdgeInsets.zero,
      decoration: BoxDecoration(
        color: item.backgroundColor,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.24),
          width: 1,
        ),
        image: item.backgroundImage == null
            ? null
            : DecorationImage(
                image: item.backgroundImage!,
                fit: BoxFit.cover,
                alignment: item.imageAlignment,
              ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (item.backgroundImage != null) const _ImageReadabilityOverlay(),
          Padding(
            padding: EdgeInsets.fromLTRB(14.w, 11.h, 11.w, 11.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _PromoCopy(
                    item: item,
                    onImage: item.backgroundImage != null,
                  ),
                ),
                if (item.onDismiss != null) ...[
                  SizedBox(width: 10.w),
                  _DismissButton(
                    onPressed: item.onDismiss!,
                    accentColor: item.accentColor,
                    onImage: item.backgroundImage != null,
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
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          item.title,
          style: AppTheme.figtree(
            TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
              color: titleColor,
              height: 1.16,
            ),
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 4.h),
        Text(
          item.subtitle,
          style: AppTheme.figtree(
            TextStyle(
              fontSize: 10.5.sp,
              fontWeight: FontWeight.w500,
              color: subtitleColor,
              height: 1.34,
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
        : const Color(0xFFF2F4F7);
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
    this.backgroundImage,
    this.imageAlignment = Alignment.center,
    this.accentColor = const Color(0xFF6CABDD),
    this.backgroundColor = const Color(0xDFFFFFFF),
    this.onDismiss,
  });

  final String title;
  final String subtitle;
  final ImageProvider? backgroundImage;
  final Alignment imageAlignment;
  final Color accentColor;
  final Color backgroundColor;
  final VoidCallback? onDismiss;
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
