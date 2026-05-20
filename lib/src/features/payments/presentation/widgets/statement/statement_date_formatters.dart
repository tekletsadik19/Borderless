/// Formatting helpers used across Statement widgets.
/// Written without the `intl` package to avoid adding a new dependency.
abstract final class StatementDateFormatters {
  StatementDateFormatters._();

  static const _months = <String>[
    '',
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

  static const _monthsFull = <String>[
    '',
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static String _dd(int n) => n.toString().padLeft(2, '0');

  /// e.g. "20 May 2026"
  static String compact(DateTime date) =>
      '${_dd(date.day)} ${_months[date.month]} ${date.year}';

  /// e.g. "May 2026"
  static String monthYear(DateTime date) =>
      '${_monthsFull[date.month]} ${date.year}';

  /// e.g. "1 Apr 2026"
  static String dayMonthYear(DateTime date) =>
      '${date.day} ${_months[date.month]} ${date.year}';

  /// Returns a human-readable range string, e.g. "1 Apr – 30 Apr 2026".
  static String range(DateTime start, DateTime end) {
    final s = '${start.day} ${_months[start.month]}';
    final e = dayMonthYear(end);
    return '$s–$e';
  }
}
