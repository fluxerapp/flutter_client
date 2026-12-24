import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';

void main() {
  StatsReport pair(String id, double rtt, {bool? nominated, String? state}) {
    return StatsReport(id, 'candidate-pair', 0, <String, Object?>{
      'state': state ?? 'succeeded',
      'currentRoundTripTime': rtt,
      'nominated': ?nominated,
    });
  }

  StatsReport transport(String pairId) {
    return StatsReport('t', 'transport', 0, <String, Object?>{
      'selectedCandidatePairId': pairId,
    });
  }

  test('uses the selected pair over other nominated pairs', () {
    expect(
      candidatePairRoundTripMs(<StatsReport>[
        pair('a', 0.02, nominated: true),
        pair('b', 0.3, nominated: true),
        transport('a'),
      ]),
      20,
    );
  });

  test('uses nominated pairs when no pair is selected', () {
    expect(
      candidatePairRoundTripMs(<StatsReport>[
        pair('a', 0.02, nominated: true),
        pair('b', 0.3, nominated: false),
      ]),
      20,
    );
  });

  test('falls back to the slowest succeeded pair', () {
    expect(
      candidatePairRoundTripMs(<StatsReport>[
        pair('a', 0.02),
        pair('b', 0.3),
        pair('c', 0.9, state: 'failed'),
      ]),
      300,
    );
  });

  test('returns null without a succeeded pair', () {
    expect(candidatePairRoundTripMs(const <StatsReport>[]), isNull);
  });
}
