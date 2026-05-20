import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/payments/presentation/widgets/statement/statement_date_formatters.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';

/// Preset period options.
enum StatementPreset { thisMonth, last30Days, lastMonth }

extension StatementPresetExt on StatementPreset {
  String get label {
    switch (this) {
      case StatementPreset.thisMonth:
        return 'This month';
      case StatementPreset.last30Days:
        return 'Last 30 days';
      case StatementPreset.lastMonth:
        return 'Last month';
    }
  }

  /// Resolves the start/end [DateTimeRange] for this preset relative to [now].
  DateTimeRange resolve(DateTime now) {
    switch (this) {
      case StatementPreset.thisMonth:
        final start = DateTime(now.year, now.month);
        final end = DateTime(now.year, now.month + 1, 0); // last day of month
        return DateTimeRange(start: start, end: end.isAfter(now) ? now : end);
      case StatementPreset.last30Days:
        return DateTimeRange(
          start: now.subtract(const Duration(days: 30)),
          end: now,
        );
      case StatementPreset.lastMonth:
        final firstOfThisMonth = DateTime(now.year, now.month);
        final lastOfPrev = firstOfThisMonth.subtract(const Duration(days: 1));
        final firstOfPrev = DateTime(lastOfPrev.year, lastOfPrev.month);
        return DateTimeRange(start: firstOfPrev, end: lastOfPrev);
    }
  }
}

/// A white card showing the statement date range and preset chips.
class StatementDateRangeCard extends StatelessWidget {
  const StatementDateRangeCard({
    required this.dateRange,
    required this.onDateRangeChanged,
    this.activePreset,
    this.onPresetSelected,
    super.key,
  });

  final DateTimeRange dateRange;
  final ValueChanged<DateTimeRange> onDateRangeChanged;

  /// Which preset is currently active (null = custom).
  final StatementPreset? activePreset;
  final ValueChanged<StatementPreset>? onPresetSelected;

  // ── palette ────────────────────────────────────────────
  static const _navy = Color(0xFF1C3142);
  static const _cityBlue = AppTheme.cityBlue;
  static const _muted = Color(0xFF9AAEBC);

  Future<void> _pickRange(BuildContext context) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDateRange: dateRange,
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: Theme.of(ctx).colorScheme.copyWith(
            primary: _navy,
            onPrimary: Colors.white,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      onDateRangeChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22.r),
        boxShadow: AppTheme.cardShadow,
      ),
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 14.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header row ────────────────────────────────────
          Row(
            children: [
              // Calendar icon badge
              Container(
                width: 36.r,
                height: 36.r,
                decoration: BoxDecoration(
                  color: _cityBlue.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Center(
                  child: HugeIcon(
                    icon: HugeIcons.strokeRoundedCalendar03,
                    color: _cityBlue,
                    size: 18.r,
                    strokeWidth: 1.75,
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Text(
                  'Statement period',
                  style: AppTheme.outfit(
                    TextStyle(
                      color: _navy,
                      fontSize: 13.5.sp,
                      fontWeight: FontWeight.w700,
                      height: 1,
                    ),
                  ),
                ),
              ),
              // Edit text button
              GestureDetector(
                onTap: () => _pickRange(context),
                child: Text(
                  'Edit',
                  style: AppTheme.figtree(
                    TextStyle(
                      color: _muted,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 12.h),

          // ── Date range display row ─────────────────────────
          GestureDetector(
            onTap: () => _pickRange(context),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
              decoration: BoxDecoration(
                color: AppTheme.softSurface,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Row(
                children: [
                  // Start date
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'From',
                          style: AppTheme.figtree(
                            TextStyle(
                              color: _muted,
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w500,
                              height: 1,
                            ),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          StatementDateFormatters.compact(dateRange.start),
                          style: AppTheme.outfit(
                            TextStyle(
                              color: _navy,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              height: 1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Arrow
                  Icon(
                    FluentIcons.arrow_right_24_regular,
                    color: _muted,
                    size: 16.r,
                  ),
                  // End date
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'To',
                          style: AppTheme.figtree(
                            TextStyle(
                              color: _muted,
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w500,
                              height: 1,
                            ),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          StatementDateFormatters.compact(dateRange.end),
                          style: AppTheme.outfit(
                            TextStyle(
                              color: _navy,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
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

          SizedBox(height: 12.h),

          // ── Preset chips (horizontal scroll) ───────────────
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(
              children: StatementPreset.values.map((preset) {
                final isSelected = activePreset == preset;
                return Padding(
                  padding: EdgeInsets.only(
                    right: preset == StatementPreset.values.last ? 0 : 8.w,
                  ),
                  child: _PresetChip(
                    label: preset.label,
                    selected: isSelected,
                    onTap: () {
                      final range = preset.resolve(DateTime.now());
                      onDateRangeChanged(range);
                      onPresetSelected?.call(preset);
                    },
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Preset chip ────────────────────────────────────────────────────────────

class _PresetChip extends StatelessWidget {
  const _PresetChip({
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
          height: 32.h,
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(999.r),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: _navy.withValues(alpha: 0.14),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppTheme.outfit(
              TextStyle(
                color: fg,
                fontSize: 11.sp,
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
