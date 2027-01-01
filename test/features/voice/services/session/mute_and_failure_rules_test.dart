import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/connect_failed_target.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/testing.dart';

import '../../../../helpers/open_test_database.dart';

class _RecordingGateway extends Fake implements GatewayConnection {
  final List<GatewayVoiceStateUpdate> sent = <GatewayVoiceStateUpdate>[];

  @override
  GatewayState get state => GatewayState.connected;

  @override
  bool updateVoiceState(GatewayVoiceStateUpdate update) {
    sent.add(update);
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

class _SeededSession extends VoiceSession {
  VoiceSessionState get seeded => state;
  set seeded(VoiceSessionState value) => state = value;
}

const VoiceSessionState _inCall = VoiceSessionState(
  isConnected: true,
  guildId: 'g1',
  channelId: 'v1',
  activeConnectionId: 'c1',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _RecordingGateway gateway;
  late _RecordingSfx sfx;
  late ProviderContainer container;
  late _SeededSession session;

  setUp(() {
    gateway = _RecordingGateway();
    sfx = _RecordingSfx();
    final FluxerDatabase database = openTestDatabase();
    container = ProviderContainer(
      overrides: [
        gatewayConnectionProvider.overrideWithValue(gateway),
        fluxerSfxProvider.overrideWithValue(sfx),
        fluxerDatabaseProvider.overrideWithValue(database),
        voiceSessionProvider.overrideWith(_SeededSession.new),
      ],
    );
    addTearDown(container.dispose);
    container.read(currentUserIdProvider.notifier).set('me');
    session = container.read(voiceSessionProvider.notifier) as _SeededSession;
  });

  VoiceSessionState state() => session.seeded;

  EngineTransport openTransport() {
    final EngineClient client = EngineClient(FakeBackend(), FakeHost());
    final EngineTransport transport = EngineTransport(
      client: client,
      grant: testGrant(),
      observer: RecordingObserver(),
      streamGateway: FakeStreamGateway(),
    )..call.connect();
    addTearDown(() async {
      await transport.close();
      await client.dispose();
    });
    return transport;
  }

  test('undeafening keeps a system call mute without saving it', () async {
    session.seeded = _inCall;
    await session.setSelfMute(isMuted: true);
    await session.toggleSelfDeafen();
    await session.toggleSelfDeafen();

    expect(gateway.sent.last.selfDeaf, isFalse);
    expect(gateway.sent.last.selfMute, isTrue);
    expect(container.read(localVoiceStateProvider).selfMute, isFalse);
  });

  test('undeafening restores an open microphone', () async {
    session.seeded = _inCall;
    await session.toggleSelfDeafen();
    expect(gateway.sent.last.selfMute, isTrue);
    await session.toggleSelfDeafen();

    expect(gateway.sent.last.selfDeaf, isFalse);
    expect(gateway.sent.last.selfMute, isFalse);
  });

  test('unmuting while deafened also undeafens', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    session.seeded = _inCall;
    await session.toggleSelfDeafen();
    await session.toggleSelfMute();

    expect(gateway.sent.last.selfDeaf, isFalse);
    expect(gateway.sent.last.selfMute, isFalse);
  });

  test('unmuting on Android covers a microphone allowed late', () async {
    final TestDefaultBinaryMessenger messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const MethodChannel permissions = MethodChannel(
      'flutter.baseflow.com/permissions/methods',
    );
    const MethodChannel service = MethodChannel(
      'fluxer_app/voice_task_removed',
    );
    final List<String> calls = <String>[];
    messenger
      ..setMockMethodCallHandler(permissions, (_) async => 1)
      ..setMockMethodCallHandler(service, (MethodCall call) async {
        calls.add(call.method);
        return null;
      });
    addTearDown(() {
      messenger
        ..setMockMethodCallHandler(permissions, null)
        ..setMockMethodCallHandler(service, null);
    });
    session.seeded = _inCall;
    await session.toggleSelfMute();
    expect(calls, isEmpty);
    await session.toggleSelfMute();

    expect(calls, <String>['microphoneWanted']);
  });

  test('each mute toggle plays one sound', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    session.seeded = _inCall;
    await session.toggleSelfMute();
    await session.toggleSelfMute();
    await pumpEventQueue();

    expect(sfx.played, <FluxerSfxClip>[
      FluxerSfxClip.mute,
      FluxerSfxClip.unmute,
    ]);
  });

