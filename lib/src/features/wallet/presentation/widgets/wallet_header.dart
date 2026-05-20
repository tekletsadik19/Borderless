import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WalletHeader extends StatelessWidget implements PreferredSizeWidget {
  const WalletHeader({super.key});

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppTheme.pageBackground,
      toolbarHeight: preferredSize.height,
      titleSpacing: 20.w,
      title: Text(
        'Wallet',
        style: AppTheme.outfit(
          TextStyle(
            color: const Color(0xFF1C3142),
            fontSize: 19.sp,
            fontWeight: FontWeight.w600,
            height: 1,
          ),
        ),
      ),
      actions: [
        _HeaderAction(
          tooltip: 'Card settings',
          icon: FluentIcons.credit_card_toolbox_24_regular,
          onPressed: () {},
        ),
        SizedBox(width: 4.w),
        _HeaderAction(
          tooltip: 'Add card',
          icon: FluentIcons.add_circle_24_regular,
          onPressed: () {},
        ),
        SizedBox(width: 12.w),
      ],
    );
  }
}

class _HeaderAction extends StatelessWidget {
  const _HeaderAction({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 38.r,
      height: 38.r,
      child: IconButton(
        tooltip: tooltip,
        color: const Color(0xFF5A7A90),
        iconSize: 20.r,
        icon: Icon(icon),
        onPressed: onPressed,
      ),
    );
  }
}
