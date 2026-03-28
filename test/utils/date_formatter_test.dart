import 'package:flutter_test/flutter_test.dart';
import 'package:tpop_platform/utils/date_formatter.dart';

void main() {
  group('DateFormatter', () {
    group('format', () {
      test('formats date as dd/mm/yyyy', () {
        final date = DateTime(2026, 3, 5);
        expect(DateFormatter.format(date), '05/03/2026');
      });

      test('pads single-digit day and month', () {
        final date = DateTime(2026, 1, 2);
        expect(DateFormatter.format(date), '02/01/2026');
      });

      test('formats double-digit day and month correctly', () {
        final date = DateTime(2026, 12, 25);
        expect(DateFormatter.format(date), '25/12/2026');
      });
    });

    group('formatWithTime', () {
      test('formats date with time as dd/mm/yyyy hh:mm', () {
        final date = DateTime(2026, 3, 5, 14, 30);
        expect(DateFormatter.formatWithTime(date), '05/03/2026 14:30');
      });

      test('pads single-digit hour and minute', () {
        final date = DateTime(2026, 1, 2, 8, 5);
        expect(DateFormatter.formatWithTime(date), '02/01/2026 08:05');
      });

      test('handles midnight correctly', () {
        final date = DateTime(2026, 6, 15, 0, 0);
        expect(DateFormatter.formatWithTime(date), '15/06/2026 00:00');
      });
    });

    group('daysLeft', () {
      test('returns positive days when not expired', () {
        final future = DateTime.now().add(const Duration(days: 10));
        expect(DateFormatter.daysLeft(future), greaterThanOrEqualTo(9));
      });

      test('returns 0 when expired', () {
        final past = DateTime.now().subtract(const Duration(days: 5));
        expect(DateFormatter.daysLeft(past), 0);
      });

      test('returns 0 when expiry is now', () {
        final now = DateTime.now();
        expect(DateFormatter.daysLeft(now), 0);
      });
    });

    group('isExpired', () {
      test('returns true when date is in the past', () {
        final past = DateTime.now().subtract(const Duration(days: 1));
        expect(DateFormatter.isExpired(past), true);
      });

      test('returns false when date is in the future', () {
        final future = DateTime.now().add(const Duration(days: 1));
        expect(DateFormatter.isExpired(future), false);
      });
    });
  });
}
