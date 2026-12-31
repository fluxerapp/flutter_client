import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/desktop/permissions/mac_permissions_controller.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/system_pip_providers.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice/fluxer_voice.dart';
import 'package:fluxer_voice/src/screen_share_service.g.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/testing.dart';
import 'package:livekit_client/livekit_client.dart' show CameraCaptureOptions;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/test_l10n.dart';

class _Gateway extends Fake implements GatewayConnection {
  final List<GatewayVoiceStateUpdate> updates = <GatewayVoiceStateUpdate>[];

  @override
  String? get sessionId => 'session';

  final List<String> deleted = <String>[];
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
  bool createStream({required String channelId, String? guildId}) => true;

  @override
  bool deleteStream(String streamKey) {
    final bool online = state == GatewayState.connected;
    if (online) {
      deleted.add(streamKey);
    }
    return online;
  }
}

class _ShareService extends VoiceScreenShareServiceHostApi {
  final List<String> calls = <String>[];

  @override
  Future<bool> start(NativeScreenShareNotification notification) async {
    calls.add('start');
    return true;
  }

  @override
  Future<void> stop() async => calls.add('stop');
}

class _SilentSfx extends Fake implements FluxerSFX {
  @override
  Future<void> playOneShot(
    FluxerSfxClip clip, {
    double volume = 0,
    bool ignoreRingerPolicy = false,
  }) async {}
}

class _Session extends VoiceSession {
  VoiceSessionState get current => state;
}

const String _ownStream = 'guild:1:2:3';
const Duration _hiddenFor = Duration(milliseconds: 1100);

