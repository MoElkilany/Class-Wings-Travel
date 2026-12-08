import 'package:intl/intl.dart';

/// Arabic date/money formatting. Date symbols for `ar` are loaded by the
/// Global localization delegates in [ClassWingsCupertinoApp].
abstract final class Fmt {
  static String date(DateTime d) => DateFormat('d MMMM y', 'ar').format(d);
  static String shortDate(DateTime d) => DateFormat('d/M/y', 'ar').format(d);
  static String dateTime(DateTime d) => DateFormat('d MMMM y – h:mm a', 'ar').format(d);
  static String time(DateTime d) => DateFormat('h:mm a', 'ar').format(d);

  /// Whole Egyptian pounds, e.g. `45,000 ج.م`.
  static String money(int egp) => '${NumberFormat('#,##0', 'en').format(egp)} ج.م';
}
