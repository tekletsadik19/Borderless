import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';

class SendChatDetailScreen extends StatelessWidget {
  const SendChatDetailScreen({
    required this.name,
    required this.handle,
    required this.initials,
    required this.color,
    required this.statusColor,
    required this.lastContext,
    super.key,
  });

  final String name;
  final String handle;
  final String initials;
  final Color color;
  final Color statusColor;
  final String lastContext;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pageBackground,
      appBar: _ChatAppBar(
        name: name,
        handle: handle,
        initials: initials,
        color: color,
        statusColor: statusColor,
      ),
      body: Stack(
        children: [
          CustomScrollView(
            reverse: true,
            slivers: [
              SliverToBoxAdapter(child: SizedBox(height: 132.h)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
                  child: _MessageThread(name: name, handle: handle),
                ),
              ),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: const _ComposerDock(),
          ),
        ],
      ),
    );
  }
}

class _ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _ChatAppBar({
    required this.name,
    required this.handle,
    required this.initials,
    required this.color,
    required this.statusColor,
  });

  final String name;
  final String handle;
  final String initials;
  final Color color;
  final Color statusColor;

  @override
  Size get preferredSize => Size.fromHeight(58.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppTheme.pageBackground,
      toolbarHeight: preferredSize.height,
      titleSpacing: 7.w,
      leadingWidth: 50.w,
      leading: Padding(
        padding: EdgeInsets.only(left: 8.w),
        child: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).maybePop(),
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedArrowLeft02,
            color: const Color(0xFF1C3142),
            size: 21.r,
            strokeWidth: 1.9,
          ),
        ),
      ),
      title: Row(
        children: [
          _Avatar(initials: initials, color: color, statusColor: statusColor),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF1C3142),
                      fontSize: 14.2.sp,
                      fontWeight: FontWeight.w600,
                      height: 1,
                    ),
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  '$handle - active now',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF7E97A9),
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w400,
                      height: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          tooltip: 'Payment info',
          onPressed: () {},
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedInformationCircle,
            color: const Color(0xFF5A7A90),
            size: 20.r,
            strokeWidth: 1.8,
          ),
        ),
        SizedBox(width: 7.w),
      ],
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({
    required this.initials,
    required this.color,
    required this.statusColor,
  });

  final String initials;
  final Color color;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 38.r,
          height: 38.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.11),
          ),
          child: Center(
            child: Text(
              initials,
              style: AppTheme.outfit(
                TextStyle(
                  color: color,
                  fontSize: 11.4.sp,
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
            width: 8.5.r,
            height: 8.5.r,
            decoration: BoxDecoration(
              color: statusColor,
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.pageBackground, width: 1.4),
            ),
          ),
        ),
      ],
    );
  }
}

class _MessageThread extends StatelessWidget {
  const _MessageThread({required this.name, required this.handle});

  final String name;
  final String handle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _DayPill(label: 'Today'),
        SizedBox(height: 12.h),
        const _ChatBubble(
          text: 'Can you send 50 USD today?',
          time: '08:17',
          isMe: false,
        ),
        SizedBox(height: 8.h),
        _RequestBubble(handle: handle),
        SizedBox(height: 8.h),
        const _ChatBubble(
          text: 'Sure. I can send from my USD wallet.',
          time: '08:21',
          isMe: true,
        ),
        SizedBox(height: 8.h),
        _TransferBubble(name: name),
        SizedBox(height: 8.h),
        _ChatBubble(
          text: 'Thanks, $name received it.',
          time: '08:24',
          isMe: false,
        ),
      ],
    );
  }
}

