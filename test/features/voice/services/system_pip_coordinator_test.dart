import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' show MediaStreamTrack;
import 'package:fluxer_app/features/ui/voice/video_view.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_app/features/voice/providers/pip_actions_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/system_pip_providers.dart';
import 'package:fluxer_app/features/voice/services/system_pip_coordinator.dart';
import 'package:fluxer_app/features/voice/utils/media/video_claims.dart';
import 'package:fluxer_app/features/voice/utils/pip/video_surface_registry.dart';
import 'package:fluxer_voice/fluxer_voice.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/testing.dart';
import 'package:livekit_client/livekit_client.dart';

class _FakeMediaStreamTrack extends Fake implements MediaStreamTrack {
  @override
  String? get id => 'track-1';
}

class _FakeVideoTrack extends Fake implements VideoTrack {
  @override
  String? get sid => 'sid-1';

  @override
  MediaStreamTrack get mediaStreamTrack => _FakeMediaStreamTrack();
}

class _FakeParticipant extends ChangeNotifier implements VoiceMediaParticipant {
  _FakeParticipant([this.video]);

  VoiceVideo? video;
  VideoQuality? wanted;

  @override
  String get identity => 'remote';

  @override
  String? get userId => '2';

  @override
  bool get hasCamera => video != null;

  @override
  VoiceVideo? get cameraTrack => video;

  @override
  bool get hasScreenShare => false;

  @override
  VoiceVideo? get screenShareTrack => null;

  @override
  bool get hasSeparateScreenShareAudio => false;

  @override
  bool get hasScreenShareAudio => false;

  @override
  AudioTrack? get screenShareAudioTrack => null;

  @override
  VideoDimensions? get screenShareDimensions => null;

  @override
  Iterable<AudioTrack> get voiceAudioTracks => const <AudioTrack>[];

  @override
  bool get directConnectionFailed => false;

  @override
  Future<void> setVideoWanted(
    TrackSource source, {
    required bool wanted,
    VideoQuality? quality,
  }) async => this.wanted = wanted ? quality : null;

  @override
  Future<void> setScreenShareAudioWanted({required bool wanted}) async {}
}

class _RecordingPipApi extends VoicePipHostApi {
  final List<String> calls = <String>[];
  final List<NativePipConfig> configs = <NativePipConfig>[];

  @override
  Future<bool> isSupported() async => true;

  @override
  Future<void> arm(NativePipConfig config) async {
    calls.add('arm');
    configs.add(config);
  }

  @override
  Future<void> disarm() async => calls.add('disarm');

  @override
  Future<void> stop() async => calls.add('stop');
}

class _TestTarget extends Notifier<VoiceSystemPipTarget?> {
  @override
  VoiceSystemPipTarget? build() => null;

  VoiceSystemPipTarget? get target => state;

  set target(VoiceSystemPipTarget? target) => state = target;
}

class _TestActions extends Notifier<List<NativePipAction>> {
  @override
  List<NativePipAction> build() => const <NativePipAction>[];

  void show(NativePipActionKind kind) =>
      state = <NativePipAction>[NativePipAction(kind: kind, label: kind.name)];
}

class _RecordingSession extends VoiceSession {
  final List<String> log = <String>[];

  @override
  VoiceSessionState build() => const VoiceSessionState();

  @override
  bool wantsMute = false;

  @override
  bool wantsDeafen = false;

  @override
  Future<void> toggleSelfMute() async {
    wantsMute = !wantsMute;
    log.add(wantsMute ? 'mute' : 'unmute');
  }

  @override
  Future<void> toggleSelfDeafen() async {
    wantsDeafen = !wantsDeafen;
    log.add(wantsDeafen ? 'deafen' : 'undeafen');
  }

  @override
  Future<void> leaveVoice({bool endCall = true}) async => log.add('leave');
}

const Duration _flush = Duration(milliseconds: 1);

final _testTargetProvider =
    NotifierProvider<_TestTarget, VoiceSystemPipTarget?>(_TestTarget.new);

final _testActionsProvider =
    NotifierProvider<_TestActions, List<NativePipAction>>(_TestActions.new);

