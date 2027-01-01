import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/connect_failed_target.dart';
import 'package:fluxer_app/features/voice/domain/connect_failure.dart';
import 'package:fluxer_app/features/voice/domain/connection_display.dart';
import 'package:fluxer_app/features/voice/domain/connection_quality.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/features/voice/providers/connection_display_provider.dart';
import 'package:fluxer_app/features/voice/providers/connection_quality_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';

const VoiceSessionState _connecting = VoiceSessionState(
  isConnecting: true,
  channelId: 'c1',
);
const VoiceSessionState _connected = VoiceSessionState(
  isConnected: true,
  channelId: 'c1',
  activeConnectionId: 'conn-1',
);

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() => _connecting;

  VoiceSessionState get current => state;

  set current(VoiceSessionState next) => state = next;
}

class _Quality extends HeldConnectionQuality {
  @override
  ConnectionQuality? build() => const ConnectionQuality(level: 3, pingMs: 90);
}

void main() {
  void within(
    void Function(
      FakeAsync async,
      _Session session,
      ConnectionDisplay? Function() shown,
    )
    body,
  ) => fakeAsync((FakeAsync async) {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        voiceSessionProvider.overrideWith(_Session.new),
        callPrivacyProvider.overrideWithValue(null),
        connectionQualityProvider.overrideWith(_Quality.new),
        stageSessionChannelProvider.overrideWithValue(null),
      ],
    );
    final ProviderSubscription<ConnectionDisplay?> subscription = container
        .listen(connectionDisplayProvider, (_, _) {});
    body(async, container.read(voiceSessionProvider.notifier) as _Session, () {
      async.flushMicrotasks();
      return container.read(connectionDisplayProvider);
    });
    subscription.close();
    container.dispose();
  });

  test('goes from connecting to connected and disappears after the call', () {
    within((FakeAsync async, _Session session, shown) {
      expect(shown()?.status, ConnectionStatus.connecting);
      session.current = _connected;
      expect(shown()?.status, ConnectionStatus.connected);
      expect(shown()?.tone, ConnectionTone.fair);
      session.current = const VoiceSessionState();
      expect(shown(), isNull);
    });
  });

  test('a short drop is not shown', () {
    within((FakeAsync async, _Session session, shown) {
      session.current = _connected;
      shown();
      async.elapse(const Duration(seconds: 1));
      session.current = _connected.copyWith(isReconnecting: true);
      expect(shown()?.status, ConnectionStatus.connected);
      async.elapse(const Duration(milliseconds: 300));
      session.current = _connected;
      async.elapse(const Duration(seconds: 1));
      expect(shown()?.status, ConnectionStatus.connected);
    });
  });

  test('a longer drop keeps the last quality until it is back', () {
    within((FakeAsync async, _Session session, shown) {
      session.current = _connected;
      shown();
      async.elapse(const Duration(seconds: 1));
      session.current = _connected.copyWith(isReconnecting: true);
      shown();
      async.elapse(const Duration(milliseconds: 450));
      expect(shown()?.status, ConnectionStatus.reconnecting);
      expect(shown()?.quality?.level, 3);
      session.current = _connected;
      expect(shown()?.status, ConnectionStatus.reconnecting);
      async.elapse(const Duration(milliseconds: 450));
      expect(shown()?.status, ConnectionStatus.connected);
    });
  });

  test('states that follow each other quickly do not flicker', () {
    within((FakeAsync async, _Session session, shown) {
      shown();
      session.current = _connected;
      expect(shown()?.status, ConnectionStatus.connected);
      session.current = _connecting;
      expect(shown()?.status, ConnectionStatus.connected);
      async.elapse(const Duration(milliseconds: 200));
      expect(shown()?.status, ConnectionStatus.connecting);
    });
  });

  test('a failure says what went wrong', () {
    within((FakeAsync async, _Session session, shown) {
      session.current = const VoiceSessionState(
        connectFailed: true,
        connectFailedTarget: VoiceConnectFailedTarget(
          channelId: 'c1',
          failure: VoiceConnectFailure.transportLost,
        ),
      );
      expect(shown()?.status, ConnectionStatus.failed);
      expect(shown()?.failure, VoiceConnectFailure.transportLost);
    });
  });
}
