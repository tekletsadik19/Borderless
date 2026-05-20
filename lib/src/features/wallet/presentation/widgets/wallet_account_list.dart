import 'dart:math' as math;

import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/wallet/domain/wallet_models.dart';
import 'package:borderless/src/features/wallet/presentation/wallet_money_formatter.dart';
import 'package:borderless/src/features/wallet/presentation/widgets/wallet_inset_divider.dart';
import 'package:country_flags/country_flags.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WalletAccountList extends StatelessWidget {
  const WalletAccountList({required this.accounts, super.key});

  final List<WalletCurrencyAccount> accounts;

  @override
  Widget build(BuildContext context) {
    if (accounts.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(2.w, 0, 0, 6.h),
          child: Text(
            'Currency accounts',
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
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: AppTheme.cardShadow,
          ),
          child: Column(
            children: [
              for (var i = 0; i < accounts.length; i++) ...[
                _AccountRow(account: accounts[i]),
                if (i != accounts.length - 1) const WalletInsetDivider(),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _AccountRow extends StatelessWidget {
  const _AccountRow({required this.account});

  final WalletCurrencyAccount account;

  @override
  Widget build(BuildContext context) {
    final hasReserved = account.reservedBalance.amountMinor > 0;

    return Padding(
      padding: EdgeInsets.fromLTRB(14.w, 10.h, 12.w, 10.h),
      child: Row(
        children: [
          _CurrencyFlag(countryCode: account.countryCode, size: 36.r),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      account.currency.value,
                      style: AppTheme.outfit(
                        TextStyle(
                          color: const Color(0xFF1C3142),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          height: 1,
                        ),
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        account.name,
                        style: AppTheme.outfit(
                          TextStyle(
                            color: const Color(0xFF7E97A9),
                            fontSize: 9.8.sp,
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
                SizedBox(height: 4.h),
                Text(
                  hasReserved
                      ? 'Reserved ${WalletMoneyFormatter.amountWithCurrency(account.reservedBalance)}'
                      : 'No reserved funds',
                  style: AppTheme.outfit(
                    TextStyle(
                      color: hasReserved
                          ? const Color(0xFFD18C2F)
                          : const Color(0xFF8FA5B5),
                      fontSize: 9.4.sp,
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
          SizedBox(width: 8.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                WalletMoneyFormatter.compactAmount(account.availableBalance),
                style: AppTheme.outfit(
                  TextStyle(
                    color: const Color(0xFF1C3142),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    height: 1,
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Available',
                    style: AppTheme.outfit(
                      TextStyle(
                        color: const Color(0xFF8FA5B5),
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Icon(
                    FluentIcons.chevron_right_24_regular,
                    size: 11.r,
                    color: const Color(0xFFB7C5D0),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CurrencyFlag extends StatelessWidget {
  const _CurrencyFlag({required this.countryCode, required this.size});

  final String countryCode;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (countryCode == 'EU') {
      return ClipOval(
        child: SizedBox(
          width: size,
          height: size,
          child: CustomPaint(painter: const _EuFlagPainter()),
        ),
      );
    }
    return CountryFlag.fromCountryCode(
      countryCode,
      theme: ImageTheme(width: size, height: size, shape: const Circle()),
    );
  }
}

class _EuFlagPainter extends CustomPainter {
  const _EuFlagPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final blue = Paint()
      ..color = const Color(0xFF003399)
      ..style = PaintingStyle.fill;
    final yellow = Paint()
      ..color = const Color(0xFFFFCC00)
      ..style = PaintingStyle.fill;

    canvas.drawRect(Offset.zero & size, blue);

    final center = Offset(size.width / 2, size.height / 2);
    final ringRadius = size.shortestSide * 0.27;
    final starOuter = size.shortestSide * 0.045;
    final starInner = starOuter * 0.42;

    for (var i = 0; i < 12; i++) {
      final angle = -math.pi / 2 + (math.pi * 2 * i / 12);
      final starCenter = Offset(
        center.dx + math.cos(angle) * ringRadius,
        center.dy + math.sin(angle) * ringRadius,
      );
      canvas.drawPath(_starPath(starCenter, starOuter, starInner), yellow);
    }
  }

  Path _starPath(Offset center, double outerRadius, double innerRadius) {
    final path = Path();

    for (var i = 0; i < 10; i++) {
      final radius = i.isEven ? outerRadius : innerRadius;
      final angle = -math.pi / 2 + i * math.pi / 5;
      final point = Offset(
        center.dx + math.cos(angle) * radius,
        center.dy + math.sin(angle) * radius,
      );

      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }

    return path..close();
  }

  @override
  bool shouldRepaint(covariant _EuFlagPainter oldDelegate) => false;
}
