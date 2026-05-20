import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum AppActionButtonVariant { primary, secondary, surface }

class AppActionButton extends StatelessWidget {
  const AppActionButton({
    required this.label,
    required this.onPressed,
    this.variant = AppActionButtonVariant.primary,
    super.key,
  });

  const AppActionButton.primary({
    required this.label,
    required this.onPressed,
    super.key,
  }) : variant = AppActionButtonVariant.primary;

  const AppActionButton.secondary({
    required this.label,
    required this.onPressed,
    super.key,
  }) : variant = AppActionButtonVariant.secondary;

  const AppActionButton.surface({
    required this.label,
    required this.onPressed,
    super.key,
  }) : variant = AppActionButtonVariant.surface;

  final String label;
  final VoidCallback? onPressed;
  final AppActionButtonVariant variant;

  static const _buttonHeight = 50.0;
  static const _borderRadius = 25.0;

  @override
  Widget build(BuildContext context) {
    final textStyle = AppTheme.outfit(
      Theme.of(context).textTheme.labelLarge,
    ).copyWith(fontSize: 16.sp, fontWeight: FontWeight.w700, letterSpacing: 0);

    return SizedBox(
      height: _buttonHeight.h,
      width: double.infinity,
      child: switch (variant) {
        AppActionButtonVariant.primary => FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: AppTheme.cityBlue,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(_borderRadius.r),
            ),
            textStyle: textStyle,
          ),
          child: Text(label),
        ),
        AppActionButtonVariant.surface => FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: AppTheme.softSurface,
            foregroundColor: const Color(0xFF1C3142),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(_borderRadius.r),
            ),
            textStyle: textStyle,
          ),
          child: Text(label),
        ),
        AppActionButtonVariant.secondary => OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: const BorderSide(color: Color(0x4DFFFFFF)),
            backgroundColor: const Color(0x1FFFFFFF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(_borderRadius.r),
            ),
            textStyle: textStyle,
          ),
          child: Text(label),
        ),
      },
    );
  }
}
