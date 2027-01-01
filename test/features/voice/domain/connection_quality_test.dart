import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/connection_display.dart';
import 'package:fluxer_app/features/voice/domain/connection_quality.dart';

void main() {
  ConnectionQuality measure(int latency, {double? loss, int usual = 50}) =>
      ConnectionQuality.measure(
        latencyMs: latency,
        history: List<int>.filled(30, usual),
        lossPercent: loss,
      )!;

  test('nothing is known before the first ping', () {
    expect(
      ConnectionQuality.measure(
        latencyMs: null,
        history: const <int>[],
        lossPercent: 20,
      ),
      isNull,
    );
  });

  test('a ping counts against what is usual for the call', () {
    expect(measure(119).level, 4);
    expect(measure(120).level, 3);
    expect(measure(210).level, 2);
    expect(measure(350).level, 1);
    expect(measure(400, usual: 400).level, 4);
    expect(measure(350).cause, ConnectionQualityCause.latency);
    expect(measure(350).pingMs, 350);
    expect(measure(60).pingMs, 50);
  });

  test('lost audio counts more than a slow ping', () {
    expect(measure(50, loss: 1.9).level, 4);
    expect(measure(50, loss: 2).level, 3);
    expect(measure(50, loss: 5).level, 2);
    expect(measure(50, loss: 10).level, 1);
    final ConnectionQuality both = measure(210, loss: 5);
    expect(both.cause, ConnectionQualityCause.loss);
    expect(both.isLossy, isTrue);
    expect(both.isSlow, isFalse);
  });

  test('the tone follows the state and then the quality', () {
    ConnectionTone tone(ConnectionStatus status, [int level = 4]) =>
        ConnectionDisplay(
          status: status,
          quality: ConnectionQuality(level: level, pingMs: 1),
        ).tone;
    expect(
      <ConnectionTone>[
        for (final int level in <int>[4, 3, 2, 1])
          tone(ConnectionStatus.connected, level),
      ],
      <ConnectionTone>[
        ConnectionTone.good,
        ConnectionTone.fair,
        ConnectionTone.weak,
        ConnectionTone.poor,
      ],
    );
    expect(tone(ConnectionStatus.reconnecting, 1), ConnectionTone.pending);
    expect(tone(ConnectionStatus.failed), ConnectionTone.failed);
  });
}
