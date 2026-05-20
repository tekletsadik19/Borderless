import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/home/presentation/widgets/home_hero_section.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileAuroraHeader extends StatelessWidget {
  const ProfileAuroraHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return HomeAuroraBackground(
      child: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 28.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Profile',
                        style: AppTheme.outfit(
                          TextStyle(
                            color: Colors.white,
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w600,
                            height: 1.1,
                          ),
                        ),
                      ),
                      const Spacer(),
                      _HeaderIconButton(icon: FluentIcons.settings_24_regular),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const _AuroraAvatar(),
                      SizedBox(width: 14.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Gebre Yohannes',
                              style: AppTheme.outfit(
                                TextStyle(
                                  color: Colors.white,
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.w600,
                                  height: 1.05,
                                ),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 7.h),
                            Row(children: [const _VerifiedBadge()]),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    children: const [
                      Expanded(
                        child: _HeaderFact(label: 'Account', value: 'Personal'),
                      ),
                      Expanded(
                        child: _HeaderFact(
                          label: 'Currency',
                          value: 'USD + ETB',
                        ),
                      ),
                      Expanded(
                        child: _HeaderFact(
                          label: 'Customer ID',
                          value: 'B-2841',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AuroraAvatar extends StatelessWidget {
  const _AuroraAvatar();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 82.r,
      height: 82.r,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFEAF6FF),
                    Color(0xFF8DC7F3),
                    Color(0xFF254C69),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.14),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.all(3.r),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFF7FBFF),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.75),
                    width: 1.2,
                  ),
                ),
                child: Center(
                  child: Text(
                    'GY',
                    style: AppTheme.outfit(
                      TextStyle(
                        color: const Color(0xFF1C3142),
                        fontSize: 25.sp,
                        fontWeight: FontWeight.w600,
                        height: 1,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: 1.r,
            bottom: 1.r,
            child: Container(
              width: 24.r,
              height: 24.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(
                  color: const Color(0xFF6CABDD).withValues(alpha: 0.22),
                ),
              ),
              child: Icon(
                FluentIcons.shield_checkmark_24_filled,
                size: 14.r,
                color: const Color(0xFF2B7FC1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VerifiedBadge extends StatelessWidget {
  const _VerifiedBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(999.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            FluentIcons.checkmark_circle_24_filled,
            size: 13.r,
            color: const Color(0xFFB8DEFF),
          ),
          SizedBox(width: 4.w),
          Text(
            'ID verified',
            style: AppTheme.outfit(
              TextStyle(
                color: Colors.white,
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderFact extends StatelessWidget {
  const _HeaderFact({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 8.w),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTheme.outfit(
              TextStyle(
                color: Colors.white.withValues(alpha: 0.45),
                fontSize: 9.5.sp,
                fontWeight: FontWeight.w500,
                height: 1,
              ),
            ),
          ),
          SizedBox(height: 5.h),
          Text(
            value,
            style: AppTheme.outfit(
              TextStyle(
                color: Colors.white,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                height: 1,
              ),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38.r,
      height: 38.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.08),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
      ),
      child: Icon(icon, size: 18.r, color: Colors.white.withValues(alpha: 0.8)),
    );
  }
}
