import 'package:datewise/utils/date_format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses valid dates in both formats', () {
    expect(parseDate('29/02/2024', DateFmt.dmy), DateTime.utc(2024, 2, 29));
    expect(parseDate('02/29/2024', DateFmt.mdy), DateTime.utc(2024, 2, 29));
    expect(parseDate('1/2/2024', DateFmt.dmy), DateTime.utc(2024, 2, 1));
  });

  test('rejects impossible or malformed input', () {
    expect(parseDate('29/02/2023', DateFmt.dmy), isNull);
    expect(parseDate('31/04/2024', DateFmt.dmy), isNull);
    expect(parseDate('00/01/2024', DateFmt.dmy), isNull);
    expect(parseDate('13/13/2024', DateFmt.mdy), isNull);
    expect(parseDate('12/12/24', DateFmt.dmy), isNull);
    expect(parseDate('', DateFmt.dmy), isNull);
    expect(parseDate('abc', DateFmt.dmy), isNull);
  });

  test('formats with zero padding', () {
    final x = DateTime.utc(2026, 3, 5);
    expect(formatDate(x, DateFmt.dmy), '05/03/2026');
    expect(formatDate(x, DateFmt.mdy), '03/05/2026');
  });
}
