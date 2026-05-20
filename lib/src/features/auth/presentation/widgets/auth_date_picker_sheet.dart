import 'dart:math' as math;

import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<DateTime?> showAuthDatePicker({
  required BuildContext context,
  required DateTime? selectedDate,
  required DateTime firstDate,
  required DateTime lastDate,
}) {
  return showModalBottomSheet<DateTime>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return AuthDatePickerSheet(
        selectedDate: selectedDate,
        firstDate: firstDate,
        lastDate: lastDate,
      );
    },
  );
}

class AuthDatePickerSheet extends StatefulWidget {
  const AuthDatePickerSheet({
    required this.selectedDate,
    required this.firstDate,
    required this.lastDate,
    super.key,
  });

  final DateTime? selectedDate;
  final DateTime firstDate;
  final DateTime lastDate;

  @override
  State<AuthDatePickerSheet> createState() => _AuthDatePickerSheetState();
}

class _AuthDatePickerSheetState extends State<AuthDatePickerSheet> {
  var _activePart = _BirthDatePart.year;
  int? _selectedYear;
  int? _selectedMonth;
  int? _selectedDay;

  @override
  void initState() {
    super.initState();
    final selectedDate = widget.selectedDate;
    if (selectedDate == null) {
      return;
    }

    final clampedDate = _clampedDate(selectedDate);
    _selectedYear = clampedDate.year;
    _selectedMonth = clampedDate.month;
    _selectedDay = clampedDate.day;
    _activePart = _BirthDatePart.day;
  }

  DateTime? get _selectedDate {
    final year = _selectedYear;
    final month = _selectedMonth;
    final day = _selectedDay;
    if (year == null || month == null || day == null) {
      return null;
    }

    return DateTime(year, month, day);
  }

  List<int> get _years {
    return [
      for (
        var year = widget.lastDate.year;
        year >= widget.firstDate.year;
        year--
      )
        year,
    ];
  }

  List<int> get _months {
    final year = _selectedYear;
    if (year == null) {
      return const [];
    }

    final firstMonth = year == widget.firstDate.year
        ? widget.firstDate.month
        : DateTime.january;
    final lastMonth = year == widget.lastDate.year
        ? widget.lastDate.month
        : DateTime.december;

    return [for (var month = firstMonth; month <= lastMonth; month++) month];
  }

  List<int> get _days {
    final year = _selectedYear;
    final month = _selectedMonth;
    if (year == null || month == null) {
      return const [];
    }

    final firstDay =
        year == widget.firstDate.year && month == widget.firstDate.month
        ? widget.firstDate.day
        : 1;
    final lastDay =
        year == widget.lastDate.year && month == widget.lastDate.month
        ? widget.lastDate.day
        : DateUtils.getDaysInMonth(year, month);

    return [for (var day = firstDay; day <= lastDay; day++) day];
  }

  DateTime _clampedDate(DateTime date) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    final firstDate = DateTime(
      widget.firstDate.year,
      widget.firstDate.month,
      widget.firstDate.day,
    );
    final lastDate = DateTime(
      widget.lastDate.year,
      widget.lastDate.month,
      widget.lastDate.day,
    );

