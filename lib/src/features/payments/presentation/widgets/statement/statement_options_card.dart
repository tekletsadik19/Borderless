import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/payments/presentation/statement_screen.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';

/// A white card showing format (PDF / CSV / Excel) and account (All / USD / ETB)
/// chip selectors, separated by a thin divider.
class StatementOptionsCard extends StatelessWidget {
  const StatementOptionsCard({
    required this.format,
    required this.wallet,
    required this.onFormatChanged,
    required this.onWalletChanged,
    super.key,
  });

  final StmtFormat format;
  final StmtWallet wallet;
  final ValueChanged<StmtFormat> onFormatChanged;
  final ValueChanged<StmtWallet> onWalletChanged;

  static const _dividerColor = Color(0xFFF0F4F7);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22.r),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Format section ──────────────────────────────
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _SectionLabel(text: 'FORMAT'),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    _FormatChip(
                      label: 'PDF',
                      icon: FluentIcons.document_pdf_24_regular,
                      selected: format == StmtFormat.pdf,
                      onTap: () => onFormatChanged(StmtFormat.pdf),
                    ),
                    SizedBox(width: 8.w),
                    _FormatChip(
                      label: 'CSV',
                      icon: FluentIcons.table_24_regular,
                      selected: format == StmtFormat.csv,
                      onTap: () => onFormatChanged(StmtFormat.csv),
                    ),
                    SizedBox(width: 8.w),
                    _FormatChip(
                      label: 'Excel',
                      hugeIcon: HugeIcons.strokeRoundedFile02,
                      selected: format == StmtFormat.excel,
                      onTap: () => onFormatChanged(StmtFormat.excel),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
              ],
            ),
          ),

          // ── Thin divider ────────────────────────────────
          Container(height: 1, color: _dividerColor),

          // ── Accounts section ────────────────────────────
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _SectionLabel(text: 'ACCOUNTS'),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    _WalletChip(
                      label: 'All wallets',
                      selected: wallet == StmtWallet.all,
                      onTap: () => onWalletChanged(StmtWallet.all),
                    ),
                    SizedBox(width: 8.w),
                    _WalletChip(
                      label: 'USD',
                      selected: wallet == StmtWallet.usd,
                      onTap: () => onWalletChanged(StmtWallet.usd),
                    ),
                    SizedBox(width: 8.w),
                    _WalletChip(
                      label: 'ETB',
                      selected: wallet == StmtWallet.etb,
                      onTap: () => onWalletChanged(StmtWallet.etb),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Section label ─────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTheme.outfit(
        TextStyle(
          color: const Color(0xFF9AAEBC),
          fontSize: 9.sp,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
          height: 1,
        ),
      ),
    );
  }
}

// ─── Format chip — supports a Fluent icon or a HugeIcon ────────────────────

class _FormatChip extends StatelessWidget {
  const _FormatChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    this.hugeIcon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  /// Fluent / Material `IconData` for the chip icon.
  final IconData? icon;

  /// HugeIcon data (`List<List<dynamic>>`).
  final List<List<dynamic>>? hugeIcon;

  static const _navy = Color(0xFF1C3142);
  static const _navyText = Color(0xFF3D5A70);
  static const _muted = Color(0xFF9AAEBC);

  @override
  Widget build(BuildContext context) {
    final bg = selected ? _navy : AppTheme.softSurface;
    final fg = selected ? Colors.white : _navyText;
    final iconColor = selected ? Colors.white : _muted;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          height: 34.h,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(999.r),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (hugeIcon != null) ...[
                HugeIcon(
                  icon: hugeIcon!,
                  color: iconColor,
                  size: 13.r,
                  strokeWidth: 1.75,
                ),
                SizedBox(width: 5.w),
              ] else if (icon != null) ...[
                Icon(icon, color: iconColor, size: 13.r),
                SizedBox(width: 5.w),
              ],
              Text(
                label,
                style: AppTheme.outfit(
                  TextStyle(
                    color: fg,
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w600,
                    height: 1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Wallet chip ────────────────────────────────────────────────────────────

class _WalletChip extends StatelessWidget {
  const _WalletChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  static const _navy = Color(0xFF1C3142);
  static const _navyText = Color(0xFF3D5A70);

  @override
  Widget build(BuildContext context) {
    final bg = selected ? _navy : AppTheme.softSurface;
    final fg = selected ? Colors.white : _navyText;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          height: 34.h,
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(999.r),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppTheme.outfit(
              TextStyle(
                color: fg,
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w600,
                height: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
