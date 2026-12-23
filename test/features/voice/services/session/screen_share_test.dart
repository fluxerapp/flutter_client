import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/services/session/screen_share.dart';
import 'package:fluxer_dart/gateway.dart';

class _RecordingGateway extends GatewayConnection {
  _RecordingGateway()
    : super(
        token: 'test',
        dio: Dio(BaseOptions(baseUrl: 'https://api.test')),
      );

  final List<GatewayVoiceStateUpdate> updates = <GatewayVoiceStateUpdate>[];

  @override
  bool updateVoiceState(GatewayVoiceStateUpdate update) {
    updates.add(update);
    return true;
  }
}

const VoiceSessionState _connected = VoiceSessionState(
  isConnected: true,
  channelId: 'call',
  activeConnectionId: 'local',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'repeated stop and late source selection cannot start capture',
    () async {
      final ScreenShare share = SessionContext(
        read: () => _connected,
        write: (_) => fail('Unexpected state change'),
        ref: () =>
            fail('No permissions or settings needed for a stopped share'),
      ).screenShare;

      await share.setSelfStream(
        enabled: false,
        screenShareNotificationText: '',
      );
      await share.setSelfStream(
        enabled: false,
        screenShareNotificationText: '',
      );
      await share.changeSelfStreamSource(
        source: const ScreenShareSource(
          id: '1',
          name: 'Display',
          kind: ScreenShareSourceKind.screen,
        ),
      );
      expect(share.hasLocalScreenShare(), isFalse);
    },
  );

  test('stop is sent once before the gateway echoes the start', () async {
    final _RecordingGateway gateway = _RecordingGateway();
    addTearDown(gateway.dispose);
    final ProviderContainer container = ProviderContainer(
      overrides: [
        currentUserIdProvider.overrideWithValue('user'),
        gatewayConnectionProvider.overrideWithValue(gateway),
      ],
    );
    addTearDown(container.dispose);

    final VoiceStatesMap states = container.read(
      voiceStatesMapProvider('user').notifier,
    );
    const VoiceState initial = VoiceState(
      userId: 'user',
      connectionId: 'local',
      channelId: 'call',
      selfMute: true,
    );
    states.update(initial);
    final ScreenShare share = container.read(
      Provider<ScreenShare>(
        (Ref ref) => SessionContext(
          read: () => _connected,
          write: (_) => fail('Unexpected state change'),
          ref: () => ref,
        ).screenShare,
      ),
    )..lastReportedSelfStream = true;

    await share.reconcileSelfStreamState(reason: 'stop');
    expect(gateway.updates.single.selfStream, isFalse);
    expect(gateway.updates.single.selfMute, isTrue);
    expect(gateway.updates.single.connectionId, 'local');

    states.update(
      const VoiceState(
        userId: 'user',
        connectionId: 'local',
        channelId: 'call',
        selfMute: true,
        selfStream: true,
      ),
    );
    await share.reconcileSelfStreamState(reason: 'late start');
    states.update(initial);
    await share.reconcileSelfStreamState(reason: 'stop confirmed');
    expect(gateway.updates, hasLength(1));
  });
}
