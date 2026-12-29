import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_voice_native/src/event.dart';

void main() {
  test('parses every close reason the engine sends', () {
    const Map<String, EngineCloseReason> reasons = <String, EngineCloseReason>{
      'requested': EngineCloseReason.requested,
      'rejoin': EngineCloseReason.rejoin,
      'removed': EngineCloseReason.removed,
      'call_ended': EngineCloseReason.callEnded,
      'session_expired': EngineCloseReason.sessionExpired,
      'over_limit': EngineCloseReason.overLimit,
      'media_unreachable': EngineCloseReason.mediaUnreachable,
      'ingress_full': EngineCloseReason.ingressFull,
      'qos_limit': EngineCloseReason.qosLimit,
      'direct_unavailable': EngineCloseReason.directUnavailable,
      'direct_required': EngineCloseReason.directRequired,
      'encryption_unsupported': EngineCloseReason.encryptionUnsupported,
      'rejected': EngineCloseReason.rejected,
      'rate_limited': EngineCloseReason.rateLimited,
      'internal': EngineCloseReason.internal,
    };
    expect(reasons.values.toSet(), EngineCloseReason.values.toSet());
    for (final MapEntry<String, EngineCloseReason> entry in reasons.entries) {
      final EngineEvent? event = EngineEvent.parse(<String, Object?>{
        'type': 'state',
        'connection': 4,
        'state': 'closed',
        'reason': entry.key,
      });
      expect((event! as EngineStateEvent).reason, entry.value);
    }
  });

  test('an open state has no reason', () {
    final EngineStateEvent event =
        EngineEvent.parse(<String, Object?>{
              'type': 'state',
              'connection': 4,
              'state': 'connected',
              'reason': null,
            })!
            as EngineStateEvent;
    expect(event.connection, 4);
    expect(event.reason, isNull);
  });

  test('ignores an event it does not know', () {
    expect(EngineEvent.parse(<String, Object?>{'type': 'later'}), isNull);
  });
}
