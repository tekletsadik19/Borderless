import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeTopBar extends StatelessWidget {
  const HomeTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // ── Greeting ───────────────────────────────
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Good evening,',
              style: AppTheme.figtree(
                TextStyle(
                  color: Colors.white.withValues(alpha: 0.45),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.1,
                ),
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Gebreyohannes',
              style: AppTheme.outfit(
                TextStyle(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  height: 1.15,
                  letterSpacing: -0.3,
                ),
              ),
            ),
          ],
        ),

        const Spacer(),

        // ── Right angle — notification ─────────────
        _TopBarIcon(icon: FluentIcons.alert_24_regular),

        SizedBox(width: 10.w),

        // ── Avatar ─────────────────────────────────
        Container(
          width: 42.r,
          height: 42.r,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF2B7FC1), Color(0xFF6CABDD)],
            ),
          ),
          child: Icon(
            FluentIcons.person_24_filled,
            color: Colors.white,
            size: 20.r,
          ),
        ),
      ],
    );
  }
}

class _TopBarIcon extends StatelessWidget {
  const _TopBarIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38.r,
      height: 38.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.07),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Icon(
        icon,
        size: 18.r,
        color: Colors.white.withValues(alpha: 0.80),
      ),
    );
  }
}
