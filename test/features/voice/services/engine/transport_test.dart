import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/testing.dart';
import 'package:livekit_client/livekit_client.dart';

import '../../../../helpers/track_snapshots.dart';

const AudioCaptureOptions _capture = AudioCaptureOptions(
  echoCancellation: false,
  autoGainControl: false,
);

const VoiceEngineCapture _engine = (
  noiseSuppression: EngineNoiseSuppression.rnnoise,
  inputChannels: EngineInputChannels.firstTwo,
  stereo: false,
  systemEffects: false,
);

const VoiceEngineCapture _studio = (
  noiseSuppression: EngineNoiseSuppression.system,
  inputChannels: EngineInputChannels.second,
  stereo: true,
  systemEffects: true,
);

Map<String, Object?> _track(String kind) => <String, Object?>{
  'id': 'shared-$kind',
  'label': kind,
  'kind': kind,
  'enabled': true,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('FlutterWebRTC.Method'),
          (MethodCall call) async => switch (call.method) {
            'getDisplayMedia' => <String, Object?>{
              'streamId': 'display',
              'audioTracks': <Object?>[_track('audio')],
              'videoTracks': <Object?>[_track('video')],
            },
            _ => <String, Object?>{'sources': <Object?>[]},
          },
        );
  });

  late FakeBackend backend;
  late FakeHost host;
  late FakeStreamGateway gateway;
  late EngineClient client;
  late EngineTransport transport;

  setUp(() {
    backend = FakeBackend();
    host = FakeHost();
    gateway = FakeStreamGateway();
    client = EngineClient(backend, host, videoCodecs: testVideoCodecs);
    transport = EngineTransport(
      client: client,
      grant: testGrant(),
      observer: RecordingObserver(),
      streamGateway: gateway,
    )..call.connect();
  });

  tearDown(() async {
    await transport.close();
    await client.dispose();
  });

  void join(String userId, String sessionId) => backend.emit(
    'participant_joined',
    <String, Object?>{'user_id': userId, 'session_id': sessionId},
  );

  void camera(String sessionId, {required bool active}) =>
      backend.emit('participant_video', <String, Object?>{
        'user_id': '10',
        'session_id': sessionId,
        'track': 'camera',
        'active': active,
        'paused': false,
      });

  VoiceMediaParticipant? find(String userId, String connectionId) =>
      transport.participantFor(
        voice: VoiceState(userId: userId, connectionId: connectionId),
        userId: userId,
        currentUserId: '3',
        localConnectionId: 'self',
      );

  test('finds members by connection and keeps their identity', () {
    join('10', 'a');
    expect(transport.participantCount, 2);
    expect(find('3', 'self'), same(transport.local));
    expect(find('10', 'a')?.userId, '10');
    expect(find('10', 'a'), same(find('10', 'a')));
    expect(find('10', 'early'), same(find('10', 'early')));
    expect(find('10', 'early')?.hasCamera, isFalse);
    expect(transport.participantCount, 2);
  });

  test('microphone settings reach the engine', () async {
    await transport.setMicrophoneEnabled(
      enabled: true,
      options: _capture,
      engine: _engine,
      inputGain: 1.5,
      maxBitrate: 96000,
    );
    final Map<String, Object?> sent = backend.sent('set_microphone').last;
    expect(sent['enabled'], isTrue);
    expect(sent['muted'], isFalse);
    expect(sent['echo_cancellation'], isFalse);
    expect(sent['auto_gain'], isFalse);
    expect(sent['noise_suppression'], 'rnnoise');
    expect(sent['gain'], 1.5);
    expect(sent['bitrate'], 96000);
    await transport.setMicrophoneEnabled(
      enabled: false,
      options: _capture,
      engine: _engine,
      inputGain: 1.5,
      maxBitrate: 96000,
    );
    expect(backend.sent('set_microphone').last['muted'], isTrue);
  });

  test('a new noise filter reaches the open microphone', () async {
    await transport.setMicrophoneEnabled(
      enabled: true,
      options: _capture,
      engine: _engine,
      inputGain: 1,
      maxBitrate: null,
    );
    await transport.refreshMicrophone(
      options: _capture,
      engine: _studio,
      inputGain: 1,
    );
    final Map<String, Object?> sent = backend.sent('set_microphone').last;
    expect(sent['noise_suppression'], 'system');
    expect(sent['stereo'], isTrue);
    expect(sent['system_effects'], isTrue);
    expect(backend.sent('set_input_device').last['channels'], 'second');
  });

  test('the microphone restarts only when asked to', () async {
    await transport.setMicrophoneEnabled(
      enabled: true,
      options: _capture,
      engine: _engine,
      inputGain: 1,
      maxBitrate: null,
    );
    Future<void> refresh({required bool reopen}) => transport.refreshMicrophone(
      options: _capture,
      engine: _engine,
      inputGain: 1,
      reopen: reopen,
    );
    await refresh(reopen: false);
    expect(backend.sent('restart_microphone'), isEmpty);
    await refresh(reopen: true);
    expect(backend.sent('restart_microphone'), hasLength(1));
  });

  test('streams follow the voice output until they get their own', () async {
    await transport.selectStreamOutput(kSameAsVoiceDeviceId);
    await transport.selectStreamOutput(kDefaultVoiceDeviceId);
    expect(
      <Object?>[
        for (final Map<String, Object?> sent in backend.sent(
          'set_stream_output',
        ))
          (sent['same_as_voice'], sent['device']),
      ],
      <Object?>[(true, null), (false, null)],
    );
  });

  test('muting wins over an unmute that is still opening', () async {
    final Future<void> opening = transport.setMicrophoneEnabled(
      enabled: true,
      options: _capture,
      engine: _engine,
      inputGain: 1,
      maxBitrate: null,
    );
    await transport.setMicrophoneEnabled(
      enabled: false,
      options: _capture,
      engine: _engine,
      inputGain: 1,
      maxBitrate: null,
    );
    await opening;
    expect(transport.call.microphone.muted, isTrue);
  });

  test('cameras are requested together while tiles show them', () async {
    List<List<Object?>> sent() => <List<Object?>>[
      for (final Map<String, Object?> command in backend.sent(
        'set_video_wants',
      ))
        command['wants']! as List<Object?>,
    ];
    join('10', 'a');
    join('11', 'b');
    camera('a', active: true);
    final VoiceMediaParticipant first = find('10', 'a')!;
    final VoiceMediaParticipant second = find('11', 'b')!;
    expect(first.cameraTrack, isA<EngineVoiceVideo>());
    expect(first.cameraTrack, first.cameraTrack);
    for (final VoiceMediaParticipant member in <VoiceMediaParticipant>[
      first,
      second,
    ]) {
      await member.setVideoWanted(
        TrackSource.camera,
        wanted: true,
        quality: VideoQuality.LOW,
      );
    }
    await pumpEventQueue();
    expect(sent().single, <Object?>[
      <String, Object?>{'user_id': '10', 'session_id': 'a', 'quality': 25},
      <String, Object?>{'user_id': '11', 'session_id': 'b', 'quality': 25},
    ]);
    await first.setVideoWanted(TrackSource.camera, wanted: false);
    await second.setVideoWanted(TrackSource.camera, wanted: false);
    await pumpEventQueue();
    expect(sent(), hasLength(2));
    expect(sent().last, isEmpty);
  });

  test('a member notifies when their camera changes', () {
    join('10', 'a');
    final VoiceMediaParticipant member = find('10', 'a')!;
    int changes = 0;
    void onChanged() => changes++;
    member.addListener(onChanged);
    camera('a', active: true);
    expect(changes, 1);
    expect(member.hasCamera, isTrue);
    camera('a', active: false);
    expect(changes, 2);
    expect(member.hasCamera, isFalse);
    member.removeListener(onChanged);
  });

  test('watching a member opens their stream', () {
    join('10', 'a');
    transport.watchStreams(<String>{'a', 'gone'});
    expect(gateway.log, <String>['watch:guild:1:2:10']);
    expect(find('10', 'a')!.hasScreenShare, isFalse);
    transport.streams.onServerUpdate(
      streamKey: 'guild:1:2:10',
      token: 'stream',
      endpoint: 'wss://stream.example.com',
    );
    backend.emit('participant_video', <String, Object?>{
      'connection': 2,
      'user_id': '10',
      'session_id': 'a',
      'track': 'screen',
      'active': true,
      'paused': false,
    });
    expect(find('10', 'a')!.hasScreenShare, isTrue);
    expect(find('10', 'a')!.screenShareTrack, isA<EngineVoiceVideo>());
    transport.watchStreams(<String>{});
    expect(gateway.log.last, 'delete:guild:1:2:10');
    expect(find('10', 'a')!.hasScreenShare, isFalse);
  });

  test('your own share from another device plays on that device only', () {
    join('3', 'laptop');
    join('3', 'tablet');
    transport.watchStreams(<String>{'laptop'});
    expect(gateway.log, <String>['watch:guild:1:2:3']);
    transport.streams.onServerUpdate(
      streamKey: 'guild:1:2:3',
      token: 'stream',
      endpoint: 'wss://stream.example.com',
    );
    backend.emit('participant_video', <String, Object?>{
      'connection': 2,
      'user_id': '3',
      'session_id': 'laptop',
      'track': 'screen',
      'active': true,
      'paused': false,
    });
    expect(find('3', 'laptop')!.hasScreenShare, isTrue);
    expect(find('3', 'tablet')!.hasScreenShare, isFalse);
    expect(transport.local.hasScreenShare, isFalse);
    expect(transport.hasScreenShare, isFalse);
  });

  test('a shared screen brings its audio along', () async {
    final Future<bool> shared = transport.setScreenShare(
      const ScreenShareCaptureOptions(captureScreenAudio: true),
      shareAudio: true,
    );
    await pumpEventQueue();
    transport.streams.onServerUpdate(
      streamKey: 'guild:1:2:3',
      token: 'token',
      endpoint: 'wss://voice.example.com',
    );
    backend.emit('state', <String, Object?>{
      'connection': 2,
      'state': 'connected',
    });
    await shared;
    expect(host.log, contains('startTrack:2:shared-video:shared-audio'));
  });

  test('the host captures the screen and its audio where it can', () async {
    final EngineClient client = EngineClient(
      backend,
      host,
      videoCodecs: testVideoCodecs,
      capturesScreen: true,
    );
    final EngineTransport transport = EngineTransport(
      client: client,
      grant: testGrant(),
      observer: RecordingObserver(),
      streamGateway: gateway,
    )..call.connect();
    addTearDown(() async {
      await transport.close();
      await client.dispose();
    });
    final Future<bool> shared = transport.setScreenShare(
      const ScreenShareCaptureOptions(useiOSBroadcastExtension: true),
      shareAudio: true,
    );
    await pumpEventQueue();
    transport.streams.onServerUpdate(
      streamKey: 'guild:1:2:3',
      token: 'token',
      endpoint: 'wss://voice.example.com',
    );
    backend.emit('state', <String, Object?>{
      'connection': 2,
      'state': 'connected',
    });
    expect(await shared, isFalse);
    expect(host.log, contains('startScreen:2:true'));
    expect(
      host.log.where((String entry) => entry.startsWith('startTrack')),
      isEmpty,
    );

    client.onCaptureEnded(2);
    await pumpEventQueue();
    expect(transport.hasScreenShare, isFalse);
    expect(host.log, contains('stopCapture:2'));
  });

  test('asks the host for a screen that is shared without a track', () async {
    host.snapshot = VideoSnapshot(
      width: 1,
      height: 1,
      rotation: 0,
      pixels: Uint8List(4),
    );
    final Future<void> published = transport.streams.publish(
      FakeScreenCapture(),
    );
    await pumpEventQueue();
    transport.streams.onServerUpdate(
      streamKey: 'guild:1:2:3',
      token: 'token',
      endpoint: 'wss://voice.example.com',
    );
    backend.emit('state', <String, Object?>{
      'connection': 2,
      'state': 'connected',
    });
    await published;

    expect(
      await transport.snapshotScreenShare(maxLongEdge: 640),
      same(host.snapshot),
    );
    expect(host.log.last, 'snapshotScreen:2:640');
  });

  test('takes a picture of the shared screen', () async {
    final List<String> requests = recordTrackSnapshots();
    expect(await transport.snapshotScreenShare(maxLongEdge: 640), isNull);

    final Future<bool> shared = transport.setScreenShare(
      const ScreenShareCaptureOptions(),
    );
    await pumpEventQueue();
    transport.streams.onServerUpdate(
      streamKey: 'guild:1:2:3',
      token: 'token',
      endpoint: 'wss://voice.example.com',
    );
    backend.emit('state', <String, Object?>{
      'connection': 2,
      'state': 'connected',
    });
    await shared;
    expect(await transport.snapshotScreenShare(maxLongEdge: 640), isNotNull);
    expect(requests, <String>['shared-video:640']);
  });

  test('streams are watched as their owners join', () {
    transport.watchStreams(<String>{'a'});
    expect(gateway.log, isEmpty);
    join('10', 'a');
    transport.refreshWatched();
    expect(gateway.log, <String>['watch:guild:1:2:10']);
  });

  test('opening the microphone always names its device', () async {
    for (int calls = 0; calls < 2; calls++) {
      await transport.setMicrophoneEnabled(
        enabled: true,
        options: _capture,
        engine: _engine,
        inputGain: 1,
        maxBitrate: null,
      );
    }
    expect(backend.sent('set_input_device'), hasLength(2));
  });

  test('closing mutes, leaves streams and disconnects', () async {
    join('10', 'a');
    transport.watchStreams(<String>{'a'});
    await transport.close();
    expect(backend.sent('set_microphone').last['enabled'], isFalse);
    expect(backend.sent('disconnect').single['connection'], 1);
    expect(gateway.log.last, 'delete:guild:1:2:10');
  });
}
