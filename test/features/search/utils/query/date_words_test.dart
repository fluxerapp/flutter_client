import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/utils/query/date_words.dart';

void main() {
  group('matchSearchDateWords', () {
    final DateTime now = DateTime(2026, 12, 16, 15);

    test('suggests date words by exact, prefix and fuzzy match', () {
      expect(matchSearchDateWords('ye', 3, now: now), <String>[
        'yesterday',
        'year',
      ]);
      expect(matchSearchDateWords('2026', 10, now: now).first, '2026');
      expect(matchSearchDateWords('mon', 10, now: now), <String>[
        'month',
        'monday',
      ]);
    });
  });
}
