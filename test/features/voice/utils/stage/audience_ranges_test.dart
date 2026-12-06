import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/stage/audience_ranges.dart';

void main() {
  test('audience ranges always include the first page', () {
    expect(buildStageAudienceRanges(0, 20), <(int, int)>[(0, 99)]);
    expect(buildStageAudienceRanges(150, 230), <(int, int)>[
      (0, 99),
      (100, 199),
      (200, 299),
    ]);
    expect(buildStageAudienceRanges(950, 1200), <(int, int)>[
      (0, 99),
      (900, 999),
      (1000, 1099),
    ]);
  });
}
