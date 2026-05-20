import 'dart:ui' show ImageFilter;

import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';

class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({
    required this.selectedIndex,
    required this.onSelected,
    super.key,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _items = [
    _HomeNavItem(
      label: 'Home',
      icon: HugeIcons.strokeRoundedHome01,
      activeIcon: HugeIcons.strokeRoundedHome09,
    ),
    _HomeNavItem(
      label: 'Wallet',
      icon: HugeIcons.strokeRoundedWallet01,
      activeIcon: HugeIcons.strokeRoundedWallet03,
    ),
    _HomeNavItem(
      label: 'Send',
      icon: HugeIcons.strokeRoundedSent,
      activeIcon: HugeIcons.strokeRoundedSent02,
    ),
    _HomeNavItem(
      label: 'Activity',
      icon: HugeIcons.strokeRoundedTransactionHistory,
      activeIcon: HugeIcons.strokeRoundedActivity03,
    ),
    _HomeNavItem(
      label: 'Profile',
      icon: HugeIcons.strokeRoundedUserCircle,
      activeIcon: HugeIcons.strokeRoundedUser,
    ),
  ];

  @override
  Widget build(BuildContext context) {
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
                height: 44.h,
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
    return LayoutBuilder(
      builder: (context, constraints) {
        final slotWidth = constraints.maxWidth / items.length;
        final left = slotWidth * selectedIndex;

        return AnimatedPositioned(
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
          left: left,
          top: 0,
          bottom: 0,
          width: slotWidth,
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
        );
      },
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
    const activeColor = Color(0xFF1C3142);
    const inactiveColor = Color(0xFF8FA5B5);

    return Semantics(
      button: true,
      selected: isSelected,
      label: item.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: SizedBox(
          height: 44.h,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeOutCubic,
                child: HugeIcon(
                  icon: isSelected ? item.activeIcon : item.icon,
                  key: ValueKey('${item.label}-$isSelected'),
                  size: isSelected ? 20.5.r : 19.r,
                  color: isSelected ? activeColor : inactiveColor,
                  strokeWidth: isSelected ? 2.05 : 1.75,
                ),
              ),
              SizedBox(height: 3.h),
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
  const _HomeNavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final List<List<dynamic>> icon;
  final List<List<dynamic>> activeIcon;
}
