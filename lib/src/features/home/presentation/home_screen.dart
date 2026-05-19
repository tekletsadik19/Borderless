import 'dart:ui' show ImageFilter;

import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const screenKey = ValueKey('home-screen');

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var _selectedIndex = 0;

  static const _items = [
    _HomeNavItem(
      label: 'Home',
      icon: FluentIcons.home_24_regular,
      activeIcon: FluentIcons.home_24_filled,
    ),
    _HomeNavItem(
      label: 'Wallet',
      icon: FluentIcons.wallet_24_regular,
      activeIcon: FluentIcons.wallet_24_filled,
    ),
    _HomeNavItem(
      label: 'Send',
      icon: FluentIcons.send_24_regular,
      activeIcon: FluentIcons.send_24_filled,
    ),
    _HomeNavItem(
      label: 'Activity',
      icon: FluentIcons.history_24_regular,
      activeIcon: FluentIcons.history_24_filled,
    ),
    _HomeNavItem(
      label: 'Profile',
      icon: FluentIcons.person_24_regular,
      activeIcon: FluentIcons.person_24_filled,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: HomeScreen.screenKey,
      extendBody: true,
      backgroundColor: const Color(0xFFF5F8FA),
      body: Stack(
        children: [
          const Positioned.fill(child: _HomeBackground()),
          Positioned.fill(
            child: IndexedStack(
              index: _selectedIndex,
              children: const [
                SizedBox.expand(),
                SizedBox.expand(),
                SizedBox.expand(),
                SizedBox.expand(),
                SizedBox.expand(),
              ],
            ),
          ),
          Positioned(
            left: 18.w,
            right: 18.w,
            bottom: 3.h,
            child: SafeArea(
              top: false,
              child: _BottomNavBar(
                items: _items,
                selectedIndex: _selectedIndex,
                onSelected: (index) {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeBackground extends StatelessWidget {
  const _HomeBackground();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF8FBFC), Color(0xFFEAF2F7), Color(0xFFF7FAFC)],
        ),
      ),
      child: const SizedBox.expand(),
    );
  }
}

// Frosted capsule — ultraThinMaterial + white 76% overlay, matching LiquidTabBar.
class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar({
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<_HomeNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0E2638).withValues(alpha:0.045),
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
            color: Colors.white.withValues(alpha:0.76),
            child: Padding(
              padding: EdgeInsets.all(6.r),
              child: SizedBox(
                height: 44.h,
                child: Stack(
                  children: [
                    _SlidingActivePill(
                      items: items,
                      selectedIndex: selectedIndex,
                    ),
                    Row(
                      children: [
                        for (var i = 0; i < items.length; i++)
                          Expanded(
                            child: _BottomNavItem(
                              item: items[i],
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

// White 86% opacity capsule that slides between tabs — mirrors matchedGeometryEffect.
class _SlidingActivePill extends StatelessWidget {
  const _SlidingActivePill({
    required this.items,
    required this.selectedIndex,
  });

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
                color: Colors.white.withValues(alpha:0.86),
                borderRadius: BorderRadius.circular(999.r),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0E2638).withValues(alpha:0.08),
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
                child: Icon(
                  isSelected ? item.activeIcon : item.icon,
                  key: ValueKey(isSelected),
                  size: 20.r,
                  color: isSelected ? activeColor : inactiveColor,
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
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.w500,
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
  final IconData icon;
  final IconData activeIcon;
}
