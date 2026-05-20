import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/wallet/domain/wallet_models.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class WalletSummaryCard extends StatelessWidget {
  const WalletSummaryCard({required this.snapshot, super.key});

  final WalletSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 11.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30.r,
                height: 30.r,
                decoration: BoxDecoration(
                  color: const Color(0xFF6CABDD).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  Iconsax.wallet_money,
                  size: 16.r,
                  color: const Color(0xFF2B7FC1),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Wallet value',
                      style: AppTheme.outfit(
                        TextStyle(
                          color: const Color(0xFF1C3142),
                          fontSize: 12.5.sp,
                          fontWeight: FontWeight.w600,
                          height: 1,
                        ),
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      snapshot.refreshLabel,
                      style: AppTheme.outfit(
                        TextStyle(
                          color: const Color(0xFF8FA5B5),
                          fontSize: 9.5.sp,
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const _StatusChip(),
            ],
          ),
          SizedBox(height: 12.h),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              snapshot.totalValueLabel,
              style: AppTheme.outfit(
                TextStyle(
                  color: const Color(0xFF101B24),
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Expanded(
                child: _SummaryMetric(
                  label: 'Available',
                  value: snapshot.availableValueLabel,
                  icon: FluentIcons.checkmark_circle_24_regular,
                  color: const Color(0xFF0F8F70),
                ),
              ),
              SizedBox(width: 6.w),
              Expanded(
                child: _SummaryMetric(
                  label: 'Reserved',
                  value: snapshot.reservedValueLabel,
                  icon: FluentIcons.credit_card_clock_24_regular,
                  color: const Color(0xFFD18C2F),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF8F3),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            FluentIcons.shield_checkmark_24_filled,
            size: 12.r,
            color: const Color(0xFF0F8F70),
          ),
          SizedBox(width: 4.w),
          Text(
            'KYC ok',
            style: AppTheme.outfit(
              TextStyle(
                color: const Color(0xFF0F8F70),
                fontSize: 9.5.sp,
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
      padding: EdgeInsets.fromLTRB(9.w, 9.h, 9.w, 8.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF7E97A9),
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                  ),
                ),
                SizedBox(height: 5.h),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: AppTheme.outfit(
                      TextStyle(
                        color: const Color(0xFF1C3142),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        height: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
