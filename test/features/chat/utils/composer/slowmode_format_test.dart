import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/utils/composer/slowmode_format.dart';

import '../../../../helpers/test_l10n.dart';

void main() {
  group('formatSlowmodeCountdown', () {
    test('formats sub-minute durations as MM:SS', () {
      expect(formatSlowmodeCountdown(const Duration(seconds: 5)), '00:05');
      expect(formatSlowmodeCountdown(const Duration(seconds: 45)), '00:45');
    });

    test('formats minute durations as MM:SS', () {
      expect(formatSlowmodeCountdown(const Duration(seconds: 90)), '01:30');
      expect(formatSlowmodeCountdown(const Duration(minutes: 10)), '10:00');
    });

    test('promotes to HH:MM:SS past an hour', () {
      expect(formatSlowmodeCountdown(const Duration(hours: 1)), '01:00:00');
      expect(
        formatSlowmodeCountdown(
          const Duration(hours: 1, minutes: 1, seconds: 5),
        ),
        '01:01:05',
      );
    });

    test('rounds partial seconds up so the clock never reads early', () {
      expect(
        formatSlowmodeCountdown(const Duration(milliseconds: 4001)),
        '00:05',
      );
      expect(formatSlowmodeCountdown(const Duration(milliseconds: 1)), '00:01');
    });
  });

  group('formatSlowmodeDurationLabel', () {
    test('matches the upstream short unit format', () {
      expect(formatSlowmodeDurationLabel(testL10n, 0), '1 sec');
      expect(formatSlowmodeDurationLabel(testL10n, 30), '30 sec');
      expect(formatSlowmodeDurationLabel(testL10n, 60), '1 min');
      expect(formatSlowmodeDurationLabel(testL10n, 90), '1 min 30 sec');
      expect(formatSlowmodeDurationLabel(testL10n, 3600), '1 hr');
      expect(formatSlowmodeDurationLabel(testL10n, 5400), '1 hr 30 min');
      expect(formatSlowmodeDurationLabel(testL10n, 86400), '1 day');
      expect(formatSlowmodeDurationLabel(testL10n, 172800), '2 days');
    });
  });
}
