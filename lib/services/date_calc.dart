/// Pure date math, no Flutter imports so it is easy to unit test.
/// Every date is date-only and built with DateTime.utc, so DST can never shift a day.

class Ymd {
  const Ymd(this.years, this.months, this.days);
  final int years, months, days;

  int get totalMonths => years * 12 + months;

  @override
  bool operator ==(Object other) =>
      other is Ymd &&
      other.years == years &&
      other.months == months &&
      other.days == days;

  @override
  int get hashCode => Object.hash(years, months, days);

  @override
  String toString() => '${years}y ${months}m ${days}d';
}

enum CountdownStatus { upcoming, today, passed }

DateTime dateOnly(DateTime d) => DateTime.utc(d.year, d.month, d.day);

bool isLeapYear(int y) => (y % 4 == 0 && y % 100 != 0) || y % 400 == 0;

int daysInMonth(int y, int m) {
  const days = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
  return (m == 2 && isLeapYear(y)) ? 29 : days[m - 1];
}

/// Adds [n] calendar months; the day is clamped to the end of the target month
/// (31 Jan + 1 month = 28/29 Feb).
DateTime addMonths(DateTime d, int n) {
  final idx = d.year * 12 + (d.month - 1) + n;
  final y = idx ~/ 12;
  final m = idx % 12 + 1;
  final last = daysInMonth(y, m);
  return DateTime.utc(y, m, d.day > last ? last : d.day);
}

/// Signed day count from [a] to [b] (end date not counted).
int daysBetween(DateTime a, DateTime b) =>
    dateOnly(b).difference(dateOnly(a)).inDays;

/// Years, months and days between two dates, in either order.
/// Months = the largest n where start + n months is still <= end.
Ymd diffYmd(DateTime a, DateTime b) {
  var start = dateOnly(a);
  var end = dateOnly(b);
  if (start.isAfter(end)) {
    final t = start;
    start = end;
    end = t;
  }
  var months = (end.year - start.year) * 12 + end.month - start.month;
  while (addMonths(start, months).isAfter(end)) {
    months--;
  }
  final days = daysBetween(addMonths(start, months), end);
  return Ymd(months ~/ 12, months % 12, days);
}

/// Throws [ArgumentError] when [birth] is after [today].
Ymd age(DateTime birth, DateTime today) {
  if (dateOnly(birth).isAfter(dateOnly(today))) {
    throw ArgumentError('Birth date is in the future');
  }
  return diffYmd(birth, today);
}

/// Throws [ArgumentError] when the result leaves years 1..9999.
DateTime addDays(DateTime d, int n) {
  final r = DateTime.utc(d.year, d.month, d.day + n);
  if (r.year < 1 || r.year > 9999) {
    throw ArgumentError('Result is out of range');
  }
  return r;
}

DateTime subtractDays(DateTime d, int n) => addDays(d, -n);

({CountdownStatus status, int days}) countdown(DateTime today, DateTime target) {
  final d = daysBetween(today, target);
  final status = d > 0
      ? CountdownStatus.upcoming
      : d == 0
          ? CountdownStatus.today
          : CountdownStatus.passed;
  return (status: status, days: d.abs());
}

({int weeks, int days}) weekDiff(DateTime a, DateTime b) {
  final total = daysBetween(a, b).abs();
  return (weeks: total ~/ 7, days: total % 7);
}

({int months, int days}) monthDiff(DateTime a, DateTime b) {
  final r = diffYmd(a, b);
  return (months: r.totalMonths, days: r.days);
}