void main() {
  late _RecordingPipApi api;
  late StreamController<NativePipEvent> events;
  late ProviderContainer container;

  setUp(() {
    api = _RecordingPipApi();
    events = StreamController<NativePipEvent>.broadcast();
    FluxerVoicePip.instance.debugOverridePlatform(
      api: api,
      events: () => events.stream,
    );
    container = ProviderContainer(
      overrides: [
        voiceSystemPipTargetProvider.overrideWith(
          (Ref ref) => ref.watch(_testTargetProvider),
        ),
        pipActionsProvider.overrideWith(
          (Ref ref) => ref.watch(_testActionsProvider),
        ),
        voiceSessionProvider.overrideWith(_RecordingSession.new),
        voiceSystemPipCoordinatorProvider.overrideWith((Ref ref) {
          final VoiceSystemPipCoordinator coordinator =
              VoiceSystemPipCoordinator(ref, enabled: true);
          ref.onDispose(coordinator.dispose);
          return coordinator;
        }),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    VoiceVideoSurfaceRegistry.instance.debugClear();
    VoiceVideoClaims.debugResetBackgroundFocus();
    FluxerVoicePip.instance.debugOverridePlatform();
    await events.close();
  });

  testWidgets('a read-only coordinator still arms when the target appears', (
    WidgetTester tester,
  ) async {
    container.read(voiceSystemPipCoordinatorProvider);
    await tester.pump(_flush);
    expect(api.calls, isEmpty);

    container.read(_testTargetProvider.notifier).target = VoiceSystemPipTarget(
      tileId: 'conn|camera',
      participant: _FakeParticipant(WebRtcVoiceVideo(_FakeVideoTrack())),
      isScreenShare: false,
      isSharing: true,
    );
    await tester.pump(_flush);

    expect(api.calls, <String>['arm']);
    expect(api.configs.single.source.trackId, 'track-1');

    container.read(_testTargetProvider.notifier).target = null;
    await tester.pump(_flush);
    expect(api.calls, <String>['arm', 'disarm']);
  });

  testWidgets('entering pip locks the tile and leaving clears it', (
    WidgetTester tester,
  ) async {
    container.read(voiceSystemPipCoordinatorProvider);
    container.read(_testTargetProvider.notifier).target = VoiceSystemPipTarget(
      tileId: 'conn|camera',
      participant: _FakeParticipant(WebRtcVoiceVideo(_FakeVideoTrack())),
      isScreenShare: false,
      isSharing: true,
    );
    await tester.pump(_flush);

    events.add(NativePipEvent(active: true, restoreRequested: false));
    await tester.pump(_flush);
    expect(container.read(voiceSystemPipActiveProvider), isTrue);
    expect(container.read(voiceSystemPipLockedTileProvider), 'conn|camera');

    events.add(NativePipEvent(active: false, restoreRequested: false));
    await tester.pump(_flush);
    expect(container.read(voiceSystemPipActiveProvider), isFalse);
    expect(container.read(voiceSystemPipLockedTileProvider), isNull);
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('pip closes when the target video goes away', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant(
      WebRtcVoiceVideo(_FakeVideoTrack()),
    );
    container.read(voiceSystemPipCoordinatorProvider);
    container.read(_testTargetProvider.notifier).target = VoiceSystemPipTarget(
      tileId: 'conn|camera',
      participant: participant,
      isScreenShare: false,
      isSharing: true,
    );
    await tester.pump(_flush);
    events.add(NativePipEvent(active: true, restoreRequested: false));
    await tester.pump(_flush);

    participant
      ..video = null
      ..notifyListeners();
    await tester.pump(kVoiceSystemPipSyncDebounce);
    await tester.pump(kVoiceSystemPipTargetLossGrace * 2);
    expect(api.calls, <String>['arm']);

    container.read(_testTargetProvider.notifier).target = VoiceSystemPipTarget(
      tileId: 'conn|camera',
      participant: participant,
      isScreenShare: false,
      isSharing: false,
    );
    await tester.pump(kVoiceSystemPipTargetLossGrace);
    expect(api.calls, <String>['arm', 'stop']);

    events.add(NativePipEvent(active: false, restoreRequested: false));
    await tester.pump(_flush);
    expect(api.calls, <String>['arm', 'stop', 'disarm']);
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('pip survives a short loss of the video', (
    WidgetTester tester,
  ) async {
    final WebRtcVoiceVideo video = WebRtcVoiceVideo(_FakeVideoTrack());
    final _FakeParticipant participant = _FakeParticipant(video);
    container.read(voiceSystemPipCoordinatorProvider);
    container.read(_testTargetProvider.notifier).target = VoiceSystemPipTarget(
      tileId: 'conn|camera',
      participant: participant,
      isScreenShare: false,
      isSharing: true,
    );
    await tester.pump(_flush);
    events.add(NativePipEvent(active: true, restoreRequested: false));
    await tester.pump(_flush);

    participant
      ..video = null
      ..notifyListeners();
    await tester.pump(kVoiceSystemPipSyncDebounce);
    await tester.pump(kVoiceSystemPipVideoLossGrace ~/ 2);
    participant
      ..video = video
      ..notifyListeners();
    await tester.pump(kVoiceSystemPipSyncDebounce);
    await tester.pump(kVoiceSystemPipVideoLossGrace);
    expect(api.calls, <String>['arm']);

    participant
      ..video = null
      ..notifyListeners();
    await tester.pump(kVoiceSystemPipSyncDebounce);
    await tester.pump(kVoiceSystemPipVideoLossGrace);
    expect(api.calls, <String>['arm', 'stop']);
    events.add(NativePipEvent(active: false, restoreRequested: false));
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('buttons follow the call while pip is open and act on it', (
    WidgetTester tester,
  ) async {
    container.read(voiceSystemPipCoordinatorProvider);
    container.read(_testTargetProvider.notifier).target = VoiceSystemPipTarget(
      tileId: 'conn|camera',
      participant: _FakeParticipant(WebRtcVoiceVideo(_FakeVideoTrack())),
      isScreenShare: false,
      isSharing: true,
    );
    await tester.pump(_flush);
    events.add(NativePipEvent(active: true, restoreRequested: false));
    await tester.pump(_flush);
    container
        .read(_testActionsProvider.notifier)
        .show(NativePipActionKind.mute);
    await tester.pump(_flush);
    expect(api.configs.last.actions?.single.kind, NativePipActionKind.mute);

    for (final NativePipActionKind kind in NativePipActionKind.values) {
      events
        ..add(
          NativePipEvent(active: false, restoreRequested: false, action: kind),
        )
        ..add(
          NativePipEvent(active: false, restoreRequested: false, action: kind),
        );
    }
    await tester.pump(_flush);
    final _RecordingSession session =
        container.read(voiceSessionProvider.notifier) as _RecordingSession;
    expect(session.log, <String>[
      'mute',
      'unmute',
      'deafen',
      'undeafen',
      'leave',
      'leave',
    ]);
    expect(container.read(voiceSystemPipActiveProvider), isTrue);
    events.add(NativePipEvent(active: false, restoreRequested: false));
    await tester.pump(const Duration(seconds: 2));
  });

  group('engine video', () {
    late FakeHost host;
    late EngineClient client;

    void open() {
      host = FakeHost();
      client = EngineClient(FakeBackend(), host);
    }

    void target(_FakeParticipant participant) {
      container
          .read(_testTargetProvider.notifier)
          .target = VoiceSystemPipTarget(
        tileId: 'conn|camera',
        participant: participant,
        isScreenShare: false,
        isSharing: true,
      );
    }

    testWidgets('arms with the shape and place of the tile', (
      WidgetTester tester,
    ) async {
      open();
      VoiceVideoSurfaceRegistry.instance.enabled = true;
      final EngineVideo video = client.openVideo(4, 'a:b');
      container.read(voiceSystemPipCoordinatorProvider);
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 200,
              height: 200,
              child: VoiceVideoView(
                video: EngineVoiceVideo(video),
                fit: VideoViewFit.contain,
                mirrorMode: VideoViewMirrorMode.off,
              ),
            ),
          ),
        ),
      );
      target(_FakeParticipant(EngineVoiceVideo(video)));
      await tester.pump(_flush);
      expect(
        api.configs.last.source.kind,
        NativePipVideoSourceKind.engineVideo,
      );
      expect(api.configs.last.source.trackId, '4:a:b');

      host.listener!.onViewSize(1, 640, 1280);
      await tester.pump(kVoiceSystemPipSyncDebounce);
      final NativePipConfig config = api.configs.last;
      expect(config.aspectWidth / config.aspectHeight, 0.5);
      expect(config.sourceRect?.left, 50);
      expect(config.sourceRect?.width, 100);
      expect(config.sourceRect?.height, 200);

      events.add(NativePipEvent(active: true, restoreRequested: false));
      await tester.pump(_flush);
      host.listener!.onViewSize(1, 1280, 640);
      await tester.pump(kVoiceSystemPipSyncDebounce);
      final NativePipConfig turned = api.configs.last;
      expect(turned.aspectWidth / turned.aspectHeight, 2);
      expect(turned.sourceRect, config.sourceRect);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(kVoiceSystemPipSyncDebounce);
      expect(api.configs.last, turned);

      events.add(NativePipEvent(active: false, restoreRequested: false));
      await tester.pump(_flush);
      await tester.pump(kVoiceSystemPipSyncDebounce);
      expect(api.configs.last.sourceRect, isNull);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('an open pip follows the call to its next connection', (
      WidgetTester tester,
    ) async {
      open();
      final _FakeParticipant participant = _FakeParticipant(
        EngineVoiceVideo(client.openVideo(4, 'a')),
      );
      container.read(voiceSystemPipCoordinatorProvider);
      target(participant);
      await tester.pump(_flush);
      events.add(
        NativePipEvent(
          active: true,
          restoreRequested: false,
          width: 200,
          height: 120,
        ),
      );
      await tester.pump(_flush);
      expect(participant.wanted, VideoQuality.LOW);

      participant
        ..video = EngineVoiceVideo(client.openVideo(5, 'a'))
        ..notifyListeners();
      await tester.pump(kVoiceSystemPipSyncDebounce);
      expect(api.configs.last.source.trackId, '5:a');
      expect(api.calls, isNot(contains('stop')));

      events.add(NativePipEvent(active: false, restoreRequested: false));
      await tester.pump(const Duration(seconds: 3));
    });
  });
}
