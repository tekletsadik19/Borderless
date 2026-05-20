import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransactionsSection extends StatelessWidget {
  const TransactionsSection({super.key});

  static const _items = <_TxItem>[
    _TxItem(
      merchant: 'Salary deposit',
      time: 'Yesterday, 19:41',
      amount: '+1,250.00 USD',
      icon: FluentIcons.arrow_download_24_filled,
      iconColor: Color(0xFF0F8F70),
      iconBackgroundColor: Color(0xFFEAF8F3),
    ),
    _TxItem(
      merchant: 'Family transfer',
      time: '2 days ago, 14:22',
      amount: '-8,500.00 ETB',
      icon: FluentIcons.arrow_upload_24_filled,
      iconColor: Color(0xFFD04444),
      iconBackgroundColor: Color(0xFFFCEEEE),
    ),
    _TxItem(
      merchant: 'USD top-up',
      time: '3 days ago, 09:00',
      amount: '+300.00 USD',
      icon: FluentIcons.arrow_download_24_filled,
      iconColor: Color(0xFF0F8F70),
      iconBackgroundColor: Color(0xFFEAF8F3),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        children: [
          SizedBox(height: 8.h),
          for (var i = 0; i < _items.length; i++) ...[
            _TransactionRow(item: _items[i]),
            if (i != _items.length - 1)
              Padding(
                padding: EdgeInsets.only(left: 68.w, right: 16.w),
                child: CustomPaint(
                  painter: const _BrokenDividerPainter(),
                  child: SizedBox(height: 1.h, width: double.infinity),
                ),
              ),
          ],
          SizedBox(height: 8.h),
        ],
      ),
    );
  }
}

class _TransactionRow extends StatelessWidget {
  const _TransactionRow({required this.item});

  final _TxItem item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 8.h),
      child: Row(
        children: [
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              color: item.iconBackgroundColor,
              shape: BoxShape.circle,
            ),
            child: Icon(item.icon, size: 18.r, color: item.iconColor),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.merchant,
                  style: AppTheme.figtree(
                    TextStyle(
                      fontSize: 13.5.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1C3142),
                    ),
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  item.time,
                  style: AppTheme.figtree(
                    TextStyle(fontSize: 11.sp, color: const Color(0xFF8FA5B5)),
                  ),
                ),
              ],
            ),
          ),
          Text(
            item.amount,
            style: AppTheme.figtree(
              TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: item.iconColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TxItem {
  const _TxItem({
    required this.merchant,
    required this.time,
    required this.amount,
    required this.icon,
    required this.iconColor,
    required this.iconBackgroundColor,
  });

  final String merchant;
  final String time;
  final String amount;
  final IconData icon;
  final Color iconColor;
  final Color iconBackgroundColor;
}

class _BrokenDividerPainter extends CustomPainter {
  const _BrokenDividerPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE1E8EF)
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;

    const dashWidth = 5.0;
    const gapWidth = 5.0;
    var x = 0.0;

    while (x < size.width) {
      final end = (x + dashWidth).clamp(0.0, size.width);
      canvas.drawLine(Offset(x, 0), Offset(end, 0), paint);
      x += dashWidth + gapWidth;
    }
  }

  @override
  bool shouldRepaint(covariant _BrokenDividerPainter oldDelegate) => false;
}
