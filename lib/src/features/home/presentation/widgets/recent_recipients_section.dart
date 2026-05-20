import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecentRecipientsSection extends StatelessWidget {
  const RecentRecipientsSection({super.key});

  static const _recipients = <_Recipient>[
    _Recipient(
      name: 'Marta',
      initials: 'MB',
      color: Color(0xFF2B7FC1),
      lastSent: '-120 USD',
      statusColor: Color(0xFF0F8F70),
    ),
    _Recipient(
      name: 'Amanuel',
      initials: 'AT',
      color: Color(0xFF0F8F70),
      lastSent: 'Request',
      statusColor: Color(0xFF1C3142),
    ),
    _Recipient(
      name: 'Sara',
      initials: 'SK',
      color: Color(0xFFE06C54),
      lastSent: 'Pending',
      statusColor: Color(0xFFD18C2F),
    ),
    _Recipient(
      name: 'Noah',
      initials: 'NM',
      color: Color(0xFF8B6AB8),
      lastSent: '+75 EUR',
      statusColor: Color(0xFF2B7FC1),
    ),
    _Recipient(
      name: 'Liya',
      initials: 'LD',
      color: Color(0xFFD18C2F),
      lastSent: 'ETB payout',
      statusColor: Color(0xFF8FA5B5),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 2.w, right: 2.w),
          child: Row(
            children: [
              Text(
                'Send Again',
                style: AppTheme.outfit(
                  TextStyle(
                    color: const Color(0xFF1C3142),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    height: 1,
                  ),
                ),
              ),
              const Spacer(),
              const _SeeAllButton(),
            ],
          ),
        ),
        SizedBox(height: 7.h),
        SizedBox(
          height: 54.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            itemCount: _recipients.length + 1,
            separatorBuilder: (_, __) => SizedBox(width: 8.w),
            itemBuilder: (context, index) {
              if (index == 0) {
                return const _AddRecipientPill();
              }

              return _RecipientPill(recipient: _recipients[index - 1]);
            },
          ),
        ),
      ],
    );
  }
}

class _SeeAllButton extends StatelessWidget {
  const _SeeAllButton();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(999.r),
        onTap: () {},
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'See all',
                style: AppTheme.outfit(
                  TextStyle(
                    color: const Color(0xFF5A7A90),
                    fontSize: 10.2.sp,
                    fontWeight: FontWeight.w600,
                    height: 1,
                  ),
                ),
              ),
              SizedBox(width: 3.w),
              Icon(
                Icons.chevron_right_rounded,
                size: 15.r,
                color: const Color(0xFF8FA5B5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RecipientPill extends StatelessWidget {
  const _RecipientPill({required this.recipient});

  final _Recipient recipient;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120.w,
      child: Material(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        borderRadius: BorderRadius.circular(14.r),
        child: InkWell(
          onTap: () {},
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 7.h),
            child: Row(
              children: [
                _RecipientAvatar(recipient: recipient),
                SizedBox(width: 9.w),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        recipient.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.outfit(
                          TextStyle(
                            color: const Color(0xFF1C3142),
                            fontSize: 10.8.sp,
                            fontWeight: FontWeight.w600,
                            height: 1,
                          ),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        recipient.lastSent,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.outfit(
                          TextStyle(
                            color: recipient.statusColor,
                            fontSize: 9.2.sp,
                            fontWeight: FontWeight.w600,
                            height: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AddRecipientPill extends StatelessWidget {
  const _AddRecipientPill();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 98.w,
      child: Material(
        color: AppTheme.softSurface,
        clipBehavior: Clip.antiAlias,
        borderRadius: BorderRadius.circular(14.r),
        child: InkWell(
          onTap: () {},
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 7.h),
            child: Row(
              children: [
                Container(
                  width: 34.r,
                  height: 34.r,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.add_rounded,
                    size: 16.r,
                    color: const Color(0xFF5A7A90),
                  ),
                ),
                SizedBox(width: 9.w),
                Expanded(
                  child: Text(
                    'New',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.outfit(
                      TextStyle(
                        color: const Color(0xFF1C3142),
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        height: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RecipientAvatar extends StatelessWidget {
  const _RecipientAvatar({required this.recipient});

  final _Recipient recipient;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 30.r,
          height: 30.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: recipient.color.withValues(alpha: 0.11),
          ),
          child: Center(
            child: Text(
              recipient.initials,
              style: AppTheme.outfit(
                TextStyle(
                  color: recipient.color,
                  fontSize: 10.6.sp,
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          right: -1.w,
          bottom: 1.h,
          child: Container(
            width: 8.r,
            height: 8.r,
            decoration: BoxDecoration(
              color: recipient.statusColor,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 1.4),
            ),
          ),
        ),
      ],
    );
  }
}

class _Recipient {
  const _Recipient({
    required this.name,
    required this.initials,
    required this.color,
    required this.lastSent,
    required this.statusColor,
  });

  final String name;
  final String initials;
  final Color color;
  final String lastSent;
  final Color statusColor;
}
