import 'package:datewise/services/date_calc.dart';
import 'package:flutter_test/flutter_test.dart';

DateTime d(int y, int m, int day) => DateTime.utc(y, m, day);

void main() {
  group('leap year', () {
    test('rules', () {
      expect(isLeapYear(2000), isTrue);
      expect(isLeapYear(1900), isFalse);
      expect(isLeapYear(2024), isTrue);
      expect(isLeapYear(2023), isFalse);
      expect(isLeapYear(2100), isFalse);
    });
    test('days in month', () {
      expect(daysInMonth(2024, 2), 29);
      expect(daysInMonth(2023, 2), 28);
      expect(daysInMonth(2024, 4), 30);
      expect(daysInMonth(2024, 12), 31);
    });
  });

  group('Age Calculator', () {
    test('normal case', () {
      expect(age(d(2000, 1, 15), d(2026, 12, 12)), const Ymd(26, 10, 27));
    });
    test('birthday today is exact years', () {
      expect(age(d(1990, 5, 10), d(2026, 5, 10)), const Ymd(36, 0, 0));
    });
    test('born today is zero', () {
      expect(age(d(2026, 12, 12), d(2026, 12, 12)), const Ymd(0, 0, 0));
    });
    test('29 Feb birthday in non-leap years', () {
      expect(age(d(2000, 2, 29), d(2023, 2, 28)), const Ymd(23, 0, 0));
      expect(age(d(2000, 2, 29), d(2023, 2, 27)), const Ymd(22, 11, 29));
      expect(age(d(2000, 2, 29), d(2024, 2, 29)), const Ymd(24, 0, 0));
    });
    test('birth date in the future throws', () {
      expect(() => age(d(2027, 1, 1), d(2026, 12, 12)), throwsArgumentError);
    });
  });

  group('Date Difference', () {
    test('year boundary', () {
      expect(diffYmd(d(2023, 12, 31), d(2024, 1, 1)), const Ymd(0, 0, 1));
    });
    test('end of month, leap year', () {
      expect(diffYmd(d(2024, 1, 31), d(2024, 2, 29)), const Ymd(0, 1, 0));
    });
    test('end of month, non-leap year', () {
      expect(diffYmd(d(2023, 1, 31), d(2023, 3, 1)), const Ymd(0, 1, 1));
    });
    test('same date', () {
      expect(diffYmd(d(2026, 6, 1), d(2026, 6, 1)), const Ymd(0, 0, 0));
    });
    test('order does not matter', () {
      expect(
        diffYmd(d(2026, 12, 12), d(2000, 1, 15)),
        diffYmd(d(2000, 1, 15), d(2026, 12, 12)),
      );
    });
  });

  group('Add Days', () {
    test('leap day', () {
      expect(addDays(d(2024, 2, 28), 1), d(2024, 2, 29));
      expect(addDays(d(2023, 2, 28), 1), d(2023, 3, 1));
    });
    test('month and year rollover', () {
      expect(addDays(d(2026, 12, 31), 1), d(2027, 1, 1));
      expect(addDays(d(2026, 1, 31), 30), d(2026, 3, 2));
    });
    test('zero and a full leap year', () {
      expect(addDays(d(2026, 5, 5), 0), d(2026, 5, 5));
      expect(addDays(d(2024, 1, 1), 366), d(2025, 1, 1));
    });
    test('out of range throws', () {
      expect(() => addDays(d(9999, 12, 31), 1), throwsArgumentError);
    });
  });

  group('Subtract Days', () {
    test('leap day and rollover', () {
      expect(subtractDays(d(2024, 3, 1), 1), d(2024, 2, 29));
      expect(subtractDays(d(2023, 3, 1), 1), d(2023, 2, 28));
      expect(subtractDays(d(2027, 1, 1), 1), d(2026, 12, 31));
      expect(subtractDays(d(2026, 3, 1), 28), d(2026, 2, 1));
    });
    test('before year 1 throws', () {
      expect(() => subtractDays(d(1, 1, 1), 1), throwsArgumentError);
    });
  });

  group('Countdown', () {
    final today = d(2026, 12, 12);
    test('upcoming', () {
      final r = countdown(today, d(2026, 12, 25));
      expect(r.status, CountdownStatus.upcoming);
      expect(r.days, 13);
    });
    test('today', () {
      final r = countdown(today, today);
      expect(r.status, CountdownStatus.today);
      expect(r.days, 0);
    });
    test('passed', () {
      final r = countdown(today, d(2026, 12, 1));
      expect(r.status, CountdownStatus.passed);
      expect(r.days, 11);
    });
    test('year rollover', () {
      expect(countdown(d(2026, 12, 31), d(2027, 1, 1)).days, 1);
    });
  });

  group('Days Between', () {
    test('year lengths', () {
      expect(daysBetween(d(2023, 1, 1), d(2024, 1, 1)), 365);
      expect(daysBetween(d(2024, 1, 1), d(2025, 1, 1)), 366);
      expect(daysBetween(d(2024, 1, 1), d(2024, 12, 31)), 365);
    });
    test('signed: negative when end is earlier', () {
      expect(daysBetween(d(2026, 1, 10), d(2026, 1, 1)), -9);
    });
  });

  group('Week Calculator', () {
    test('full weeks and remaining days', () {
      final r = weekDiff(d(2026, 1, 1), d(2026, 1, 23));
      expect(r.weeks, 3);
      expect(r.days, 1);
    });
    test('exact week, same day, reversed order', () {
      expect(weekDiff(d(2026, 1, 1), d(2026, 1, 8)), (weeks: 1, days: 0));
      expect(weekDiff(d(2026, 1, 1), d(2026, 1, 1)), (weeks: 0, days: 0));
      expect(weekDiff(d(2026, 1, 23), d(2026, 1, 1)), (weeks: 3, days: 1));
    });
  });

  group('Month Calculator', () {
    test('real calendar, not 30 days', () {
      expect(monthDiff(d(2026, 2, 1), d(2026, 3, 1)), (months: 1, days: 0));
      expect(monthDiff(d(2026, 1, 1), d(2026, 2, 1)), (months: 1, days: 0));
    });
    test('months and remaining days', () {
      expect(monthDiff(d(2026, 1, 15), d(2026, 3, 20)), (months: 2, days: 5));
    });
    test('month end, leap vs non-leap', () {
      expect(monthDiff(d(2024, 1, 31), d(2024, 3, 1)), (months: 1, days: 1));
      expect(monthDiff(d(2023, 1, 31), d(2023, 3, 1)), (months: 1, days: 1));
    });
    test('years count as 12 months', () {
      expect(monthDiff(d(2000, 1, 1), d(2002, 3, 4)), (months: 26, days: 3));
    });
  });
}