  test('the system mute tone is off before the microphone opens', () async {
    final List<MethodCall> calls = <MethodCall>[];
    final TestDefaultBinaryMessenger messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const MethodChannel channel = MethodChannel('FlutterWebRTC.Method');
    messenger.setMockMethodCallHandler(channel, (MethodCall call) async {
      calls.add(call);
      return <String, Object?>{'sources': <Object?>[]};
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final EngineTransport transport = openTransport();
    session.seeded = _inCall.copyWith(transport: transport);
    await session.setSelfMute(isMuted: true);
    expect(calls, isEmpty);
    await session.setSelfMute(isMuted: false);

    final Iterable<Object?> modes = calls
        .where((MethodCall call) => call.method == 'setMicrophoneMuteMode')
        .map(
          (MethodCall call) =>
              (call.arguments as Map<Object?, Object?>)['mode'],
        );
    expect(modes, Platform.isMacOS ? <String>['inputMixer'] : isEmpty);
    expect(transport.call.microphone.muted, isFalse);
  });

  for (final (TargetPlatform platform, bool warns, bool detects)
      in <(TargetPlatform, bool, bool)>[
        (TargetPlatform.android, true, true),
        (TargetPlatform.android, false, false),
        (TargetPlatform.iOS, true, false),
      ]) {
    test('${platform.name} detects muted speech: $detects', () async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await container
          .read(voiceSettingsProvider.notifier)
          .setWarnWhenTalkingMuted(value: warns);
      final EngineTransport transport = openTransport();
      session.seeded = _inCall.copyWith(transport: transport);
      await session.setSelfMute(isMuted: true);
      expect(transport.call.microphone.detectsMutedSpeech, detects);
      expect(transport.call.microphone.open, isFalse);
    });
  }

  test('a mute right after an unmute is not dropped', () async {
    session.seeded = _inCall;
    await session.setSelfMute(isMuted: true);
    await session.setSelfMute(isMuted: false);
    await session.setSelfMute(isMuted: true);

    expect(
      gateway.sent.map((GatewayVoiceStateUpdate u) => u.selfMute).toList(),
      <bool>[true, false, true],
    );
  });

  test('dismissing a failed join keeps a call that is live', () {
    session
      ..seeded = _inCall.copyWith(
        connectFailed: true,
        connectFailedTarget: const VoiceConnectFailedTarget(
          channelId: 'v0',
          guildId: 'g1',
        ),
      )
      ..dismissFailedVoiceConnection();

    expect(state().connectFailed, isFalse);
    expect(state().channelId, 'v1');
    expect(state().isInVoice, isTrue);
  });

  test('dismissing a failed join clears the channel', () {
    session
      ..seeded = const VoiceSessionState(
        channelId: 'v1',
        connectFailed: true,
        errorMessage: kVoiceSessionErrorTransportFailed,
      )
      ..dismissFailedVoiceConnection();

    expect(state().channelId, isNull);
    expect(state().errorMessage, isNull);
  });

  test('dismissing an error while reconnecting keeps the call', () {
    session
      ..seeded = const VoiceSessionState(
        isConnecting: true,
        isReconnecting: true,
        channelId: 'v1',
        errorMessage: kVoiceSessionErrorMicPublish,
      )
      ..clearError();

    expect(state().errorMessage, isNull);
    expect(state().isConnecting, isTrue);
    expect(state().channelId, 'v1');
  });

  test(
    'deafening from an open microphone is saved for the next join',
    () async {
      session.seeded = _inCall;
      await session.toggleSelfDeafen();

      expect(container.read(localVoiceStateProvider).selfDeaf, isTrue);
    },
  );
}
