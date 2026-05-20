import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/activity/presentation/activity_transaction.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActivityFilterBar extends StatelessWidget {
  const ActivityFilterBar({
    required this.selectedFilter,
    required this.onSelected,
    super.key,
  });

  final ActivityFilter selectedFilter;
  final ValueChanged<ActivityFilter> onSelected;

  static const _filters = [
    ActivityFilter.all,
    ActivityFilter.income,
    ActivityFilter.outgoing,
    ActivityFilter.exchange,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42.h,
      child: ListView.separated(
        clipBehavior: Clip.none,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final filter = _filters[index];

          return _ActivityFilterChip(
            filter: filter,
            selected: selectedFilter == filter,
            onTap: () => onSelected(filter),
          );
        },
        separatorBuilder: (_, __) => SizedBox(width: 8.w),
        itemCount: _filters.length,
      ),
    );
  }
}

class _ActivityFilterChip extends StatefulWidget {
  const _ActivityFilterChip({
    required this.filter,
    required this.selected,
    required this.onTap,
  });

  final ActivityFilter filter;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_ActivityFilterChip> createState() => _ActivityFilterChipState();
}

class _ActivityFilterChipState extends State<_ActivityFilterChip> {
  var _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) {
      return;
    }
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final selected = widget.selected;
    final color = _filterColor(widget.filter);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      onTapDown: (_) => _setPressed(true),
      onTapCancel: () => _setPressed(false),
      onTapUp: (_) => _setPressed(false),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOutCubic,
        scale: _pressed ? 0.96 : 1,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          height: 36.h,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF1C3142) : Colors.white,
            borderRadius: BorderRadius.circular(999.r),
            boxShadow: [
              BoxShadow(
                color: selected
                    ? const Color(0x101C3142)
                    : const Color(0x051C3142),
                blurRadius: selected ? 8 : 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                _filterIcon(widget.filter),
                size: 14.r,
                color: selected ? Colors.white : color,
              ),
              SizedBox(width: 6.w),
              Text(
                widget.filter.label,
                style: AppTheme.outfit(
                  TextStyle(
                    color: selected ? Colors.white : const Color(0xFF5A7A90),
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

IconData _filterIcon(ActivityFilter filter) {
  switch (filter) {
    case ActivityFilter.all:
      return FluentIcons.apps_list_24_regular;
    case ActivityFilter.income:
      return FluentIcons.arrow_download_24_regular;
    case ActivityFilter.outgoing:
      return FluentIcons.arrow_upload_24_regular;
    case ActivityFilter.exchange:
      return FluentIcons.arrow_swap_24_regular;
    case ActivityFilter.pending:
      return FluentIcons.clock_24_regular;
  }
}

Color _filterColor(ActivityFilter filter) {
  switch (filter) {
    case ActivityFilter.all:
      return const Color(0xFF5A7A90);
    case ActivityFilter.income:
      return const Color(0xFF0F8F70);
    case ActivityFilter.outgoing:
      return const Color(0xFFD04444);
    case ActivityFilter.exchange:
      return const Color(0xFF2B7FC1);
    case ActivityFilter.pending:
      return const Color(0xFFD18C2F);
  }
}
