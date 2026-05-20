import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActivitySummaryStrip extends StatelessWidget {
  const ActivitySummaryStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(6.r),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(22.r),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(7.w, 5.h, 7.w, 8.h),
            child: Row(
              children: [
                Text(
                  'This month',
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF1C3142),
                      fontSize: 11.5.sp,
                      fontWeight: FontWeight.w600,
                      height: 1,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  'Income / expense',
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF7E97A9),
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              Expanded(
                child: _SummaryMetric(
                  label: 'Money in',
                  value: '+1,550 USD',
                  icon: FluentIcons.arrow_download_24_regular,
                  color: const Color(0xFF2E7D62),
                ),
              ),
              SizedBox(width: 5.w),
              Expanded(
                child: _SummaryMetric(
                  label: 'Money out',
                  value: '-400 USD',
                  icon: FluentIcons.arrow_upload_24_regular,
                  color: const Color(0xFFAD4A4A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.055),
        borderRadius: BorderRadius.circular(17.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 26.r,
                height: 26.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color.withValues(alpha: 0.12),
                ),
                child: Icon(icon, size: 14.r, color: color),
              ),
              SizedBox(width: 7.w),
              Expanded(
                child: Text(
                  label,
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF7E97A9),
                      fontSize: 9.6.sp,
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          SizedBox(
            width: double.infinity,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: AppTheme.outfit(
                  TextStyle(
                    color: const Color(0xFF1C3142),
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    height: 1,
                  ),
                ),
                maxLines: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
