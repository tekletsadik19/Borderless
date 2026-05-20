import 'package:borderless/src/app/router/routes/transfer_routes.dart';
import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class HomeQuickActions extends StatelessWidget {
  const HomeQuickActions({super.key});

  static const _actions = <_Action>[
    _Action('Send to Bank', Iconsax.direct_send),
    _Action('Load Wallet', Iconsax.wallet_add),
    _Action('Exchange', Iconsax.convert),
    _Action('Request', Iconsax.money_recive),
    _Action('Mobile Top Up', Iconsax.mobile),
  ];

  VoidCallback? _tapFor(String label, BuildContext context) {
    return switch (label) {
      'Send to Bank' => () => context.pushNamed(TransferRoutes.sendToBankName),
      'Load Wallet' => () => context.pushNamed(TransferRoutes.loadWalletName),
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          for (var i = 0; i < _actions.length; i++) ...[
            if (i > 0) SizedBox(width: 8.w),
            _ActionPill(
              action: _actions[i],
              onTap: _tapFor(_actions[i].label, context),
            ),
          ],
        ],
      ),
    );
  }
}

class _ActionPill extends StatelessWidget {
  const _ActionPill({required this.action, this.onTap});

  final _Action action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999.r),
          color: Colors.white.withValues(alpha: 0.07),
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
      ),
    );
  }
}

class _Action {
  const _Action(this.label, this.icon);

  final String label;
  final IconData icon;
}