    if (normalizedDate.isBefore(firstDate)) {
      return firstDate;
    }
    if (normalizedDate.isAfter(lastDate)) {
      return lastDate;
    }
    return normalizedDate;
  }

  void _selectYear(int year) {
    setState(() {
      if (_selectedYear != year) {
        _selectedMonth = null;
        _selectedDay = null;
      }
      _selectedYear = year;
      _activePart = _BirthDatePart.month;
    });
  }

  void _selectMonth(int month) {
    setState(() {
      if (_selectedMonth != month) {
        _selectedDay = null;
      }
      _selectedMonth = month;
      _activePart = _BirthDatePart.day;
    });
  }

  void _selectDay(int day) {
    setState(() {
      _selectedDay = day;
    });
  }

  void _setActivePart(_BirthDatePart part) {
    if (part == _BirthDatePart.month && _selectedYear == null) {
      return;
    }
    if (part == _BirthDatePart.day &&
        (_selectedYear == null || _selectedMonth == null)) {
      return;
    }

    setState(() {
      _activePart = part;
    });
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final availableHeight = mediaQuery.size.height * 0.68;
    final sheetHeight = math.min(560.h, math.max(430.h, availableHeight));
    final bottomPadding = mediaQuery.viewPadding.bottom;

    return ClipRRect(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white, Color(0xFFF7FAFC), Color(0xFFEFF4F8)],
            stops: [0, 0.55, 1],
          ),
        ),
        child: SizedBox(
          height: sheetHeight,
          child: Column(
            children: [
              SizedBox(height: 10.h),
              Container(
                width: 44.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: const Color(0x331C3142),
                  borderRadius: BorderRadius.circular(999.r),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 18.h, 10.w, 12.h),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Date of birth',
                        style:
                            AppTheme.outfit(
                              Theme.of(context).textTheme.titleMedium,
                            ).copyWith(
                              color: const Color(0xFF1C3142),
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      color: const Color(0xFF1C3142),
                      constraints: BoxConstraints.tight(Size(40.r, 40.r)),
                      padding: EdgeInsets.zero,
                      style: IconButton.styleFrom(
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Color(0x140E2638)),
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 8.h),
                child: _BirthDatePartTabs(
                  activePart: _activePart,
                  selectedYear: _selectedYear,
                  selectedMonth: _selectedMonth,
                  selectedDay: _selectedDay,
                  onPartPressed: _setActivePart,
                ),
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  child: switch (_activePart) {
                    _BirthDatePart.year => _YearGrid(
                      key: const ValueKey('year-grid'),
                      years: _years,
                      selectedYear: _selectedYear,
                      onSelected: _selectYear,
                    ),
                    _BirthDatePart.month => _MonthGrid(
                      key: const ValueKey('month-grid'),
                      months: _months,
                      selectedMonth: _selectedMonth,
                      onSelected: _selectMonth,
                    ),
                    _BirthDatePart.day => _DayGrid(
                      key: const ValueKey('day-grid'),
                      days: _days,
                      selectedDay: _selectedDay,
                      onSelected: _selectDay,
                    ),
                  },
                ),
              ),
              const Divider(height: 1, color: Color(0x140E2638)),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  16.w,
                  8.h,
                  16.w,
                  12.h + bottomPadding,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: TextButton.styleFrom(
                          foregroundColor: const Color(0xFF5A7A90),
                          backgroundColor: const Color(0xFFEFF2F5),
                          minimumSize: Size(0, 44.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28.r),
                          ),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          textStyle: AppTheme.outfit(
                            const TextStyle(
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0,
                            ),
                          ),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _selectedDate == null
                            ? null
                            : () {
                                Navigator.of(context).pop(_selectedDate);
                              },
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.cityBlue,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: const Color(0x336CABDD),
                          disabledForegroundColor: const Color(0xFF8FA5B5),
                          minimumSize: Size(0, 44.h),
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28.r),
                          ),
                          textStyle: AppTheme.outfit(
                            const TextStyle(
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.check_rounded, size: 20),
                        label: const Text('Set date'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _BirthDatePart { year, month, day }

class _BirthDatePartTabs extends StatelessWidget {
  const _BirthDatePartTabs({
    required this.activePart,
    required this.selectedYear,
    required this.selectedMonth,
    required this.selectedDay,
    required this.onPartPressed,
  });

  final _BirthDatePart activePart;
  final int? selectedYear;
  final int? selectedMonth;
  final int? selectedDay;
  final ValueChanged<_BirthDatePart> onPartPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _PartTabButton(
            label: selectedYear?.toString() ?? 'Year',
            isActive: activePart == _BirthDatePart.year,
            isEnabled: true,
            onPressed: () => onPartPressed(_BirthDatePart.year),
          ),
        ),
        SizedBox(width: 6.w),
        Expanded(
          child: _PartTabButton(
            label: selectedMonth == null ? 'Month' : _monthName(selectedMonth!),
            isActive: activePart == _BirthDatePart.month,
            isEnabled: selectedYear != null,
            onPressed: () => onPartPressed(_BirthDatePart.month),
          ),
        ),
        SizedBox(width: 6.w),
        Expanded(
          child: _PartTabButton(
            label: selectedDay?.toString() ?? 'Day',
            isActive: activePart == _BirthDatePart.day,
            isEnabled: selectedYear != null && selectedMonth != null,
            onPressed: () => onPartPressed(_BirthDatePart.day),
          ),
        ),
      ],
    );
  }
}

