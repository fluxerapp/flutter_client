import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/domain/connect_failure.dart';
import 'package:fluxer_app/features/voice/domain/connection_display.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/call_notices_provider.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/features/voice/providers/connection_display_provider.dart';
import 'package:fluxer_app/features/voice/providers/connection_volume_provider.dart';
import 'package:fluxer_app/features/voice/providers/direct_connection_provider.dart';
import 'package:fluxer_app/features/voice/providers/direct_consent_provider.dart';
import 'package:fluxer_app/features/voice/providers/engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/expected_engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/priority_speaker_provider.dart';
import 'package:fluxer_app/features/voice/providers/priority_speaking_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_activity_gate_provider.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_app/features/voice/utils/connection/transport_recovery.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/models/channel_response.dart';
import 'package:fluxer_dart/models/channel_type.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/test_l10n.dart';

class _Gateway extends Fake implements GatewayConnection {
  final List<String> streams = <String>[];
  final List<GatewayVoiceStateUpdate> updates = <GatewayVoiceStateUpdate>[];

  @override
  String? get sessionId => 'session';

  final StreamController<GatewayState> _states =
      StreamController<GatewayState>.broadcast();
  GatewayState _state = GatewayState.connected;

  @override
  GatewayState get state => _state;

  set state(GatewayState next) {
    _state = next;
    _states.add(next);
  }

  @override
  Stream<GatewayState> get stateChanges => _states.stream;

  @override
  bool updateVoiceState(GatewayVoiceStateUpdate update) {
    updates.add(update);
    return true;
  }

  @override
  bool watchStream(String streamKey) {
    streams.add('watch:$streamKey');
    return true;
  }

  @override
  bool deleteStream(String streamKey) {
    streams.add('delete:$streamKey');
    return true;
  }
}

class _RecordingSfx extends Fake implements FluxerSFX {
  final List<FluxerSfxClip> played = <FluxerSfxClip>[];

  @override
  Future<void> playOneShot(
    FluxerSfxClip clip, {
    double volume = 0,
    bool ignoreRingerPolicy = false,
  }) async => played.add(clip);
}

class _Permissions extends ChannelPermissionCache {
  void grant(int bits) =>
      state = ChannelPermissionCaches(effective: <String, int>{'2': bits});
}

class _Session extends VoiceSession {
  VoiceSessionState get current => state;
}

