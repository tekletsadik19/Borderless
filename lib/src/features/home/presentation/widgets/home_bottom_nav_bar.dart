import 'dart:ui' show ImageFilter;

import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({
    required this.selectedIndex,
    required this.onSelected,
    super.key,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _items = [
    _HomeNavItem(label: 'Home', icon: Iconsax.home),
    _HomeNavItem(label: 'Wallet', icon: Iconsax.wallet),
    _HomeNavItem(label: 'Payment', icon: Iconsax.arrow_swap),
    _HomeNavItem(label: 'Activity', icon: Iconsax.receipt_item),
    _HomeNavItem(label: 'Profile', icon: Iconsax.profile_circle),
  ];

  @override
  Widget build(BuildContext context) {
    final navHeight = 44.h.clamp(40.0, 46.0).toDouble();

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0E2638).withValues(alpha: 0.045),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(999.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: ColoredBox(
            color: Colors.white.withValues(alpha: 0.76),
            child: Padding(
              padding: EdgeInsets.all(6.r),
              child: SizedBox(
                height: navHeight,
                child: Stack(
                  children: [
                    _SlidingActivePill(
                      items: _items,
                      selectedIndex: selectedIndex,
                    ),
                    Row(
                      children: [
                        for (var i = 0; i < _items.length; i++)
                          Expanded(
                            child: _BottomNavItem(
                              item: _items[i],
                              isSelected: i == selectedIndex,
                              onPressed: () => onSelected(i),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SlidingActivePill extends StatelessWidget {
  const _SlidingActivePill({required this.items, required this.selectedIndex});

  final List<_HomeNavItem> items;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: selectedIndex.toDouble()),
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
        builder: (context, value, _) {
          final fraction = 1.0 / items.length;
          return Align(
            alignment: Alignment(
              -1.0 + 2.0 * (value + 0.5) / items.length,
              0.0,
            ),
            child: FractionallySizedBox(
              widthFactor: fraction,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 2.w),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.86),
                    borderRadius: BorderRadius.circular(999.r),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF0E2638).withValues(alpha: 0.08),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({
    required this.item,
    required this.isSelected,
    required this.onPressed,
  });

  final _HomeNavItem item;
  final bool isSelected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    const activeColor = Color(0xFF6CABDD);
    const inactiveColor = Color(0xFF8FA5B5);
    final itemHeight = 44.h.clamp(40.0, 46.0).toDouble();

    return Semantics(
      button: true,
      selected: isSelected,
      label: item.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: SizedBox(
          height: itemHeight,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeOutCubic,
                child: Icon(
                  item.icon,
                  key: ValueKey(item.label),
                  size: isSelected ? 20.5.r : 19.r,
                  color: isSelected ? activeColor : inactiveColor,
                ),
              ),
              SizedBox(height: 1.5.h),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                style: AppTheme.outfit(
                  TextStyle(
                    color: isSelected ? activeColor : inactiveColor,
                    fontSize: 9.5.sp,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    height: 1,
                    letterSpacing: 0,
                  ),
                ),
                child: Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeNavItem {
  const _HomeNavItem({required this.label, required this.icon});

  final String label;
  final IconData icon;
}