class _PartTabButton extends StatelessWidget {
  const _PartTabButton({
    required this.label,
    required this.isActive,
    required this.isEnabled,
    required this.onPressed,
  });

  final String label;
  final bool isActive;
  final bool isEnabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isActive
        ? AppTheme.cityBlue
        : isEnabled
        ? const Color(0xFFEFF2F5)
        : const Color(0xFFF5F7FA);

    return Material(
      color: backgroundColor,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: isEnabled ? onPressed : null,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppTheme.outfit(
              TextStyle(
                color: isActive
                    ? Colors.white
                    : isEnabled
                    ? const Color(0xFF1C3142)
                    : const Color(0xFF9AAEBC),
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                height: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _YearGrid extends StatelessWidget {
  const _YearGrid({
    required this.years,
    required this.selectedYear,
    required this.onSelected,
    super.key,
  });

  final List<int> years;
  final int? selectedYear;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 12.h),
      itemCount: years.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 8.h,
        crossAxisSpacing: 8.w,
        childAspectRatio: 2.7,
      ),
      itemBuilder: (context, index) {
        final year = years[index];
        return _PickerChoiceButton(
          label: year.toString(),
          isSelected: year == selectedYear,
          onPressed: () => onSelected(year),
        );
      },
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({
    required this.months,
    required this.selectedMonth,
    required this.onSelected,
    super.key,
  });

  final List<int> months;
  final int? selectedMonth;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 12.h),
      itemCount: months.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 8.h,
        crossAxisSpacing: 8.w,
        childAspectRatio: 2.7,
      ),
      itemBuilder: (context, index) {
        final month = months[index];
        return _PickerChoiceButton(
          label: _monthName(month),
          isSelected: month == selectedMonth,
          onPressed: () => onSelected(month),
        );
      },
    );
  }
}

class _DayGrid extends StatelessWidget {
  const _DayGrid({
    required this.days,
    required this.selectedDay,
    required this.onSelected,
    super.key,
  });

  final List<int> days;
  final int? selectedDay;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 12.h),
      itemCount: days.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 6.h,
        crossAxisSpacing: 5.w,
        childAspectRatio: 1.25,
      ),
      itemBuilder: (context, index) {
        final day = days[index];
        return _PickerChoiceButton(
          label: day.toString(),
          isSelected: day == selectedDay,
          isCircle: true,
          onPressed: () => onSelected(day),
        );
      },
    );
  }
}

class _PickerChoiceButton extends StatelessWidget {
  const _PickerChoiceButton({
    required this.label,
    required this.isSelected,
    required this.onPressed,
    this.isCircle = false,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onPressed;
  final bool isCircle;

  @override
  Widget build(BuildContext context) {
    final shape = isCircle ? const CircleBorder() : const StadiumBorder();
    final button = Material(
      color: isSelected ? AppTheme.cityBlue : const Color(0xFFEFF2F5),
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: Center(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTheme.outfit(
              TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF1C3142),
                fontSize: 16.sp,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                height: 1,
              ),
            ),
          ),
        ),
      ),
    );

    if (!isCircle) {
      return button;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = math.min(constraints.maxWidth, constraints.maxHeight);
        return Center(
          child: SizedBox.square(dimension: size, child: button),
        );
      },
    );
  }
}

String _monthName(int month) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  return months[month - 1];
}