const VoiceServerFluxerUpdateEvent _grant = VoiceServerFluxerUpdateEvent(
  token: 'token',
  endpoint: 'wss://voice.example.com',
  connectionId: 'self',
  guildId: '1',
  channelId: '2',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('FlutterWebRTC.Method'),
          (MethodCall call) async => <String, Object?>{'sources': <Object?>[]},
        );
  });

  late FakeBackend backend;
  late _RecordingSfx sfx;
  late _Gateway gateway;
  late ProviderContainer container;
  late _Session session;

  bool engineStarts = true;

  setUp(() {
    engineStarts = true;
    SharedPreferences.setMockInitialValues(const <String, Object>{});
  });

  void open() {
    backend = FakeBackend();
    gateway = _Gateway();
    sfx = _RecordingSfx();
    final EngineClient client = EngineClient(backend, FakeHost());
    container = ProviderContainer(
      overrides: [
        gatewayConnectionProvider.overrideWithValue(gateway),
        fluxerSfxProvider.overrideWithValue(sfx),
        appLocalizationsProvider.overrideWithValue(testL10n),
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        voiceSessionProvider.overrideWith(_Session.new),
        channelPermissionCacheProvider.overrideWith2(
          (String _) => _Permissions(),
        ),
        engineClientProvider.overrideWith(
          (Ref ref) =>
              Future<EngineClient?>.value(engineStarts ? client : null),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.read(currentUserIdProvider.notifier).set('3');
    session = container.read(voiceSessionProvider.notifier) as _Session;
  }

  Future<void> grant() async {
    session.handleVoiceServerFluxerUpdate(_grant);
    await pumpEventQueue();
  }

  Future<void> join() async {
    expect(
      await session.connectToVoiceChannel(guildId: '1', channelId: '2'),
      isTrue,
    );
    await grant();
  }

  void state(String state, [String? reason]) => backend.emit(
    'state',
    <String, Object?>{'state': state, 'reason': reason},
  );

  VoiceConnectFailure? failure() =>
      session.current.connectFailedTarget?.failure;

  test('a grant joins the call on the engine', () async {
    open();
    await join();
    final Map<String, Object?> connect = backend.sent('connect').single;
    expect(connect['endpoint'], 'wss://voice.example.com');
    expect(connect['server_id'], '1');
    expect(connect['channel_id'], '2');
    expect(connect['user_id'], '3');
    expect(connect['session_id'], 'self');
    expect(session.current.isConnected, isFalse);
    expect(session.current.liveKitRoom, isNull);
    state('connected');
    expect(session.current.isConnected, isTrue);
    expect(session.current.activeConnectionId, 'self');
  });

  test('the same grant twice connects once', () async {
    open();
    await join();
    await grant();
    expect(backend.sent('connect'), hasLength(1));
  });

  test('a dropped connection shows as reconnecting until it is back', () async {
    open();
    await join();
    state('connected');
    state('reconnecting');
    expect(session.current.isReconnecting, isTrue);
    state('connected');
    expect(session.current.isReconnecting, isFalse);
    expect(session.current.isConnected, isTrue);
  });

  test('a blocked network fails with its own error', () async {
    open();
    await join();
    state('closed', 'media_unreachable');
    await pumpEventQueue();
    expect(session.current.isConnected, isFalse);
    expect(session.current.errorMessage, kVoiceSessionErrorUdpBlocked);
    expect(failure(), VoiceConnectFailure.mediaUnreachable);
  });

  for (final (String reason, VoiceConnectFailure expected)
      in <(String, VoiceConnectFailure)>[
        ('rejected', VoiceConnectFailure.refused),
        ('ingress_full', VoiceConnectFailure.engineUnavailable),
        ('internal', VoiceConnectFailure.transport),
      ]) {
    test('a join closed with $reason knows what went wrong', () async {
      open();
      await join();
      state('closed', reason);
      await pumpEventQueue();
      expect(failure(), expected);
    });
  }

  test('the panel waits for encryption when others are there', () async {
    open();
    container.listen(connectionDisplayProvider, (_, _) {});
    await join();
    backend.emit('participant_joined', <String, Object?>{
      'user_id': '10',
      'session_id': 'phone',
    });
    state('connected');
    await pumpEventQueue();
    ConnectionStatus? status() =>
        container.read(connectionDisplayProvider)?.status;
    expect(status(), ConnectionStatus.securing);
    backend.emit('encrypted', <String, Object?>{'code': '12345 67890'});
    await Future<void>.delayed(const Duration(milliseconds: 250));
    expect(status(), ConnectionStatus.connected);
    backend.emit('encrypted', <String, Object?>{'code': null});
    await Future<void>.delayed(const Duration(milliseconds: 250));
    expect(status(), ConnectionStatus.connected);
  });

  test('a call with nobody else in it counts as encrypted', () async {
    open();
    container
      ..listen(callPrivacyProvider, (_, _) {})
      ..listen(connectionDisplayProvider, (_, _) {});
    await join();
    CallPrivacy privacy() => container.read(callPrivacyProvider)!;
    expect(privacy().isEncrypted, isFalse);
    state('connected');
    await pumpEventQueue();
    expect(privacy().isAlone, isTrue);
    expect(privacy().isEncrypted, isTrue);
    expect(
      container.read(connectionDisplayProvider)?.status,
      ConnectionStatus.connected,
    );
    backend.emit('participant_joined', <String, Object?>{
      'user_id': '10',
      'session_id': 'phone',
    });
    expect(privacy().isAlone, isFalse);
    expect(privacy().isEncrypted, isFalse);
    backend.emit('encrypted', <String, Object?>{'code': '12345 67890'});
    expect(privacy().isEncrypted, isTrue);
    backend.emit('participant_left', <String, Object?>{'session_id': 'phone'});
    expect(privacy().isAlone, isTrue);
  });

  test('muting the sound of a share reaches the engine', () async {
    open();
    await join();
    await container
        .read(voiceSettingsProvider.notifier)
        .setShareAudioMuted(value: true);
    await pumpEventQueue();
    expect(
      backend
          .sent('set_share_audio_muted')
          .map((Map<String, Object?> command) => command['muted']),
      <Object?>[false, true],
    );
  });

  test('people who speak with priority are known', () async {
    open();
    await join();
    container.listen(speaksWithPriorityProvider('phone'), (_, _) {});
    backend
      ..emit('participant_joined', <String, Object?>{
        'user_id': '10',
        'session_id': 'phone',
      })
      ..emit('priority_speaking', <String, Object?>{
        'session_id': 'phone',
        'speaking': true,
      });
    await pumpEventQueue();
    expect(container.read(speaksWithPriorityProvider('phone')), isTrue);
    expect(container.read(speaksWithPriorityProvider('self')), isFalse);
  });

  test('an engine that cannot start fails the join', () async {
    engineStarts = false;
    open();
    await join();
    expect(backend.sent('connect'), isEmpty);
    expect(session.current.isConnecting, isFalse);
    expect(session.current.errorMessage, kVoiceSessionErrorTransportFailed);
    expect(failure(), VoiceConnectFailure.engine);
    engineStarts = true;
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    await join();
    expect(backend.sent('connect'), hasLength(1));
  });

  test('being removed leaves the call', () async {
    open();
    await join();
    state('connected');
    state('closed', 'removed');
    await pumpEventQueue();
    expect(session.current.isInVoice, isFalse);
    expect(session.current.transport, isNull);
    expect(backend.sent('disconnect').single['connection'], 1);
  });

  test('a stage member speaks only while they hold the role', () async {
    open();
    container.read(stageChannelIndexProvider('3')).replaceGuild(
      '1',
      const <ChannelResponse>[
        ChannelResponse(id: '2', type: ChannelType.guildStageVoice),
      ],
    );
    await join();
    expect(backend.sent('connect').single['stage'], isTrue);
    expect(backend.sent('connect').single['receive_only'], isTrue);
    state('connected');
    void role({required bool speaker}) => session.handleSelfVoiceStateUpdate(
      VoiceState(
        userId: '3',
        guildId: '1',
        channelId: '2',
        connectionId: 'self',
        suppress: !speaker,
      ),
    );
    role(speaker: true);
    role(speaker: false);
    expect(
      <Object?>[
        for (final Map<String, Object?> sent in backend.sent(
          'set_receive_only',
        ))
          sent['receive_only'],
      ],
      <Object?>[false, true],
    );
    await pumpEventQueue();
  });

  test('a speaker who rejoins the stage can speak at once', () async {
    open();
    container.read(stageChannelIndexProvider('3')).replaceGuild(
      '1',
      const <ChannelResponse>[
        ChannelResponse(id: '2', type: ChannelType.guildStageVoice),
      ],
    );
    container
        .read(voiceStatesMapProvider('3').notifier)
        .update(
          const VoiceState(
            userId: '3',
            guildId: '1',
            channelId: '2',
            connectionId: 'self',
          ),
        );
    await join();
    expect(backend.sent('connect').single['receive_only'], isFalse);
  });

  test('a peer to peer grant replaces an engine grant in progress', () async {
    open();
    expect(
      await session.connectToVoiceChannel(guildId: '1', channelId: '2'),
      isTrue,
    );
    session
      ..handleVoiceServerFluxerUpdate(_grant)
      ..handleVoiceServerP2pUpdate(
        const VoiceServerP2pUpdateEvent(
          connectionId: 'self',
          guildId: '1',
          channelId: '2',
          iceServers: <VoiceIceServer>[],
        ),
      );
    await pumpEventQueue();
    expect(backend.sent('connect'), isEmpty);
    expect(session.current.mesh, isNotNull);
  });

  test('stream events reach the call', () async {
    open();
    await join();
    state('connected');
    backend.emit('participant_joined', <String, Object?>{
      'user_id': '10',
      'session_id': 'a',
    });
    session.updateViewerStreamKeys(<String>['1:2:a']);
    expect(gateway.streams, <String>['watch:guild:1:2:10']);
    session
      ..handleStreamCreate(
        const StreamCreateEvent(
          streamKey: 'guild:1:2:10',
          rtcServerId: '9',
          rtcChannelId: '2',
          viewerIds: <String>[],
          paused: false,
        ),
      )
      ..handleStreamServerUpdate(
        const StreamServerUpdateEvent(
          streamKey: 'guild:1:2:10',
          token: 'stream',
          endpoint: 'wss://stream.example.com',
        ),
      );
    expect(backend.sent('connect').last['kind'], 'stream_watch');
    session.handleStreamDelete(
      const StreamDeleteEvent(
        streamKey: 'guild:1:2:10',
        reason: 'stream_ended',
      ),
    );
    expect(backend.sent('disconnect').single['connection'], 2);
  });

  void member(String userId, String sessionId, {bool existing = false}) =>
      backend.emit('participant_joined', <String, Object?>{
        'user_id': userId,
        'session_id': sessionId,
        'existing': existing,
      });

  VoiceServerFluxerUpdateEvent grantWith(String token, {String? endpoint}) =>
      VoiceServerFluxerUpdateEvent(
        token: token,
        endpoint: endpoint,
        connectionId: 'self',
        guildId: '1',
        channelId: '2',
      );

  test('a lost server keeps the call until its replacement arrives', () async {
    open();
    await join();
    state('connected');
    state('reconnecting');
    session.handleVoiceServerFluxerUpdate(grantWith(''));
    await pumpEventQueue();
    expect(session.current.errorMessage, isNull);
    expect(session.current.isReconnecting, isTrue);
    session.handleVoiceServerFluxerUpdate(
      grantWith('next', endpoint: 'wss://other.example.com'),
    );
    await pumpEventQueue();
    expect(backend.sent('disconnect'), isEmpty);
    expect(backend.sent('connect'), hasLength(1));
    final Map<String, Object?> renewed = backend.sent('renew_grant').single;
    expect(renewed['connection'], 1);
    expect(renewed['endpoint'], 'wss://other.example.com');
    expect(renewed['token'], 'next');
    state('connected');
    expect(session.current.isReconnecting, isFalse);
    expect(session.current.isConnected, isTrue);
  });

  test('an expired grant is renewed for the same connection', () async {
    open();
    await join();
    state('connected');
    state('reconnecting');
    gateway.updates.clear();
    backend.emit('grant_expired');
    await pumpEventQueue();
    final GatewayVoiceStateUpdate asked = gateway.updates.single;
    expect(asked.renewsGrant, isTrue);
    expect(asked.connectionId, 'self');
    expect(asked.channelId, '2');
    expect(session.current.isInVoice, isTrue);
    session.handleVoiceServerFluxerUpdate(
      grantWith('next', endpoint: 'wss://voice.example.com'),
    );
    await pumpEventQueue();
    expect(backend.sent('connect'), hasLength(1));
    expect(backend.sent('renew_grant').single['token'], 'next');
  });

  test('of two grants at once only the last one connects', () async {
    open();
    expect(
      await session.connectToVoiceChannel(guildId: '1', channelId: '2'),
      isTrue,
    );
    session
      ..handleVoiceServerFluxerUpdate(_grant)
      ..handleVoiceServerFluxerUpdate(_grant)
      ..handleVoiceServerFluxerUpdate(
        grantWith('next', endpoint: 'wss://other.example.com'),
      );
    await pumpEventQueue();
    expect(backend.sent('connect').single['token'], 'next');
  });

  test('only people who join later make a sound', () async {
    open();
    await join();
    state('connected');
    member('10', 'a', existing: true);
    await pumpEventQueue();
    expect(sfx.played, isNot(contains(FluxerSfxClip.userJoin)));
    member('11', 'b');
    await pumpEventQueue();
    expect(sfx.played, contains(FluxerSfxClip.userJoin));
  });

  Iterable<String> toasts() => <String>[
    for (final ToastEntry entry in container.read(toastProvider))
      if (entry.isVisible) entry.toast.message,
  ];

  group('notices', () {
    void voice(String user, String connection, {List<String>? watches}) =>
        container
            .read(voiceStatesMapProvider('3').notifier)
            .update(
              VoiceState(
                userId: user,
                guildId: '1',
                channelId: '2',
                connectionId: connection,
                selfStream: user == '10',
                viewerStreamKeys: watches ?? const <String>[],
              ),
            );

    Future<void> watchStream() async {
      open();
      container.listen(callPrivacyProvider, (_, _) {});
      await join();
      state('connected');
      member('10', 'a');
      voice('3', 'self');
      voice('10', 'a');
      container
          .read(voiceScreenShareWatchTileProvider.notifier)
          .watch('a|screen');
      session
        ..updateViewerStreamKeys(<String>['1:2:a'])
        ..handleStreamServerUpdate(
          const StreamServerUpdateEvent(
            streamKey: 'guild:1:2:10',
            token: 'stream',
            endpoint: 'wss://stream.example.com',
          ),
        );
      await pumpEventQueue();
    }

    test('a stream that cannot be secured is no longer watched', () async {
      await watchStream();
      backend.emit('state', <String, Object?>{
        'connection': 2,
        'state': 'closed',
        'reason': 'encryption_unsupported',
      });
      expect(toasts(), <String>[testL10n.voiceWatchNotSecured]);
      expect(container.read(voiceScreenShareWatchTileProvider), isEmpty);
    });

    test('the call and each watched stream have a privacy code', () async {
      await watchStream();
      CallPrivacy privacy() => container.read(callPrivacyProvider)!;
      expect(privacy().code, isNull);
      expect(privacy().streams.single.state, StreamPrivacyState.securing);
      backend
        ..emit('encrypted', <String, Object?>{'code': '11111 22222'})
        ..emit('encrypted', <String, Object?>{
          'connection': 2,
          'code': '33333 44444',
        });
      expect(privacy().code, '11111 22222');
      expect(privacy().streams.single.code, '33333 44444');
      expect(privacy().sharesPreviews, isTrue);
      session.updateViewerStreamKeys(const <String>[]);
      expect(privacy().streams.single.state, StreamPrivacyState.notWatched);
      backend.emit('encrypted', <String, Object?>{'code': null});
      expect(privacy().code, isNull);
    });

    test(
      'lowered quality is shown until it is back or the call ends',
      () async {
        open();
        await join();
        state('connected');
        EngineQualityNotice? shown() =>
            container.read(callNoticesProvider).quality;
        backend.emit('quality', <String, Object?>{'notice': 'channel'});
        expect(shown(), EngineQualityNotice.channel);
        container.read(callNoticesProvider.notifier).dismissQuality();
        expect(shown(), isNull);
        backend.emit('quality', <String, Object?>{'notice': 'node_busy'});
        await session.leaveVoice();
        expect(shown(), isNull);
      },
    );

    test('the region and the quality of the call are known', () async {
      open();
      expect(
        await session.connectToVoiceChannel(guildId: '1', channelId: '2'),
        isTrue,
      );
      session.handleVoiceServerFluxerUpdate(
        const VoiceServerFluxerUpdateEvent(
          token: 'token',
          endpoint: 'wss://voice.example.com',
          connectionId: 'self',
          guildId: '1',
          channelId: '2',
          regionId: 'us-east',
        ),
      );
      await pumpEventQueue();
      state('connected');
      backend.emit('stats', <String, Object?>{
        'rtt_ms': 40,
        'packet_loss': 0.5,
      });
      expect(session.current.engine?.region, 'us-east');
      expect(session.current.engine?.quality.packetLoss, 0.5);
      expect(await session.current.engine?.roundTripMs(), 40);
    });
  });

  test('going over the media limit leaves with a reason', () async {
    open();
    await join();
    state('connected');
    state('closed', 'over_limit');
    await pumpEventQueue();
    expect(session.current.isInVoice, isFalse);
    expect(session.current.errorMessage, kVoiceSessionErrorOverLimit);
  });

  test('a member found before the roster arrives gains video later', () async {
    open();
    await join();
    final VoiceMediaParticipant early = session.current.media!.participantFor(
      voice: const VoiceState(userId: '10', connectionId: 'a'),
      userId: '10',
      currentUserId: '3',
      localConnectionId: 'self',
    )!;
    int changes = 0;
    early.addListener(() => changes++);
    state('connected');
    member('10', 'a', existing: true);
    backend.emit('participant_video', <String, Object?>{
      'user_id': '10',
      'session_id': 'a',
      'track': 'camera',
      'active': true,
      'paused': false,
    });
    expect(early.hasCamera, isTrue);
    expect(changes, 1);
  });

  test('stream volume reaches the engine', () async {
    open();
    await join();
    state('connected');
    member('10', 'a', existing: true);
    session.updateViewerStreamKeys(<String>['1:2:a']);
    expect(gateway.streams, <String>['watch:guild:1:2:10']);
    session.handleStreamServerUpdate(
      const StreamServerUpdateEvent(
        streamKey: 'guild:1:2:10',
        token: 'stream',
        endpoint: 'wss://stream.example.com',
      ),
    );
    final Map<String, Object?> volume = backend
        .sent('set_volume')
        .lastWhere(
          (Map<String, Object?> sent) => sent['source'] == 'screen_audio',
        );
    expect(volume['user_id'], '10');
    expect(volume['volume'], greaterThan(0));
  });

  group('controls', () {
    Map<String, Object?> microphone() => backend.sent('set_microphone').last;

    test('a manual threshold runs in the engine', () async {
      open();
      await join();
      state('connected');
      final VoiceSettings settings = container.read(
        voiceSettingsProvider.notifier,
      );
      await settings.setVoiceProcessingMode(VoiceProcessingMode.custom);
      await settings.setVadAutoSensitivity(value: false);
      await settings.setVadThreshold(80);
      await pumpEventQueue();
      expect(microphone()['activity_threshold'], 80);
      expect(microphone()['push_to_talk'], isFalse);
      expect(
        container.read(voiceActivityGateControllerProvider).active,
        isFalse,
      );
      await settings.setVadAutoSensitivity(value: true);
      await pumpEventQueue();
      expect(microphone()['activity_threshold'], isNull);
    });

    test('the priority key works for those allowed to use it', () async {
      open();
      final _Permissions permissions =
          container.read(
                channelPermissionCacheProvider(
                  readAccountUserId(container),
                ).notifier,
              )
              as _Permissions;
      await join();
      state('connected');
      final VoicePrioritySpeaker key = container.read(
        voicePrioritySpeakerProvider.notifier,
      )..setPrioritySpeakerHeld(held: true);
      bool isPriority() => backend
          .sent('set_microphone')
          .any((Map<String, Object?> sent) => sent['priority'] == true);
      expect(isPriority(), isFalse);
      permissions.grant(PermissionBits.speak | PermissionBits.prioritySpeaker);
      await pumpEventQueue();
      expect(microphone()['priority'], isTrue);
      key.setPrioritySpeakerHeld(held: false);
      expect(microphone()['priority'], isFalse);
    });

    test('a member can be louder than 200 percent and off center', () async {
      open();
      await join();
      state('connected');
      member('10', 'phone', existing: true);
      backend.commands.clear();
      final VoiceSettings settings = container.read(
        voiceSettingsProvider.notifier,
      );
      await settings.setParticipantVolume('10', 800);
      await settings.setParticipantBalance('10', -50);
      await pumpEventQueue();
      expect(backend.sent('set_volume').last['volume'], closeTo(8, 0.0001));
      expect(backend.sent('set_balance').last['balance'], -0.5);
      await settings.setParticipantBalance('10', 0);
      await pumpEventQueue();
      expect(backend.sent('set_balance').last['balance'], 0);
    });

    test('streams move to their own output during the call', () async {
      open();
      await join();
      state('connected');
      await pumpEventQueue();
      expect(backend.sent('set_stream_output').last['same_as_voice'], isTrue);
      await container
          .read(voiceSettingsProvider.notifier)
          .setStreamOutputDeviceId(kDefaultVoiceDeviceId);
      await pumpEventQueue();
      expect(backend.sent('set_stream_output').last['same_as_voice'], isFalse);
    });

    test('one device of a member gets its own volume', () async {
      open();
      await join();
      state('connected');
      member('10', 'phone', existing: true);
      member('10', 'laptop', existing: true);
      backend.commands.clear();
      container.read(connectionVolumesProvider.notifier).setVolume('phone', 50);
      List<Object?> volumes() => <Object?>[
        for (final Map<String, Object?> sent in backend.sent('set_volume'))
          (sent['session_id'], sent['volume']),
      ];
      expect(volumes(), <Object?>[(null, 1.0), ('phone', 0.125)]);
      backend.commands.clear();
      await container
          .read(voiceSettingsProvider.notifier)
          .setParticipantLocalMuted('10', muted: true);
      await pumpEventQueue();
      expect(volumes(), <Object?>[(null, 0.0), ('phone', 0.0)]);
    });

    test('the filter choices follow the voice system of the call', () async {
      open();
      expect(
        container.read(noiseSuppressionChoicesProvider),
        contains(NoiseSuppressionBackend.gate),
      );
      await join();
      state('connected');
      final List<NoiseSuppressionBackend> choices = container.read(
        noiseSuppressionChoicesProvider,
      );
      expect(choices, isNot(contains(NoiseSuppressionBackend.gate)));
      expect(choices, isNot(contains(NoiseSuppressionBackend.standard)));
      expect(choices, contains(NoiseSuppressionBackend.rnnoise));
      await session.leaveVoice();
      expect(container.read(expectsEngineProvider), isTrue);
      final SharedPreferences stored = await SharedPreferences.getInstance();
      expect(stored.getBool(kLastCallUsedEngineKey), isTrue);
    });
  });

  for (final String reason in <String>['rejoin', 'session_expired']) {
    test('a call closed with $reason asks for a new connection', () async {
      open();
      await join();
      state('connected');
      gateway.updates.clear();
      state('closed', reason);
      await Future<void>.delayed(
        kVoiceTransportRecoveryDelays.first + const Duration(milliseconds: 400),
      );
      expect(session.current.isInVoice, isTrue);
      expect(session.current.errorMessage, isNull);
      expect(gateway.updates.last.channelId, '2');
      expect(gateway.updates.last.connectionId, isNull);
      session.handleVoiceServerFluxerUpdate(
        const VoiceServerFluxerUpdateEvent(
          token: 'next',
          endpoint: 'wss://voice.example.com',
          connectionId: 'again',
          guildId: '1',
          channelId: '2',
        ),
      );
      await pumpEventQueue();
      expect(backend.sent('connect').last['session_id'], 'again');
      backend.emit('state', <String, Object?>{
        'connection': 2,
        'state': 'connected',
        'reason': null,
      });
      expect(session.current.isConnected, isTrue);
    });
  }

  test('a call that never connected fails instead of retrying', () async {
    open();
    await join();
    state('closed', 'rejoin');
    await pumpEventQueue();
    expect(session.current.errorMessage, kVoiceSessionErrorTransportFailed);
    expect(session.current.transport, isNull);
  });

  test('a grant is asked for once the gateway is back', () async {
    open();
    await join();
    state('connected');
    gateway
      ..updates.clear()
      ..state = GatewayState.reconnecting;
    state('reconnecting');
    backend.emit('grant_expired');
    await pumpEventQueue();
    expect(gateway.updates, isEmpty);
    gateway.state = GatewayState.connected;
    await Future<void>.delayed(
      kVoiceTransportRecoveryDelays.first + const Duration(milliseconds: 100),
    );
    expect(gateway.updates.single.renewsGrant, isTrue);
  });

  test('a connection the gateway forgot joins again at once', () async {
    open();
    await join();
    state('connected');
    state('reconnecting');
    backend.emit('grant_expired');
    await pumpEventQueue();
    gateway.updates.clear();
    session.handleGatewayError(
      const GatewayErrorEvent(
        code: GatewayErrorCodes.voiceConnectionNotFound,
        message: '',
      ),
    );
    await Future<void>.delayed(
      kVoiceTransportRecoveryDelays.first + const Duration(milliseconds: 400),
    );
    expect(gateway.updates.last.channelId, '2');
    expect(gateway.updates.last.connectionId, isNull);
    expect(session.current.isInVoice, isTrue);
  });

  test('watched streams stay open when the call changes servers', () async {
    open();
    await join();
    state('connected');
    member('10', 'a', existing: true);
    session.updateViewerStreamKeys(<String>['1:2:a']);
    gateway.streams.clear();
    session.handleVoiceServerFluxerUpdate(
      grantWith('next', endpoint: 'wss://other.example.com'),
    );
    await pumpEventQueue();
    state('reconnecting');
    state('connected');
    expect(gateway.streams, isEmpty);
    expect(session.current.engine?.watchedSessionIds, <String>{'a'});
  });

  group('direct calls', () {
    Map<String, Object?> consent() => backend.sent('set_direct_consent').last;

    Future<void> joinDirectly() async {
      await session.connectToVoiceChannel(
        guildId: '1',
        channelId: '2',
        p2p: true,
      );
      await grant();
    }

    test('a P2P join agrees to connect directly', () async {
      open();
      await joinDirectly();
      final GatewayVoiceStateUpdate join = gateway.updates.last;
      expect(join.p2p, isTrue);
      expect(consent()['consent'], isTrue);
      expect(consent()['relay_only'], isFalse);
      expect(consent()['seq'], join.p2pSequence);
    });

    test('a standard join does not', () async {
      open();
      container
          .read(directConsentProvider.notifier)
          .joinChannel('2', agreed: true);
      await join();
      expect(gateway.updates.last.p2p, isNull);
      expect(consent()['consent'], isFalse);
    });

    test('trying a failed join again keeps the agreement', () async {
      open();
      await joinDirectly();
      state('closed', 'media_unreachable');
      await pumpEventQueue();
      expect(session.current.connectFailedTarget?.channelId, '2');
      await session.retryFailedVoiceConnection();
      expect(gateway.updates.last.p2p, isTrue);
      expect(container.read(directConsentProvider).isAgreed('2'), isTrue);
    });

    test('the choice can change during the call', () async {
      open();
      await joinDirectly();
      final DirectConsent choice = container.read(
        directConsentProvider.notifier,
      )..setAgreed('2', agreed: false);
      expect(consent()['consent'], isFalse);
      choice.setAgreed('2', agreed: true);
      await choice.setRelayOnly(relayOnly: true);
      expect(consent()['consent'], isTrue);
      expect(consent()['relay_only'], isTrue);
    });

    test('a hidden address stays hidden from the first connection', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        kDirectRelayOnlyKey: true,
      });
      open();
      await joinDirectly();
      expect(backend.sent('set_direct_consent'), hasLength(1));
      expect(consent()['relay_only'], isTrue);
      expect(container.read(directConsentProvider).relayOnly, isTrue);
    });

    for (final (String reason, String error) in <(String, String)>[
      ('direct_unavailable', kVoiceSessionErrorDirectUnavailable),
      ('direct_required', kVoiceSessionErrorP2pNativeRequired),
    ]) {
      test('$reason ends the call with its reason', () async {
        open();
        await joinDirectly();
        state('connected');
        state('closed', reason);
        await pumpEventQueue();
        expect(session.current.isInVoice, isFalse);
        expect(session.current.errorMessage, error);
      });
    }

    test('the state reaches the app', () async {
      open();
      final ProviderSubscription<EngineDirect?> direct = container.listen(
        directConnectionProvider,
        (_, _) {},
      );
      await joinDirectly();
      expect(direct.read(), isNull);
      backend.emit('direct', <String, Object?>{
        'mode': 'direct',
        'relayed': true,
      });
      expect(direct.read()!.isConnected, isTrue);
    });
  });
}
