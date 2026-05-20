import 'dart:math' as math;

import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/wallet/domain/wallet_models.dart';
import 'package:borderless/src/features/wallet/presentation/wallet_money_formatter.dart';
import 'package:borderless/src/features/wallet/presentation/widgets/wallet_inset_divider.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class WalletCardControls extends StatelessWidget {
  const WalletCardControls({required this.card, super.key});

  final WalletPaymentCard card;

  @override
  Widget build(BuildContext context) {
    final spent = card.monthlySpent.amountMinor;
    final limit = math.max(card.monthlyLimit.amountMinor, 1);
    final progress = (spent / limit).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(2.w, 0, 0, 6.h),
          child: Text(
            'Card controls',
            style: AppTheme.outfit(
              TextStyle(
                color: const Color(0xFF1C3142),
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                height: 1,
              ),
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: AppTheme.cardShadow,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20.r),
            child: Material(
              color: Colors.white,
              child: Padding(
                padding: EdgeInsets.only(top: 4.h, bottom: 8.h),
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 14.w),
                      child: _ControlActionRow(
                        title: 'Card details',
                        subtitle: 'View number & expiry',
                        icon: FluentIcons.eye_24_regular,
                        color: const Color(0xFF2B7FC1),
                        onTap: () {},
                      ),
                    ),
                    const WalletInsetDivider(),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 14.w),
                      child: _ControlActionRow(
                        title: 'PIN',
                        subtitle: 'Manage card PIN',
                        icon: Iconsax.security_card,
                        color: const Color(0xFF8B6AB8),
                        onTap: () {},
                      ),
                    ),
                    const WalletInsetDivider(),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 14.w),
                      child: _LimitRow(
                        progress: progress,
                        spentLabel: WalletMoneyFormatter.amountWithCurrency(
                          card.monthlySpent,
                        ),
                        remainingLabel: WalletMoneyFormatter.amountWithCurrency(
                          card.monthlyRemaining,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ControlActionRow extends StatelessWidget {
  const _ControlActionRow({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      splashFactory: NoSplash.splashFactory,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: color.withValues(alpha: 0.03),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Row(
          children: [
            _ControlIcon(icon: icon, color: color),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.outfit(
                      TextStyle(
                        color: const Color(0xFF1C3142),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        height: 1,
                      ),
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    subtitle,
                    style: AppTheme.outfit(
                      TextStyle(
                        color: const Color(0xFF7E97A9),
                        fontSize: 9.5.sp,
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              FluentIcons.chevron_right_24_regular,
              size: 16.r,
              color: const Color(0xFFB7C5D0),
            ),
          ],
        ),
      ),
    );
  }
}

class _LimitRow extends StatelessWidget {
  const _LimitRow({
    required this.progress,
    required this.spentLabel,
    required this.remainingLabel,
  });

  final double progress;
  final String spentLabel;
  final String remainingLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        children: [
          _ControlIcon(
            icon: Iconsax.receipt_text,
            color: const Color(0xFFD18C2F),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Monthly limit',
                      style: AppTheme.outfit(
                        TextStyle(
                          color: const Color(0xFF1C3142),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          height: 1,
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(999.r),
                        child: LinearProgressIndicator(
                          minHeight: 5.h,
                          value: progress,
                          backgroundColor: const Color(0xFFEEF2F7),
                          valueColor: const AlwaysStoppedAnimation(
                            Color(0xFFD18C2F),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5.h),
                Text(
                  '$spentLabel used - $remainingLabel left',
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF7E97A9),
                      fontSize: 9.5.sp,
                      fontWeight: FontWeight.w500,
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
    );
  }
}

class _ControlIcon extends StatelessWidget {
  const _ControlIcon({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32.r,
      height: 32.r,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 16.r, color: color),
    );
  }
}
