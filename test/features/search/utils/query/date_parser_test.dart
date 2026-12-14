import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/domain/date_period.dart';
import 'package:fluxer_app/features/search/utils/query/date_parser.dart';

void main() {
  group('resolveSearchDatePeriod', () {
    final DateTime now = DateTime(2026, 12, 16, 15);

    test('loose dates with a year cover the whole day', () {
      for (final String input in <String>['March 5, 2024', '5 March 2024']) {
        final SearchDatePeriod period = resolveSearchDatePeriod(
          input,
          now: now,
        )!;
        expect(period.start, DateTime(2024, 3, 5));
        expect(period.end, DateTime(2024, 3, 6));
      }
    });

    test('explicit clock times stay a single instant', () {
      final List<(String, DateTime)> cases = <(String, DateTime)>[
        ('2024-03-05T14:30', DateTime(2024, 3, 5, 14, 30)),
        ('2024-03-05 14', DateTime(2024, 3, 5, 14)),
        ('20240305T1430', DateTime(2024, 3, 5, 14, 30)),
      ];
      for (final (String input, DateTime expected) in cases) {
        final SearchDatePeriod period = resolveSearchDatePeriod(
          input,
          now: now,
        )!;
        expect(period.start, expected);
        expect(period.end, expected);
      }
    });

    test('resolves relative period words', () {
      final SearchDatePeriod week = resolveSearchDatePeriod('week', now: now)!;
      expect(week.start, DateTime(2026, 12, 14));
      expect(week.end, DateTime(2026, 12, 21));
      final SearchDatePeriod month = resolveSearchDatePeriod(
        'month',
        now: now,
      )!;
      expect(month.start, DateTime(2026, 12));
      expect(month.end, DateTime(2027));
      final SearchDatePeriod year = resolveSearchDatePeriod('year', now: now)!;
      expect(year.start, DateTime(2026));
      expect(year.end, DateTime(2027));
    });

    test('starts the week on the locale first day', () {
      final SearchDatePeriod sundayWeek = resolveSearchDatePeriod(
        'week',
        now: now,
        firstDayOfWeek: DateTime.sunday,
      )!;
      expect(sundayWeek.start, DateTime(2026, 12, 13));
      expect(
        resolveSearchDatePeriod(
          'monday',
          now: now,
          firstDayOfWeek: DateTime.sunday,
        )!.start,
        DateTime(2026, 12, 14),
      );
      expect(
        resolveSearchDatePeriod(
          'sunday',
          now: now,
          firstDayOfWeek: DateTime.sunday,
        )!.start,
        DateTime(2026, 12, 13),
      );
      expect(
        resolveSearchDatePeriod('sunday', now: now)!.start,
        DateTime(2026, 12, 20),
      );
    });

    test('resolves month names, weekdays and years', () {
      expect(
        resolveSearchDatePeriod('march', now: now)!.start,
        DateTime(2026, 3),
      );
      expect(
        resolveSearchDatePeriod('Friday', now: now)!.start,
        DateTime(2026, 12, 18),
      );
      expect(resolveSearchDatePeriod('2019', now: now)!.end, DateTime(2020));
      final SearchDatePeriod beforeFloor = resolveSearchDatePeriod(
        '2014',
        now: now,
      )!;
      expect(beforeFloor.start, DateTime(2014));
      expect(beforeFloor.end, DateTime(2014, 1, 2));
    });
  });
}
