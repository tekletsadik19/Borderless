import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileMenuSection extends StatelessWidget {
  const ProfileMenuSection({required this.items, super.key});

  final List<ProfileMenuItemData> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        children: [
          SizedBox(height: 6.h),
          for (var i = 0; i < items.length; i++) ...[
            _ProfileMenuRow(item: items[i]),
            if (i != items.length - 1)
              Padding(
                padding: EdgeInsets.only(left: 62.w, right: 14.w),
                child: const _MenuDivider(),
              ),
          ],
          SizedBox(height: 6.h),
        ],
      ),
    );
  }
}

class ProfileMenuItemData {
  const ProfileMenuItemData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    this.isDestructive = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final bool isDestructive;
}

class _ProfileMenuRow extends StatelessWidget {
  const _ProfileMenuRow({required this.item});

  final ProfileMenuItemData item;

  @override
  Widget build(BuildContext context) {
    final titleColor = item.isDestructive
        ? const Color(0xFFD04444)
        : const Color(0xFF1C3142);

    return Padding(
      padding: EdgeInsets.fromLTRB(14.w, 9.h, 12.w, 9.h),
      child: Row(
        children: [
          Container(
            width: 38.r,
            height: 38.r,
            decoration: BoxDecoration(
              color: item.color.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(13.r),
            ),
            child: Icon(item.icon, size: 18.r, color: item.color),
          ),
          SizedBox(width: 11.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: AppTheme.outfit(
                    TextStyle(
                      color: titleColor,
                      fontSize: 13.5.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.1,
                    ),
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  item.subtitle,
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF8FA5B5),
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w400,
                      height: 1.1,
                    ),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Icon(
            FluentIcons.chevron_right_24_regular,
            size: 17.r,
            color: const Color(0xFFB1C0CA),
          ),
        ],
      ),
    );
  }
}

class _MenuDivider extends StatelessWidget {
  const _MenuDivider();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _BrokenDividerPainter(),
      child: SizedBox(height: 1.h, width: double.infinity),
    );
  }
}

class _BrokenDividerPainter extends CustomPainter {
  const _BrokenDividerPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE1E8EF)
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;

    const dashWidth = 5.0;
    const gapWidth = 5.0;
    var x = 0.0;

    while (x < size.width) {
      final end = (x + dashWidth).clamp(0.0, size.width);
      canvas.drawLine(Offset(x, 0), Offset(end, 0), paint);
      x += dashWidth + gapWidth;
    }
  }

  @override
  bool shouldRepaint(covariant _BrokenDividerPainter oldDelegate) => false;
}
