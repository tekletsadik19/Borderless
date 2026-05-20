import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActivityHeader extends StatelessWidget implements PreferredSizeWidget {
  const ActivityHeader({super.key});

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
        'Activity',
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
              tooltip: 'Documents',
              color: const Color(0xFF5A7A90),
              iconSize: 20.r,
              icon: const Icon(FluentIcons.document_search_24_regular),
              onPressed: () {},
            ),
          ),
        ),
      ],
    );
  }
}
