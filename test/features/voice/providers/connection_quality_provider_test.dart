import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/providers/connection_quality_provider.dart';
import 'package:fluxer_app/features/voice/providers/connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

import '../../../helpers/connection_panel_harness.dart';

class _Stats extends VoiceConnectionStatsNotifier {
  @override
  VoiceConnectionStats build() => const VoiceConnectionStats();

  void report(double loss) => state = VoiceConnectionStats(
    currentLatencyMs: 40,
    latencyHistory: const <int>[40],
    quality: EngineCallQuality(packetLoss: loss),
  );
}

void main() {
  test('a bad moment stays visible for three seconds', () {
    fakeAsync((FakeAsync async) {
      final ProviderContainer container = ProviderContainer(
        overrides: [
          voiceSessionProvider.overrideWith(PanelSession.new),
          voiceConnectionStatsProvider.overrideWith(_Stats.new),
        ],
      );
      addTearDown(container.dispose);
      container.listen(connectionQualityProvider, (_, _) {});
      int? level() => container.read(connectionQualityProvider)?.level;
      final _Stats stats =
          container.read(voiceConnectionStatsProvider.notifier) as _Stats;
      expect(level(), isNull);
      stats.report(0);
      async.flushMicrotasks();
      expect(level(), 4);
      stats.report(12);
      async.flushMicrotasks();
      expect(level(), 1);
      async.elapse(const Duration(seconds: 2));
      stats.report(0);
      async.elapse(const Duration(milliseconds: 2900));
      expect(level(), 1);
      async.elapse(const Duration(milliseconds: 200));
      expect(level(), 4);
    });
  });
}
