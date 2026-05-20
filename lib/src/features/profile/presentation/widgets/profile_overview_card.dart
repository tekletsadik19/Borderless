import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileOverviewCard extends StatelessWidget {
  const ProfileOverviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(14.w, 14.h, 14.w, 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        children: [
          Row(
            children: [
              _OverviewStatus(
                icon: FluentIcons.shield_checkmark_24_regular,
                label: 'KYC',
                value: 'Approved',
                color: const Color(0xFF0F8F70),
              ),
              SizedBox(width: 10.w),
              _OverviewStatus(
                icon: FluentIcons.wallet_24_regular,
                label: 'Wallets',
                value: '2 active',
                color: const Color(0xFF2B7FC1),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Container(
            padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 12.h),
            decoration: BoxDecoration(
              color: AppTheme.softSurface,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              children: [
                Container(
                  width: 34.r,
                  height: 34.r,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(11.r),
                  ),
                  child: Icon(
                    FluentIcons.key_24_regular,
                    size: 17.r,
                    color: const Color(0xFF1C3142),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Account security',
                        style: AppTheme.outfit(
                          TextStyle(
                            color: const Color(0xFF1C3142),
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        'Passcode and biometrics enabled',
                        style: AppTheme.outfit(
                          TextStyle(
                            color: const Color(0xFF5A7A90),
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w500,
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
                  size: 18.r,
                  color: const Color(0xFF8FA5B5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OverviewStatus extends StatelessWidget {
  const _OverviewStatus({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            Container(
              width: 32.r,
              height: 32.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: 0.12),
              ),
              child: Icon(icon, size: 17.r, color: color),
            ),
            SizedBox(width: 9.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTheme.outfit(
                      TextStyle(
                        color: const Color(0xFF8FA5B5),
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    value,
                    style: AppTheme.outfit(
                      TextStyle(
                        color: const Color(0xFF1C3142),
                        fontSize: 12.5.sp,
                        fontWeight: FontWeight.w600,
                        height: 1,
                      ),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