void main() {
  final TestWidgetsFlutterBinding binding =
      TestWidgetsFlutterBinding.ensureInitialized();

  late FakeHost host;
  late FakeBackend backend;
  late _Gateway gateway;
  late _ShareService service;
  late ProviderContainer container;
  late _Session session;
  late int openedCameras;
  late int connections;
  late FakeAsync time;
  late FluxerDatabase database;

  Map<String, Object?> media(String id) => <String, Object?>{
    'streamId': 'stream-$id',
    'audioTracks': <Object?>[],
    'videoTracks': <Object?>[
      <String, Object?>{
        'id': id,
        'label': id,
        'kind': 'video',
        'enabled': true,
      },
    ],
  };

  void open() {
    host = FakeHost();
    backend = FakeBackend();
    gateway = _Gateway();
    final EngineClient client = EngineClient(backend, host);
    container = ProviderContainer(
      overrides: [
        gatewayConnectionProvider.overrideWithValue(gateway),
        fluxerSfxProvider.overrideWithValue(_SilentSfx()),
        appLocalizationsProvider.overrideWithValue(testL10n),
        fluxerDatabaseProvider.overrideWithValue(database),
        voiceSessionProvider.overrideWith(_Session.new),
        screenShareCapabilityProvider.overrideWith(
          (Ref ref) => Future<bool>.value(true),
        ),
        engineClientProvider.overrideWith(
          (Ref ref) => Future<EngineClient?>.value(client),
        ),
      ],
    );
    container.read(currentUserIdProvider.notifier).set('3');
    session = container.read(voiceSessionProvider.notifier) as _Session;
  }

  setUp(() {
    openedCameras = 0;
    connections = 1;
    database = openTestDatabase();
    SharedPreferences.setMockInitialValues(const <String, Object>{});
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('FlutterWebRTC.Method'),
      (MethodCall call) async => switch (call.method) {
        'getUserMedia' => media('camera-${++openedCameras}'),
        'getDisplayMedia' => media('screen'),
        _ => <String, Object?>{'sources': <Object?>[]},
      },
    );
    final MacPermissionsController permissions = macPermissions;
    addTearDown(() => macPermissions = permissions);
    macPermissions = MacPermissionsController(isSupported: false);
    service = _ShareService();
    FluxerVoiceScreenShareService.instance.debugOverridePlatform(api: service);
  });

  tearDown(FluxerVoiceScreenShareService.instance.debugOverridePlatform);

  EngineTransport engine() => session.current.engine!;

  void foreground({required bool value}) => time.run((_) {
    binding.handleAppLifecycleStateChanged(
      value ? AppLifecycleState.resumed : AppLifecycleState.paused,
    );
    container.read(appUiForegroundProvider.notifier).setResumed(value);
  });

  void ownVoice({bool selfVideo = false}) => container
      .read(voiceStatesMapProvider('3').notifier)
      .update(
        VoiceState(
          userId: '3',
          connectionId: 'self',
          guildId: '1',
          channelId: '2',
          selfVideo: selfVideo,
        ),
      );

  Future<void> settle() async {
    for (int i = 0; i < 20; i++) {
      await pumpEventQueue(times: 2);
      time.elapse(const Duration(milliseconds: 1));
    }
  }

  Future<void> settleUntil(bool Function() done) async {
    for (int i = 0; i < 200 && !done(); i++) {
      await settle();
      await Future<void>.delayed(const Duration(milliseconds: 1));
    }
  }

  Future<void> pass(Duration duration) async {
    time.elapse(duration);
    await settle();
  }

  void inCall(String name, Future<void> Function() body) =>
      test(name, () async {
        time = FakeAsync()
          ..run((_) {
            open();
            container.read(screenShareCapabilityProvider);
            unawaited(
              session.connectToVoiceChannel(guildId: '1', channelId: '2'),
            );
          });
        await settleUntil(() => gateway.updates.isNotEmpty);
        time.run(
          (_) => session.handleVoiceServerFluxerUpdate(
            const VoiceServerFluxerUpdateEvent(
              token: 'token',
              endpoint: 'wss://voice.example.com',
              connectionId: 'self',
              guildId: '1',
              channelId: '2',
            ),
          ),
        );
        await settleUntil(() => session.current.engine != null);
        backend.emit('state', <String, Object?>{'state': 'connected'});
        foreground(value: true);
        await settle();
        await body();
        time.run((_) => container.dispose());
        await pass(const Duration(seconds: 30));
      });

  Future<void> film() async {
    ownVoice(selfVideo: true);
    time.run(
      (_) => unawaited(engine().setCamera(const CameraCaptureOptions())),
    );
    await settleUntil(() => openedCameras == 1);
    await settle();
    expect(openedCameras, 1);
  }

  Future<void> stall({Duration after = const Duration(seconds: 1)}) async {
    host.listener!.onCaptureStalled(1);
    await pass(after);
  }

  Future<void> toggleShare() async {
    time.run(
      (_) => unawaited(
        session.toggleSelfStream(screenShareNotificationText: 'share'),
      ),
    );
    await settle();
  }

  Future<int> connectShare() async {
    session
      ..handleStreamCreate(
        const StreamCreateEvent(
          streamKey: _ownStream,
          rtcServerId: _ownStream,
          rtcChannelId: '77',
          viewerIds: <String>[],
          paused: false,
        ),
      )
      ..handleStreamServerUpdate(
        const StreamServerUpdateEvent(
          streamKey: _ownStream,
          token: 'stream',
          endpoint: 'wss://stream.example.com',
        ),
      );
    connections++;
    backend.emit('state', <String, Object?>{
      'connection': connections,
      'state': 'connected',
    });
    await settle();
    return connections;
  }

  Future<int> share() async {
    await toggleShare();
    final int connection = await connectShare();
    expect(engine().hasScreenShare, isTrue);
    return connection;
  }

  List<String> toasts() => <String>[
    for (final ToastEntry entry in container.read(toastProvider))
      if (entry.isVisible) entry.toast.message,
  ];

  group('a stalled camera', () {
    inCall('restarts at once in the foreground', () async {
      await film();
      await stall();
      expect(openedCameras, 2);
      expect(engine().isCameraOn, isTrue);
      expect(host.log.last, 'startTrack:1:camera-2');
    });

    inCall('waits for the app and for its window', () async {
      await film();
      final VoiceSystemPipActive pip = container.read(
        voiceSystemPipActiveProvider.notifier,
      )..set(active: true);
      foreground(value: false);
      await stall(after: const Duration(minutes: 1));
      foreground(value: true);
      await pass(const Duration(seconds: 1));
      expect(openedCameras, 1);
      time.run((_) => pip.set(active: false));
      await pass(const Duration(seconds: 1));
      expect(openedCameras, 2);
    });

    inCall('comes back while another account is on screen', () async {
      await film();
      time.run(
        (_) =>
            container.read(appUiForegroundProvider.notifier).setResumed(false),
      );
      await stall();
      expect(openedCameras, 2);
    });

    inCall('is turned off when three restarts did not help', () async {
      await film();
      await stall();
      expect(openedCameras, 2);
      await stall();
      expect(openedCameras, 2);
      await pass(const Duration(seconds: 1));
      expect(openedCameras, 3);
      await stall(after: const Duration(seconds: 5));
      expect(openedCameras, 4);
      await stall();
      expect(openedCameras, 4);
      expect(engine().isCameraOn, isFalse);
      expect(gateway.updates.last.selfVideo, isFalse);
    });

    inCall('gets new tries once it delivered again', () async {
      await film();
      for (int i = 0; i < 5; i++) {
        await stall();
        expect(openedCameras, i + 2);
        await pass(const Duration(seconds: 10));
      }
    });

    inCall('stays off when it was turned off meanwhile', () async {
      await film();
      foreground(value: false);
      await stall();
      time.run((_) => unawaited(engine().setCamera(null)));
      await settle();
      foreground(value: true);
      await pass(const Duration(seconds: 10));
      expect(openedCameras, 1);
    });
  });

  group('a shared app', () {
    inCall('that stays hidden is reported once', () async {
      final int connection = await share();
      void visible({required bool value}) =>
          host.listener!.onCaptureVisible(connection, visible: value);
      visible(value: false);
      await pass(const Duration(milliseconds: 500));
      visible(value: true);
      await pass(_hiddenFor);
      expect(toasts(), isEmpty);

      visible(value: false);
      await pass(_hiddenFor);
      expect(toasts(), <String>[testL10n.voiceShareAppHidden]);
      await pass(const Duration(seconds: 10));
      visible(value: false);
      await pass(_hiddenFor);
      expect(toasts(), isEmpty);
    });

    inCall('is reported when the sharer is back in the app', () async {
      final int connection = await share();
      foreground(value: false);
      host.listener!.onCaptureVisible(connection, visible: false);
      await pass(_hiddenFor);
      expect(toasts(), isEmpty);
      foreground(value: true);
      await settle();
      expect(toasts(), <String>[testL10n.voiceShareAppHidden]);
    });
  });

  group('a share the system ends', () {
    void expectStopped() {
      expect(engine().hasScreenShare, isFalse);
      expect(engine().local.hasScreenShare, isFalse);
      expect(gateway.deleted, <String>[_ownStream]);
      expect(service.calls.last, 'stop');
      expect(session.current.errorMessage, isNull);
    }

    inCall('stops in the app and can start again', () async {
      host.listener!.onCaptureEnded(await share());
      await settle();
      expectStopped();
      expect(toasts(), isEmpty);
      await share();
      expect(service.calls.last, 'start');
    });

    inCall('as soon as it is live can start again at once', () async {
      bool ended = false;
      engine().streams.addListener(() {
        if (engine().hasScreenShare && !ended) {
          ended = true;
          host.listener!.onCaptureEnded(connections);
        }
      });
      await toggleShare();
      await connectShare();
      expect(ended, isTrue);
      expectStopped();
      await share();
    });

    inCall('stops while the app is in the background', () async {
      final int connection = await share();
      foreground(value: false);
      host.listener!.onCaptureEnded(connection);
      await settle();
      expectStopped();
    });

    inCall('stops while the call reconnects', () async {
      final int connection = await share();
      backend.emit('state', <String, Object?>{'state': 'reconnecting'});
      host.listener!.onCaptureEnded(connection);
      await settle();
      expectStopped();
    });

    inCall('is withdrawn once the gateway is back', () async {
      final int connection = await share();
      gateway.state = GatewayState.reconnecting;
      host.listener!.onCaptureEnded(connection);
      await settle();
      expect(gateway.deleted, isEmpty);
      gateway.state = GatewayState.connected;
      await settle();
      expectStopped();
    });

    inCall('by locking the phone is explained afterwards', () async {
      final int connection = await share();
      time.run(
        (_) =>
            binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive),
      );
      host.listener!.onCaptureLocked(connection);
      await settle();
      expectStopped();
      expect(toasts(), isEmpty);
      time.run(
        (_) =>
            binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed),
      );
      await settle();
      expect(toasts(), <String>[testL10n.voiceShareEndedLocked]);
    });
  });
}