class _DayPill extends StatelessWidget {
  const _DayPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Text(
        label,
        style: AppTheme.outfit(
          TextStyle(
            color: const Color(0xFF8FA5B5),
            fontSize: 10.sp,
            fontWeight: FontWeight.w500,
            height: 1,
          ),
        ),
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({
    required this.text,
    required this.time,
    required this.isMe,
  });

  final String text;
  final String time;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: 272.w),
        padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 8.h),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xFF1C3142) : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(isMe ? 16.r : 5.r),
            topRight: Radius.circular(isMe ? 5.r : 16.r),
            bottomLeft: Radius.circular(16.r),
            bottomRight: Radius.circular(16.r),
          ),
        ),
        child: Column(
          crossAxisAlignment: isMe
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Text(
              text,
              style: AppTheme.outfit(
                TextStyle(
                  color: isMe ? Colors.white : const Color(0xFF1C3142),
                  fontSize: 12.3.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                ),
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              time,
              style: AppTheme.outfit(
                TextStyle(
                  color: isMe
                      ? Colors.white.withValues(alpha: 0.55)
                      : const Color(0xFF9AAEBC),
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w400,
                  height: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RequestBubble extends StatelessWidget {
  const _RequestBubble({required this.handle});

  final String handle;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: _MoneyBubble(
        label: 'Payment request',
        amount: '50.00 USD',
        note: 'Requested from $handle',
        statusLabel: 'Pending',
        statusColor: const Color(0xFFD4920A),
        accentColor: const Color(0xFF5A7A90),
        icon: HugeIcons.strokeRoundedArrowDown02,
        time: '08:19',
        isMe: false,
      ),
    );
  }
}

class _TransferBubble extends StatelessWidget {
  const _TransferBubble({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: _MoneyBubble(
        label: 'Money sent',
        amount: '50.00 USD',
        note: 'Ref · BDL-2841',
        statusLabel: 'Completed',
        statusColor: const Color(0xFF0F8F70),
        accentColor: const Color(0xFF1A6BAD),
        icon: HugeIcons.strokeRoundedSent,
        time: '08:23',
        isMe: true,
      ),
    );
  }
}

class _MoneyBubble extends StatelessWidget {
  const _MoneyBubble({
    required this.label,
    required this.amount,
    required this.note,
    required this.statusLabel,
    required this.statusColor,
    required this.accentColor,
    required this.icon,
    required this.time,
    required this.isMe,
  });

  final String label;
  final String amount;
  final String note;
  final String statusLabel;
  final Color statusColor;
  final Color accentColor;
  final List<List<dynamic>> icon;
  final String time;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final topLeft = Radius.circular(isMe ? 16.r : 5.r);
    final topRight = Radius.circular(isMe ? 5.r : 16.r);
    final bottomCorner = Radius.circular(16.r);
    final borderRadius = BorderRadius.only(
      topLeft: topLeft,
      topRight: topRight,
      bottomLeft: bottomCorner,
      bottomRight: bottomCorner,
    );

    return Container(
      constraints: BoxConstraints(maxWidth: 304.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: borderRadius,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0E2638).withValues(alpha: 0.025),
            blurRadius: 5,
            spreadRadius: -1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DecoratedBox(
              decoration: const BoxDecoration(
                color: Color(0xFFF7F8FA),
              ),
              child: Padding(
                padding: EdgeInsets.fromLTRB(12.w, 9.h, 12.w, 8.h),
                child: Row(
                  children: [
                    _MoneyIconBadge(icon: icon, accentColor: accentColor),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTheme.outfit(
                              TextStyle(
                                color: const Color(0xFF1C3142),
                                fontSize: 13.4.sp,
                                fontWeight: FontWeight.w700,
                                height: 1,
                              ),
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            note,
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
                    SizedBox(width: 8.w),
                    _MoneyStatusChip(
                      label: statusLabel,
                      color: statusColor,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(12.w, 9.h, 12.w, 10.h),
              child: _MoneyAmountPanel(
                amount: amount,
                time: time,
                accentColor: accentColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MoneyIconBadge extends StatelessWidget {
  const _MoneyIconBadge({required this.icon, required this.accentColor});

  final List<List<dynamic>> icon;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22.r,
      height: 22.r,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Center(
        child: HugeIcon(
          icon: icon,
          color: accentColor,
          size: 11.r,
          strokeWidth: 1.8,
        ),
      ),
    );
  }
}

class _MoneyStatusChip extends StatelessWidget {
  const _MoneyStatusChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5.r,
            height: 5.r,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 5.w),
          Text(
            label,
            style: AppTheme.outfit(
              TextStyle(
                color: color,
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

class _MoneyAmountPanel extends StatelessWidget {
  const _MoneyAmountPanel({
    required this.amount,
    required this.time,
    required this.accentColor,
  });

  final String amount;
  final String time;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(11.w, 8.h, 11.w, 8.h),
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(11.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total',
                  style: AppTheme.figtree(
                    TextStyle(
                      color: const Color(0xFF7E97A9),
                      fontSize: 9.5.sp,
                      fontWeight: FontWeight.w600,
                      height: 1,
                    ),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  amount,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.outfit(
                    TextStyle(
                      color: accentColor,
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w800,
                      height: 1,
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: AppTheme.figtree(
              TextStyle(
                color: const Color(0xFFB0C4D0),
                fontSize: 10.sp,
                fontWeight: FontWeight.w500,
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class _ComposerSendButton extends StatelessWidget {
  const _ComposerSendButton({required this.enabled, required this.onTap});

  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: enabled,
      label: 'Send message',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(999.r),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            width: enabled ? 72.w : 36.r,
            height: 36.r,
            decoration: BoxDecoration(
              color: enabled
                  ? const Color(0xFF1C3142)
                  : const Color(0xFFEFF3F6),
              borderRadius: BorderRadius.circular(999.r),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 140),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeOutCubic,
              child: enabled
                  ? Row(
                      key: const ValueKey('send-enabled'),
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Send',
                          style: AppTheme.outfit(
                            TextStyle(
                              color: Colors.white,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                              height: 1,
                            ),
                          ),
                        ),
                        SizedBox(width: 5.w),
                        HugeIcon(
                          icon: HugeIcons.strokeRoundedSent,
                          color: Colors.white,
                          size: 14.r,
                          strokeWidth: 1.9,
                        ),
                      ],
                    )
                  : HugeIcon(
                      key: const ValueKey('send-disabled'),
                      icon: HugeIcons.strokeRoundedSent,
                      color: const Color(0xFF9EB1BF),
                      size: 17.r,
                      strokeWidth: 1.9,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ComposerDock extends StatelessWidget {
  const _ComposerDock();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppTheme.pageBackground,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(12.w, 8.h, 12.w, 10.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: _MoneyActionButton(
                      label: 'Send',
                      icon: HugeIcons.strokeRoundedMoneySend01,
                      selected: true,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: _MoneyActionButton(
                      label: 'Request',
                      icon: HugeIcons.strokeRoundedMoneyReceive01,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              const _InstagramInput(),
            ],
          ),
        ),
      ),
    );
  }
}

class _MoneyActionButton extends StatelessWidget {
  const _MoneyActionButton({
    required this.label,
    required this.icon,
    this.selected = false,
  });

  final String label;
  final List<List<dynamic>> icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? Colors.white : const Color(0xFF1C3142);

    return Container(
      height: 38.h,
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF1C3142) : Colors.white,
        borderRadius: BorderRadius.circular(999.r),
        border: selected
            ? null
            : Border.all(color: const Color(0xFFDCE8F0), width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          HugeIcon(icon: icon, color: foreground, size: 16.r, strokeWidth: 1.9),
          SizedBox(width: 6.w),
          Text(
            label,
            style: AppTheme.outfit(
              TextStyle(
                color: foreground,
                fontSize: 12.sp,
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

class _InstagramInput extends StatefulWidget {
  const _InstagramInput();

  @override
  State<_InstagramInput> createState() => _InstagramInputState();
}

class _InstagramInputState extends State<_InstagramInput> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_syncDraftState);
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_syncDraftState)
      ..dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _syncDraftState() {
    final hasText = _controller.text.trim().isNotEmpty;
    if (hasText == _hasText) return;
    setState(() => _hasText = hasText);
  }


  void _sendDraft() {
    if (!_hasText) return;
    _controller.clear();
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      height: 46.h,
      padding: EdgeInsets.fromLTRB(14.w, 5.h, 5.w, 5.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999.r),
        border: Border.all(color: const Color(0xFFDCE8F0), width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              cursorColor: const Color(0xFF1C3142),
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.send,
              minLines: 1,
              maxLines: 1,
              onSubmitted: (_) => _sendDraft(),
              style: AppTheme.outfit(
                TextStyle(
                  color: const Color(0xFF1C3142),
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.15,
                ),
              ),
              decoration: InputDecoration(
                hintText: 'Message...',
                hintStyle: AppTheme.outfit(
                  TextStyle(
                    color: const Color(0xFF9EB1BF),
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.15,
                  ),
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                isCollapsed: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          SizedBox(width: 8.w),
          _ComposerSendButton(enabled: _hasText, onTap: _sendDraft),
        ],
      ),
    );
  }
}
