import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/activity/presentation/activity_transaction.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActivityTransactionList extends StatelessWidget {
  const ActivityTransactionList({required this.transactions, super.key});

  final List<ActivityTransaction> transactions;

  @override
  Widget build(BuildContext context) {
    if (transactions.isEmpty) {
      return const _EmptyActivityState();
    }

    final groups = <String, List<ActivityTransaction>>{};
    for (final transaction in transactions) {
      groups.putIfAbsent(transaction.dateGroup, () => []).add(transaction);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final entry in groups.entries) ...[
          Padding(
            padding: EdgeInsets.fromLTRB(2.w, 0, 0, 6.h),
            child: Text(
              entry.key,
              style: AppTheme.outfit(
                TextStyle(
                  color: const Color(0xFF1C3142),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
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
                SizedBox(height: 4.h),
                for (var i = 0; i < entry.value.length; i++) ...[
                  _ActivityTransactionRow(transaction: entry.value[i]),
                  if (i != entry.value.length - 1)
                    Padding(
                      padding: EdgeInsets.only(left: 66.w, right: 14.w),
                      child: const _BrokenDivider(),
                    ),
                ],
                SizedBox(height: 4.h),
              ],
            ),
          ),
          SizedBox(height: 10.h),
        ],
      ],
    );
  }
}

class _ActivityTransactionRow extends StatelessWidget {
  const _ActivityTransactionRow({required this.transaction});

  final ActivityTransaction transaction;

  @override
  Widget build(BuildContext context) {
    final metadata = [
      transaction.fee,
      transaction.rate,
      transaction.reference,
    ].whereType<String>().join(' • ');

    final amountColor = switch (transaction.type) {
      ActivityType.income => const Color(0xFF0F8F70),
      ActivityType.outgoing => const Color(0xFFD04444),
      ActivityType.exchange => const Color(0xFF1C3142),
    };

    return Padding(
      padding: EdgeInsets.fromLTRB(14.w, 9.h, 12.w, 9.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              color: transaction.iconBackgroundColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              transaction.icon,
              size: 18.r,
              color: transaction.iconColor,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF1C3142),
                      fontSize: 13.5.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.15,
                    ),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 3.h),
                Text(
                  transaction.subtitle,
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF5A7A90),
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (metadata.isNotEmpty) ...[
                  SizedBox(height: 4.h),
                  Text(
                    metadata,
                    style: AppTheme.outfit(
                      TextStyle(
                        color: const Color(0xFF8FA5B5),
                        fontSize: 9.8.sp,
                        fontWeight: FontWeight.w500,
                        height: 1.2,
                      ),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: 10.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                transaction.primaryAmount,
                style: AppTheme.outfit(
                  TextStyle(
                    color: amountColor,
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w600,
                    height: 1.1,
                  ),
                ),
              ),
              if (transaction.secondaryAmount != null) ...[
                SizedBox(height: 4.h),
                Text(
                  transaction.secondaryAmount!,
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF0F8F70),
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.1,
                    ),
                  ),
                ),
              ] else ...[
                SizedBox(height: 4.h),
                Text(
                  transaction.time,
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF8FA5B5),
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyActivityState extends StatelessWidget {
  const _EmptyActivityState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 28.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        children: [
          Container(
            width: 44.r,
            height: 44.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.softSurface,
            ),
            child: Icon(
              FluentIcons.search_24_regular,
              size: 20.r,
              color: const Color(0xFF8FA5B5),
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            'No activity found',
            style: AppTheme.outfit(
              TextStyle(
                color: const Color(0xFF1C3142),
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: 5.h),
          Text(
            'Try another search or filter.',
            style: AppTheme.outfit(
              TextStyle(
                color: const Color(0xFF8FA5B5),
                fontSize: 11.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BrokenDivider extends StatelessWidget {
  const _BrokenDivider();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _BrokenDividerPainter(),
      child: SizedBox(height: 1.h, width: double.infinity),
    );
  }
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
