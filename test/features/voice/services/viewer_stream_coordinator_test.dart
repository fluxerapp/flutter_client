import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/providers/call_display_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stream_view_provider.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_app/features/voice/services/viewer_stream_coordinator.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/models/channel_response.dart';
import 'package:fluxer_dart/models/channel_type.dart';

const VoiceState _self = VoiceState(
  userId: 'me',
  guildId: 'g1',
  channelId: 'c1',
  connectionId: 'mine',
);
const VoiceState _streamer = VoiceState(
  userId: 'u1',
  guildId: 'g1',
  channelId: 'c1',
  connectionId: 'theirs',
  selfStream: true,
);
const VoiceState _stoppedStreamer = VoiceState(
  userId: 'u1',
  guildId: 'g1',
  channelId: 'c1',
  connectionId: 'theirs',
);

const VoiceSessionState _connected = VoiceSessionState(
  isConnected: true,
  guildId: 'g1',
  channelId: 'c1',
  activeConnectionId: 'mine',
);

class _Session extends VoiceSession {
  _Session([this.initial = _connected]);

  final VoiceSessionState initial;
  final List<List<String>> sent = <List<String>>[];

  @override
  VoiceSessionState build() => initial;

  void reconnectAs(String connectionId) =>
      state = state.copyWith(activeConnectionId: connectionId);

  @override
  void updateViewerStreamKeys(List<String> viewerStreamKeys) =>
      sent.add(viewerStreamKeys);
}

class _Participant extends ChangeNotifier implements VoiceMediaParticipant {
  bool sharing = true;

  bool get observed => hasListeners;

  void stopSharing() {
    sharing = false;
    notifyListeners();
  }

