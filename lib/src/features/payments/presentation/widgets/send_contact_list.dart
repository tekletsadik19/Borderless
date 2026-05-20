import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/payments/presentation/send_chat_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';

class SendContactList extends StatelessWidget {
  const SendContactList({super.key});

  static const _chats = [
    _SendChat(
      name: 'Marta Bekele',
      handle: '@marta',
      initials: 'MB',
      color: Color(0xFF2B7FC1),
      message: 'You sent 120.00 USD',
      detail: 'Completed to Dashen Bank - ETB',
      time: '09:42',
      amount: '-120 USD',
      status: _ChatStatus.completed,
    ),
    _SendChat(
      name: 'Amanuel Tesfaye',
      handle: '@amanuel',
      initials: 'AT',
      color: Color(0xFF0F8F70),
      message: 'Can you send 50 USD today?',
      detail: 'Borderless wallet request',
      time: '08:17',
      amount: 'Request',
      status: _ChatStatus.request,
      unreadCount: 2,
    ),
    _SendChat(
      name: 'Sara Kedir',
      handle: '@sara',
      initials: 'SK',
      color: Color(0xFFE06C54),
      message: 'Quote ready for ETB payout',
      detail: '1 USD = 55.54 ETB - expires soon',
      time: 'Yesterday',
      amount: 'Review',
      status: _ChatStatus.pending,
    ),
    _SendChat(
      name: 'Noah Mensah',
      handle: '@noah',
      initials: 'NM',
      color: Color(0xFF8B6AB8),
      message: 'You received 75.00 EUR',
      detail: 'Added to your EUR wallet',
      time: 'Mon',
      amount: '+75 EUR',
      status: _ChatStatus.received,
    ),
    _SendChat(
      name: 'Liya Dawit',
      handle: '@liya',
      initials: 'LD',
      color: Color(0xFFD18C2F),
      message: 'New ETB recipient added',
      detail: 'CBE payout details verified',
      time: 'Mar 24',
      amount: 'ETB',
      status: _ChatStatus.verified,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SearchBar(),
        SizedBox(height: 12.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.w),
          child: Row(
            children: [
              Text(
                'Recent chats',
                style: AppTheme.outfit(
                  TextStyle(
                    color: const Color(0xFF1C3142),
                    fontSize: 14.2.sp,
                    fontWeight: FontWeight.w600,
                    height: 1,
                  ),
                ),
              ),
              const Spacer(),
              _NewTransferPill(),
            ],
          ),
        ),
        SizedBox(height: 8.h),
        for (var i = 0; i < _chats.length; i++) ...[
          _ChatTile(chat: _chats[i]),
          if (i != _chats.length - 1) SizedBox(height: 8.h),
        ],
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.h,
      padding: EdgeInsets.symmetric(horizontal: 13.w),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF2F5),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          HugeIcon(
            icon: HugeIcons.strokeRoundedSearch01,
            color: const Color(0xFF8FA5B5),
            size: 17.r,
            strokeWidth: 1.8,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              'Search chats, names, or Borderless ID',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.outfit(
                TextStyle(
                  color: const Color(0xFF8FA5B5),
                  fontSize: 12.2.sp,
                  fontWeight: FontWeight.w400,
                  height: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NewTransferPill extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          HugeIcon(
            icon: HugeIcons.strokeRoundedPlusSign,
            color: const Color(0xFF1C3142),
            size: 13.r,
            strokeWidth: 2,
          ),
          SizedBox(width: 5.w),
          Text(
            'New',
            style: AppTheme.outfit(
              TextStyle(
                color: const Color(0xFF1C3142),
                fontSize: 10.2.sp,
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

class _ChatTile extends StatelessWidget {
  const _ChatTile({required this.chat});

  final _SendChat chat;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => SendChatDetailScreen(
                name: chat.name,
                handle: chat.handle,
                initials: chat.initials,
                color: chat.color,
                statusColor: _statusColor(chat.status),
                lastContext: chat.detail,
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.fromLTRB(12.w, 9.h, 11.w, 9.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ChatAvatar(chat: chat),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            chat.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTheme.outfit(
                              TextStyle(
                                color: const Color(0xFF1C3142),
                                fontSize: 13.2.sp,
                                fontWeight: chat.unreadCount > 0
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                height: 1,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 5.w),
                        HugeIcon(
                          icon: HugeIcons.strokeRoundedCheckmarkCircle02,
                          color: const Color(0xFF0F8F70),
                          size: 11.r,
                          strokeWidth: 2,
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      chat.message,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.outfit(
                        TextStyle(
                          color: const Color(0xFF1C3142),
                          fontSize: 11.2.sp,
                          fontWeight: chat.unreadCount > 0
                              ? FontWeight.w500
                              : FontWeight.w400,
                          height: 1,
                        ),
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      '${chat.handle} - ${chat.detail}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.outfit(
                        TextStyle(
                          color: const Color(0xFF8FA5B5),
                          fontSize: 9.8.sp,
                          fontWeight: FontWeight.w400,
                          height: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    chat.time,
                    style: AppTheme.outfit(
                      TextStyle(
                        color: const Color(0xFF9AAEBC),
                        fontSize: 9.2.sp,
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  if (chat.unreadCount > 0)
                    _UnreadBadge(count: chat.unreadCount)
                  else
                    _AmountPill(chat: chat),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChatAvatar extends StatelessWidget {
  const _ChatAvatar({required this.chat});

  final _SendChat chat;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 42.r,
          height: 42.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: chat.color.withValues(alpha: 0.11),
          ),
          child: Center(
            child: Text(
              chat.initials,
              style: AppTheme.outfit(
                TextStyle(
                  color: chat.color,
                  fontSize: 12.4.sp,
                  fontWeight: FontWeight.w600,
                  height: 1,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          right: 0,
          bottom: 2.h,
          child: Container(
            width: 9.r,
            height: 9.r,
            decoration: BoxDecoration(
              color: _statusColor(chat.status),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}

class _AmountPill extends StatelessWidget {
  const _AmountPill({required this.chat});

  final _SendChat chat;

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(chat.status);
    final isSoft = chat.status == _ChatStatus.verified;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: isSoft ? AppTheme.softSurface : color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Text(
        chat.amount,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTheme.outfit(
          TextStyle(
            color: isSoft ? const Color(0xFF6F8798) : color,
            fontSize: 9.2.sp,
            fontWeight: FontWeight.w600,
            height: 1,
          ),
        ),
      ),
    );
  }
}

class _UnreadBadge extends StatelessWidget {
  const _UnreadBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 19.r,
      height: 19.r,
      decoration: const BoxDecoration(
        color: Color(0xFF1C3142),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          '$count',
          style: AppTheme.outfit(
            TextStyle(
              color: Colors.white,
              fontSize: 9.sp,
              fontWeight: FontWeight.w600,
              height: 1,
            ),
          ),
        ),
      ),
    );
  }
}

Color _statusColor(_ChatStatus status) {
  return switch (status) {
    _ChatStatus.completed => const Color(0xFF0F8F70),
    _ChatStatus.request => const Color(0xFF1C3142),
    _ChatStatus.pending => const Color(0xFFD18C2F),
    _ChatStatus.received => const Color(0xFF2B7FC1),
    _ChatStatus.verified => const Color(0xFF8FA5B5),
  };
}

enum _ChatStatus { completed, request, pending, received, verified }

class _SendChat {
  const _SendChat({
    required this.name,
    required this.handle,
    required this.initials,
    required this.color,
    required this.message,
    required this.detail,
    required this.time,
    required this.amount,
    required this.status,
    this.unreadCount = 0,
  });

  final String name;
  final String handle;
  final String initials;
  final Color color;
  final String message;
  final String detail;
  final String time;
  final String amount;
  final _ChatStatus status;
  final int unreadCount;
}
