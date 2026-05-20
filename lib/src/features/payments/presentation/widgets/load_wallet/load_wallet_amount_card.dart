import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/payments/presentation/widgets/load_wallet/load_wallet_common.dart';
import 'package:borderless/src/features/wallet/domain/wallet_models.dart';
import 'package:borderless/src/features/wallet/presentation/wallet_money_formatter.dart';
import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';

const _kQuickAmounts = [50.0, 100.0, 200.0, 500.0];

/// Renders the decimal part of the amount in a muted color.
class LoadWalletAmountController extends TextEditingController {
  LoadWalletAmountController({super.text});

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final text = value.text;
    final dotIdx = text.indexOf('.');
    if (dotIdx == -1) return TextSpan(text: text, style: style);
    return TextSpan(
      children: [
        TextSpan(text: text.substring(0, dotIdx + 1), style: style),
        TextSpan(
          text: text.substring(dotIdx + 1),
          style: style?.copyWith(color: const Color(0xFFB4C6D2)),
        ),
      ],
    );
  }
}

class LoadWalletAmountCard extends StatelessWidget {
  const LoadWalletAmountCard({
    required this.account,
    required this.controller,
    super.key,
  });

  final WalletCurrencyAccount account;
  final TextEditingController controller;

  void _setAmount(double amount) {
    controller
      ..text = amount.toStringAsFixed(2)
      ..selection = TextSelection.fromPosition(
        TextPosition(offset: controller.text.length),
      );
  }

  bool _isSelectedQuickAmount(double amount) {
    final currentAmount = double.tryParse(
      controller.text.replaceAll(',', '').trim(),
    );
    if (currentAmount == null) return false;
    return (currentAmount - amount).abs() < 0.005;
  }

