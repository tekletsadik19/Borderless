import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeQuickActions extends StatelessWidget {
  const HomeQuickActions({super.key});

  static const _actions = <_Action>[
    _Action('Earn', FluentIcons.add_24_regular),
    _Action('Redeem', FluentIcons.tag_24_regular),
    _Action('Perks', FluentIcons.diamond_24_regular),
    _Action('History', FluentIcons.history_24_regular),
    _Action('More', FluentIcons.more_circle_24_regular),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          for (var i = 0; i < _actions.length; i++) ...[
            if (i > 0) SizedBox(width: 8.w),
            _ActionPill(action: _actions[i]),
          ],
        ],
      ),
    );
  }
}

class _ActionPill extends StatelessWidget {
  const _ActionPill({required this.action});

  final _Action action;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999.r),
        color: Colors.white.withValues(alpha: 0.07),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            action.icon,
            size: 14.r,
            color: Colors.white.withValues(alpha: 0.8),
          ),
          SizedBox(width: 6.w),
          Text(
            action.label,
            style: AppTheme.outfit(
              TextStyle(
                color: Colors.white.withValues(alpha: 0.8),
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Action {
  const _Action(this.label, this.icon);

  final String label;
  final IconData icon;
}
