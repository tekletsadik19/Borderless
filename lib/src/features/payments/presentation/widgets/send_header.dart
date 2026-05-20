import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';

class SendHeader extends StatelessWidget implements PreferredSizeWidget {
  const SendHeader({super.key});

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
        'Send',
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
        Padding(
          padding: EdgeInsets.only(right: 12.w),
          child: SizedBox(
            width: 44.r,
            height: 44.r,
            child: IconButton(
              tooltip: 'Recipients',
              onPressed: () {},
              icon: HugeIcon(
                icon: HugeIcons.strokeRoundedContactBook,
                color: const Color(0xFF5A7A90),
                size: 20.r,
                strokeWidth: 1.8,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