  @override
  Widget build(BuildContext context) {
    final balanceLabel = WalletMoneyFormatter.amountWithCurrency(
      account.availableBalance,
    );

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1C3142).withValues(alpha: 0.055),
            blurRadius: 22,
            spreadRadius: -10,
            offset: const Offset(0, 14),
          ),
          ...AppTheme.cardShadow,
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22.r),
        child: Stack(
          children: [
            const Positioned.fill(child: _AmountCardBackdrop()),
            Padding(
              padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 13.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _AmountHeader(account: account),
                  SizedBox(height: 11.h),
                  _AmountInputSurface(
                    account: account,
                    controller: controller,
                    balanceLabel: balanceLabel,
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: _kQuickAmounts
                        .map(
                          (amount) => Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: amount == _kQuickAmounts.last ? 0 : 7.w,
                              ),
                              child: _QuickAmountChip(
                                label: '\$${amount.toInt()}',
                                selected: _isSelectedQuickAmount(amount),
                                onTap: () => _setAmount(amount),
                              ),
                            ),
                          ),
                        )
                        .toList(),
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

class _AmountHeader extends StatelessWidget {
  const _AmountHeader({required this.account});

  final WalletCurrencyAccount account;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36.r,
          height: 36.r,
          decoration: BoxDecoration(
            color: const Color(0xFFEAF5FD),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Center(
            child: HugeIcon(
              icon: HugeIcons.strokeRoundedWalletAdd01,
              color: const Color(0xFF1A6BAD),
              size: 18.r,
              strokeWidth: 1.75,
            ),
          ),
        ),
        SizedBox(width: 9.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Amount',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.outfit(
                  TextStyle(
                    color: const Color(0xFF1C3142),
                    fontSize: 13.5.sp,
                    fontWeight: FontWeight.w700,
                    height: 1,
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                '${account.name} wallet',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.figtree(
                  TextStyle(
                    color: const Color(0xFF7E97A9),
                    fontSize: 10.5.sp,
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 9.w),
        _CurrencyChip(
          currency: account.currency.value,
          countryCode: account.countryCode,
        ),
      ],
    );
  }
}

class _AmountInputSurface extends StatelessWidget {
  const _AmountInputSurface({
    required this.account,
    required this.controller,
    required this.balanceLabel,
  });

  final WalletCurrencyAccount account;
  final TextEditingController controller;
  final String balanceLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 9.h),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 30.h,
                padding: EdgeInsets.symmetric(horizontal: 9.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(999.r),
                ),
                alignment: Alignment.center,
                child: Text(
                  account.currency.value,
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF5A7A90),
                      fontSize: 11.5.sp,
                      fontWeight: FontWeight.w800,
                      height: 1,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 9.w),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [LoadWalletAmountInputFormatter()],
                  cursorColor: AppTheme.cityBlue,
                  textAlignVertical: TextAlignVertical.center,
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF1C3142),
                      fontSize: 34.sp,
                      fontWeight: FontWeight.w800,
                      height: 1.05,
                    ),
                  ),
                  decoration: InputDecoration(
                    hintText: '0.00',
                    hintStyle: AppTheme.outfit(
                      TextStyle(
                        color: const Color(0xFFD1DDE7),
                        fontSize: 34.sp,
                        fontWeight: FontWeight.w800,
                        height: 1.05,
                      ),
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    isCollapsed: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 9.h),
          Row(
            children: [
              HugeIcon(
                icon: HugeIcons.strokeRoundedShield01,
                color: const Color(0xFF7E97A9),
                size: 13.r,
                strokeWidth: 1.8,
              ),
              SizedBox(width: 6.w),
              Expanded(
                child: Text(
                  'Wallet balance $balanceLabel',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.figtree(
                    TextStyle(
                      color: const Color(0xFF7E97A9),
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF7F2),
                  borderRadius: BorderRadius.circular(999.r),
                ),
                child: Text(
                  'No fee',
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF0F8F70),
                      fontSize: 9.5.sp,
                      fontWeight: FontWeight.w700,
                      height: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AmountCardBackdrop extends StatelessWidget {
  const _AmountCardBackdrop();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _AmountCardBackdropPainter());
  }
}

class _AmountCardBackdropPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = const Color(0xFFE5F0F8).withValues(alpha: 0.82)
      ..strokeWidth = 1.1
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(size.width * 0.58, -4)
      ..cubicTo(
        size.width * 0.76,
        size.height * 0.12,
        size.width * 0.73,
        size.height * 0.32,
        size.width + 18,
        size.height * 0.26,
      );
    canvas.drawPath(path, strokePaint);

    final secondPath = Path()
      ..moveTo(size.width * 0.66, 8)
      ..cubicTo(
        size.width * 0.83,
        size.height * 0.22,
        size.width * 0.79,
        size.height * 0.43,
        size.width + 14,
        size.height * 0.39,
      );
    canvas.drawPath(secondPath, strokePaint);

    final detailPaint = Paint()
      ..color = const Color(0xFFEDF5FA).withValues(alpha: 0.82)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width - 96, 20, 68, 42),
        const Radius.circular(14),
      ),
      detailPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _AmountCardBackdropPainter oldDelegate) => false;
}

class _QuickAmountChip extends StatelessWidget {
  const _QuickAmountChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? Colors.white : const Color(0xFF3D5A70);

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999.r),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOutCubic,
            height: 32.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected
                  ? const Color(0xFF1C3142)
                  : const Color(0xFFF3F6F9),
              borderRadius: BorderRadius.circular(999.r),
              boxShadow: selected
                  ? [
                      BoxShadow(
                        color: const Color(0xFF1C3142).withValues(alpha: 0.13),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ]
                  : null,
            ),
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.outfit(
                TextStyle(
                  color: foreground,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CurrencyChip extends StatelessWidget {
  const _CurrencyChip({required this.currency, required this.countryCode});

  final String currency;
  final String countryCode;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(8.w, 5.h, 10.w, 5.h),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F6F9),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CountryFlag.fromCountryCode(
            countryCode,
            theme: ImageTheme(width: 18.r, height: 18.r, shape: const Circle()),
          ),
          SizedBox(width: 6.w),
          Text(
            currency,
            style: AppTheme.outfit(
              TextStyle(
                color: const Color(0xFF1C3142),
                fontSize: 10.5.sp,
                fontWeight: FontWeight.w800,
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
