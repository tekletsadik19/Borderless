import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/shared/widgets/app_action_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoadWalletBottomBar extends StatelessWidget {
  const LoadWalletBottomBar({required this.onPressed, super.key});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
        decoration: const BoxDecoration(color: AppTheme.pageBackground),
        child: AppActionButton.primary(
          label: 'Continue to MPGS',
          onPressed: onPressed,
        ),
      ),
    );
  }
}