  @override
  bool get hasScreenShare => sharing;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Mesh extends Fake implements VoiceMeshTransport {
  _Mesh(this.participant);

  final VoiceMediaParticipant participant;

  @override
  VoiceMediaParticipant? participantFor({
    required VoiceState voice,
    required String userId,
    required String? currentUserId,
    required String? localConnectionId,
  }) => userId == 'u1' ? participant : null;
}

void main() {
  late _Session session;
  late ProviderContainer container;

  void start([_Session? withSession]) {
    session = withSession ?? _Session();
    container = ProviderContainer(
      overrides: [voiceSessionProvider.overrideWith(() => session)],
    );
    addTearDown(container.dispose);
    container.read(viewerStreamCoordinatorProvider);
  }

  VoiceStatesMap voiceStates() => container.read(
    voiceStatesMapProvider(readAccountUserId(container)).notifier,
  );
  void watch(String tileId) =>
      container.read(voiceScreenShareWatchTileProvider.notifier).watch(tileId);
  Set<String> watched() => container.read(voiceScreenShareWatchTileProvider);

  test('reports a watched stream and drops it once it ends', () async {
    start();
    voiceStates().updateBulk(<VoiceState>[_self, _streamer]);
    await pumpEventQueue();
    watch('theirs|screen');
    container.read(voiceCallLayoutProvider.notifier).pin('theirs|screen');
    expect(session.sent, <List<String>>[
      <String>['g1:c1:theirs'],
    ]);

    voiceStates().update(_stoppedStreamer);
    await pumpEventQueue();

    expect(watched(), isEmpty);
    expect(container.read(voiceCallLayoutProvider).pinnedTileId, isNull);
    expect(session.sent.last, isEmpty);
    expect(session.sent, hasLength(2));
  });

  test('tells a stream the streamer ended from one you stopped', () async {
    start();
    container.listen(streamViewProvider, (_, _) {});
    container.read(streamViewProvider.notifier).attachScreen();
    voiceStates().updateBulk(<VoiceState>[_self, _streamer]);
    await pumpEventQueue();

    watch('theirs|screen');
    container
        .read(voiceScreenShareWatchTileProvider.notifier)
        .unwatch('theirs|screen');
    await pumpEventQueue();
    expect(container.read(streamViewProvider).ended, isNull);

    watch('theirs|screen');
    voiceStates().update(_stoppedStreamer);
    await pumpEventQueue();
    expect(container.read(streamViewProvider).ended, (
      tileId: 'theirs|screen',
      userId: 'u1',
    ));
  });

  test('works for the last speaker of a stage', () async {
    start();
    container
        .read(stageChannelIndexProvider(readAccountUserId(container)))
        .replaceGuild('g1', <ChannelResponse>[
          ChannelResponse.fromJson(<String, Object?>{
            'id': 'c1',
            'guild_id': 'g1',
            'name': 'stage',
            'type': ChannelType.guildStageVoice.json,
          }),
        ]);
    voiceStates().updateBulk(<VoiceState>[
      const VoiceState(
        userId: 'me',
        guildId: 'g1',
        channelId: 'c1',
        connectionId: 'mine',
        suppress: true,
      ),
      _streamer,
    ]);
    await pumpEventQueue();
    watch('theirs|screen');
    await pumpEventQueue();
    expect(session.sent.single, <String>['g1:c1:theirs']);

    voiceStates().update(
      const VoiceState(userId: 'u1', guildId: 'g1', connectionId: 'theirs'),
    );
    await pumpEventQueue();

    expect(watched(), isEmpty);
    expect(session.sent.last, isEmpty);
  });

  test('keeps watching while the voice states are being reloaded', () async {
    start();
    voiceStates().updateBulk(<VoiceState>[_self, _streamer]);
    await pumpEventQueue();
    watch('theirs|screen');

    voiceStates().clear();
    await pumpEventQueue();
    expect(watched(), <String>{'theirs|screen'});

    voiceStates().updateBulk(<VoiceState>[_self, _streamer]);
    await pumpEventQueue();
    expect(watched(), <String>{'theirs|screen'});
    expect(session.sent.last, <String>['g1:c1:theirs']);
  });

  test('tells the server again after getting a new connection', () async {
    start();
    voiceStates().updateBulk(<VoiceState>[_self, _streamer]);
    await pumpEventQueue();
    watch('theirs|screen');

    voiceStates().update(
      const VoiceState(
        userId: 'me',
        guildId: 'g1',
        channelId: 'c1',
        connectionId: 'mine-2',
      ),
    );
    session.reconnectAs('mine-2');
    await pumpEventQueue();

    expect(session.sent, <List<String>>[
      <String>['g1:c1:theirs'],
      <String>['g1:c1:theirs'],
    ]);
  });

  test('follows the track when the voice state is not streaming yet', () async {
    final _Participant participant = _Participant();
    addTearDown(participant.dispose);
    start(_Session(_connected.copyWith(transport: _Mesh(participant))));
    voiceStates().updateBulk(<VoiceState>[_self, _stoppedStreamer]);
    await pumpEventQueue();
    watch('theirs|screen');
    await pumpEventQueue();
    expect(watched(), <String>{'theirs|screen'});
    expect(participant.observed, isTrue);

    participant.stopSharing();
    await pumpEventQueue();

    expect(watched(), isEmpty);
    expect(participant.observed, isFalse);
  });

  test('drops your own stream when you hide it', () async {
    start();
    voiceStates().updateBulk(<VoiceState>[
      const VoiceState(
        userId: 'me',
        guildId: 'g1',
        channelId: 'c1',
        connectionId: 'mine',
        selfStream: true,
      ),
    ]);
    await pumpEventQueue();
    watch('mine|screen');
    await pumpEventQueue();
    expect(watched(), <String>{'mine|screen'});

    container
        .read(voiceCallDisplayPreferencesProvider.notifier)
        .setShowOwnScreenShare(value: false);
    await pumpEventQueue();

    expect(watched(), isEmpty);
  });

  test('stops listening when the account closes', () async {
    final _Participant participant = _Participant();
    addTearDown(participant.dispose);
    start(_Session(_connected.copyWith(transport: _Mesh(participant))));
    voiceStates().updateBulk(<VoiceState>[_self, _stoppedStreamer]);
    await pumpEventQueue();
    watch('theirs|screen');
    expect(participant.observed, isTrue);

    container.dispose();

    expect(participant.observed, isFalse);
  });
}
