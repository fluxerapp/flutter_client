import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_signal.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:livekit_client/livekit_client.dart';

import '../../../../helpers/track_snapshots.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const MethodChannel webrtc = MethodChannel('FlutterWebRTC.Method');
  const MethodChannel livekit = MethodChannel('livekit_client');
  final TestDefaultBinaryMessenger messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const CameraCaptureOptions camera = CameraCaptureOptions();
  const CameraCaptureOptions otherCamera = CameraCaptureOptions(
    deviceId: 'other',
  );

  late List<String> log;
  late Map<String, bool> enabled;
  late int streams;
  Completer<void>? captureGate;
  bool failCapture = false;
  late VoiceMeshTransport mesh;

  Map<String, Object?> track(String kind) => <String, Object?>{
    'id': '$kind$streams',
    'label': kind,
    'kind': kind,
    'enabled': true,
  };

  Future<Object?> handle(MethodCall call) async {
    final Object? arguments = call.arguments;
    final Map<Object?, Object?> args = arguments is Map<Object?, Object?>
        ? arguments
        : const <Object?, Object?>{};
    switch (call.method) {
      case 'getUserMedia':
      case 'getDisplayMedia':
        log.add('open');
        await captureGate?.future;
        if (failCapture) {
          throw PlatformException(code: 'failed', message: 'failed');
        }
        streams++;
        final Map<Object?, Object?> constraints =
            args['constraints']! as Map<Object?, Object?>;
        final bool video = constraints['video'] != false;
        final bool audio = constraints['audio'] != false;
        return <String, Object?>{
          'streamId': 'stream$streams',
          'audioTracks': <Object?>[if (audio) track('audio')],
          'videoTracks': <Object?>[if (video) track('video')],
        };
      case 'streamDispose':
        log.add('dispose ${args['streamId']}');
      case 'mediaStreamTrackSetEnable':
        enabled[args['trackId']! as String] = args['enabled']! as bool;
    }
    return null;
  }

  setUp(() {
    log = <String>[];
    enabled = <String, bool>{};
    streams = 0;
    captureGate = null;
    failCapture = false;
    messenger
      ..setMockMethodCallHandler(webrtc, handle)
      ..setMockMethodCallHandler(livekit, (_) async => null);
    mesh = VoiceMeshTransport(
      connectionId: 'conn-self',
      userId: 'u-self',
      guildId: null,
      channelId: 'c1',
      iceServers: const <VoiceIceServer>[],
      sendSignal:
          ({
            required String? guildId,
            required String channelId,
            required String to,
            required Map<String, Object?> data,
          }) => true,
      onRemoteAudioTrack: (_) {},
    );
  });

  tearDown(() async {
    await mesh.close();
    messenger
      ..setMockMethodCallHandler(webrtc, null)
      ..setMockMethodCallHandler(livekit, null);
  });

  Future<void> setMicrophone({required bool enabled}) {
    return mesh.setMicrophoneEnabled(
      enabled: enabled,
      options: const AudioCaptureOptions(),
      engine: const (
        noiseSuppression: EngineNoiseSuppression.rnnoise,
        inputChannels: EngineInputChannels.firstTwo,
        stereo: false,
        systemEffects: false,
      ),
      inputGain: 1,
      maxBitrate: null,
    );
  }

  test('turning the camera off while it opens keeps it off', () async {
    captureGate = Completer<void>();
    final Future<void> opening = mesh.setCamera(camera);
    await pumpEventQueue();
    await mesh.setCamera(null);
    captureGate!.complete();
    await opening;
    expect(mesh.local.hasCamera, isFalse);
    expect(log, contains('dispose stream1'));
  });

  test('turning the camera off and on again leaves it on', () async {
    captureGate = Completer<void>();
    final Future<void> first = mesh.setCamera(camera);
    await pumpEventQueue();
    await mesh.setCamera(null);
    final Future<void> second = mesh.setCamera(camera);
    captureGate!.complete();
    await Future.wait(<Future<void>>[first, second]);
    expect(mesh.local.hasCamera, isTrue);
    expect(log, contains('dispose stream1'));
    expect(log, isNot(contains('dispose stream2')));
  });

  test('the old camera is released before the new one opens', () async {
    await mesh.setCamera(camera);
    log.clear();
    await mesh.applyCameraOptions(otherCamera);
    expect(log, <String>['dispose stream1', 'open']);
    expect(mesh.local.hasCamera, isTrue);
  });

  test('repeated camera options open the camera once', () async {
    await mesh.setCamera(camera);
    log.clear();
    await Future.wait(<Future<void>>[
      mesh.applyCameraOptions(otherCamera),
      mesh.applyCameraOptions(otherCamera),
    ]);
    expect(log.where((String entry) => entry == 'open'), hasLength(1));
  });

  test('the camera counts as on between two queued changes', () async {
    await mesh.setCamera(camera);
    final Future<void> first = mesh.applyCameraOptions(otherCamera);
    final Future<void> second = mesh.applyCameraOptions(camera);
    await first;
    expect(mesh.isCameraOn, isTrue);
    await second;
    expect(mesh.local.hasCamera, isTrue);
    await mesh.setCamera(null);
    expect(mesh.isCameraOn, isFalse);
  });

  test('a failed camera restart reports no camera', () async {
    await mesh.setCamera(camera);
    int notified = 0;
    mesh.local.addListener(() => notified++);
    failCapture = true;
    await expectLater(mesh.restartCamera(camera), throwsA(anything));
    expect(mesh.local.hasCamera, isFalse);
    expect(notified, 1);
    expect(mesh.tracksSnapshot().tracks, isEmpty);
  });

  test('stopping a screen share while it opens keeps it off', () async {
    captureGate = Completer<void>();
    final Future<void> opening = mesh.setScreenShare(
      const ScreenShareCaptureOptions(captureScreenAudio: true),
    );
    await pumpEventQueue();
    await mesh.setScreenShare(null);
    captureGate!.complete();
    await opening;
    expect(mesh.hasScreenShare, isFalse);
    expect(mesh.local.hasScreenShareAudio, isFalse);
    expect(log, contains('dispose stream1'));
  });

  test('screen audio is captured only when asked for', () async {
    await mesh.setScreenShare(const ScreenShareCaptureOptions());
    expect(mesh.hasScreenShare, isTrue);
    expect(mesh.local.hasScreenShareAudio, isFalse);
    await mesh.setScreenShare(
      const ScreenShareCaptureOptions(captureScreenAudio: true),
    );
    expect(mesh.hasScreenShare, isTrue);
    expect(mesh.local.hasScreenShareAudio, isTrue);
  });

  test('close does not wait for a pending capture', () async {
    captureGate = Completer<void>();
    final Future<void> opening = mesh.setCamera(camera);
    await pumpEventQueue();
    await mesh.close();
    captureGate!.complete();
    await opening;
    expect(mesh.local.hasCamera, isFalse);
    expect(log, contains('dispose stream1'));
  });

  test('muting while the microphone opens keeps it muted', () async {
    captureGate = Completer<void>();
    final Future<void> opening = setMicrophone(enabled: true);
    await pumpEventQueue();
    await setMicrophone(enabled: false);
    captureGate!.complete();
    await opening;
    expect(enabled['audio1'], isFalse);
    final VoiceMeshTrackInfo info = mesh.tracksSnapshot().tracks.single;
    expect(info.source, VoiceMeshSource.microphone);
    expect(info.muted, isTrue);
    await setMicrophone(enabled: true);
    expect(enabled['audio1'], isTrue);
    expect(mesh.tracksSnapshot().tracks.single.muted, isFalse);
  });

  test('takes a picture of the shared screen', () async {
    final List<String> requests = recordTrackSnapshots();
    expect(await mesh.snapshotScreenShare(maxLongEdge: 640), isNull);
    await mesh.setScreenShare(const ScreenShareCaptureOptions());
    expect(await mesh.snapshotScreenShare(maxLongEdge: 640), isNotNull);
    expect(requests, <String>['video1:640']);
  });
}
