import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/connection_quality.dart';
import 'package:fluxer_app/features/voice/providers/connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';

const Duration _kRecoveryHold = Duration(seconds: 3);

final NotifierProvider<HeldConnectionQuality, ConnectionQuality?>
connectionQualityProvider =
    NotifierProvider.autoDispose<HeldConnectionQuality, ConnectionQuality?>(
      HeldConnectionQuality.new,
    );

typedef _Sample = ({DateTime at, ConnectionQuality quality});

class HeldConnectionQuality extends Notifier<ConnectionQuality?> {
  final List<_Sample> _samples = <_Sample>[];
  Timer? _release;

  @override
  ConnectionQuality? build() {
    ref
      ..watch(
        voiceSessionProvider.select(
          (VoiceSessionState s) => s.activeConnectionId,
        ),
      )
      ..onDispose(() => _release?.cancel())
      ..listen(
        voiceConnectionStatsProvider,
        (_, VoiceConnectionStats stats) => state = _hold(stats),
      );
    _samples.clear();
    return _hold(ref.read(voiceConnectionStatsProvider));
  }

  ConnectionQuality? _hold(VoiceConnectionStats stats) {
    final ConnectionQuality? live = ConnectionQuality.measure(
      latencyMs: stats.currentLatencyMs,
      history: stats.latencyHistory,
      lossPercent: stats.quality?.packetLoss,
    );
    if (live == null) {
      _samples.clear();
      _release?.cancel();
      return null;
    }
    _samples.add((at: clock.now(), quality: live));
    return _worst();
  }

  ConnectionQuality _worst() {
    final DateTime start = clock.now().subtract(_kRecoveryHold);
    while (_samples.length > 1 && !_samples[1].at.isAfter(start)) {
      _samples.removeAt(0);
    }
    _release?.cancel();
    if (_samples.length > 1) {
      _release = Timer(
        _samples[1].at.difference(start),
        () => state = _worst(),
      );
    }
    return _samples
        .map((_Sample sample) => sample.quality)
        .reduce(
          (ConnectionQuality worst, ConnectionQuality quality) =>
              quality.level <= worst.level ? quality : worst,
        );
  }
}
