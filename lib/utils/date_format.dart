import '../services/date_calc.dart';

enum DateFmt { dmy, mdy }

String formatDate(DateTime d, DateFmt f) {
  final dd = d.day.toString().padLeft(2, '0');
  final mm = d.month.toString().padLeft(2, '0');
  final yy = d.year.toString().padLeft(4, '0');
  return f == DateFmt.dmy ? '$dd/$mm/$yy' : '$mm/$dd/$yy';
}

/// Returns null unless [text] is a real calendar date (31/02/2024 -> null).
DateTime? parseDate(String text, DateFmt f) {
  final m = RegExp(r'^(\d{1,2})/(\d{1,2})/(\d{4})$').firstMatch(text.trim());
  if (m == null) return null;
  final a = int.parse(m[1]!), b = int.parse(m[2]!), y = int.parse(m[3]!);
  final day = f == DateFmt.dmy ? a : b;
  final month = f == DateFmt.dmy ? b : a;
  if (y < 1 || month < 1 || month > 12) return null;
  if (day < 1 || day > daysInMonth(y, month)) return null;
  return DateTime.utc(y, month, day);
}
