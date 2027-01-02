import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/src/backend.dart';
import 'package:fluxer_voice_native/src/host.dart';

class FakeBackend implements EngineBackend {
  final StreamController<Map<String, Object?>> _events =
      StreamController<Map<String, Object?>>.broadcast(sync: true);
  final List<Map<String, Object?>> commands = <Map<String, Object?>>[];

  @override
  int get address => 1;

  @override
  Stream<Map<String, Object?>> get events => _events.stream;

  @override
  bool send(Map<String, Object?> command) {
    commands.add(command);
    return true;
  }

  bool playsSounds = true;
  final List<(int, SoundClip, double)> sounds = <(int, SoundClip, double)>[];

  @override
  bool playSound(int sound, SoundClip clip, double gain) {
    if (playsSounds) {
      sounds.add((sound, clip, gain));
    }
    return playsSounds;
  }

  void emit(String type, [Map<String, Object?> body = const {}]) =>
      _events.add(<String, Object?>{'type': type, 'connection': 1, ...body});

  Iterable<Map<String, Object?>> sent(String type) =>
      commands.where((Map<String, Object?> command) => command['type'] == type);

  @override
  void dispose() {
    unawaited(_events.close());
  }
}

class FakeHost implements EngineHost {
  final List<String> log = <String>[];
  EngineHostListener? listener;
  Error? startError;
  Error? viewError;
  int _lastView = 0;

  @override
  void setListener(EngineHostListener? listener) => this.listener = listener;

  @override
  Future<bool> prepare() async => true;

  @override
  Future<void> attach(int engine) async => log.add('attach');

  @override
  Future<void> detach() async => log.add('detach');

  @override
  bool hasAudioSession = false;
  bool audioStarts = true;

  @override
  Future<bool> startAudio({required bool speaker}) async {
    log.add('startAudio:$speaker');
    return audioStarts;
  }

  @override
  Future<void> stopAudio() async => log.add('stopAudio');

  @override
  Future<int> createView(int connection, String sessionId) async {
    final Error? error = viewError;
    if (error != null) {
      throw error;
    }
    log.add('createView:$connection:$sessionId');
    return ++_lastView;
  }

  @override
  Future<void> disposeView(int viewId) async => log.add('disposeView:$viewId');

  @override
  Future<void> startTrack(
    int connection,
    String trackId,
    CaptureSettings settings,
  ) async {
    final Error? error = startError;
    if (error != null) {
      throw error;
    }
    log.add(
      <Object>[
        'startTrack',
        connection,
        trackId,
        ?settings.audioTrackId,
      ].join(':'),
    );
  }

  @override
  Future<bool> capturesScreen() async => false;

  @override
  Future<bool> requestScreen() async => true;

  @override
  Future<void> startScreen(int connection, CaptureSettings settings) async =>
      log.add('startScreen:$connection:${settings.shareAudio}');

  @override
  Future<void> updateCapture(int connection, CaptureSettings settings) async =>
      log.add('updateCapture:$connection:${settings.bitrate}');

  @override
  Future<void> moveCapture(int from, int to) async =>
      log.add('moveCapture:$from:$to');

  @override
  Future<void> stopCapture(int connection) async =>
      log.add('stopCapture:$connection');

  VideoSnapshot? snapshot;

  @override
  Future<VideoSnapshot?> snapshotScreen(
    int connection, {
    required int maxLongEdge,
  }) async {
    log.add('snapshotScreen:$connection:$maxLongEdge');
    return snapshot;
  }
}

const List<EngineCodecSupport> testVideoCodecs = <EngineCodecSupport>[
  EngineCodecSupport(
    EngineVideoCodec.vp8,
    softwareEncoder: true,
    softwareDecoder: true,
  ),
  EngineCodecSupport(EngineVideoCodec.vp9, softwareDecoder: true),
  EngineCodecSupport(
    EngineVideoCodec.h264,
    hardwareEncoder: true,
    hardwareDecoder: true,
  ),
];

class FakeStreamGateway implements EngineStreamGateway {
  final List<String> log = <String>[];
  bool online = true;

  @override
  bool create() {
    log.add('create');
    return online;
  }

  @override
  void delete(String streamKey) => log.add('delete:$streamKey');

  @override
  bool watch(String streamKey) {
    log.add('watch:$streamKey');
    return online;
  }

  @override
  bool ping(String streamKey) {
    log.add('ping:$streamKey');
    return online;
  }
}

class RecordingStreamObserver implements EngineStreamObserver {
  final List<String> log = <String>[];

  @override
  void onShareEnded(EngineShareEnd end) => log.add('share:${end.name}');

  @override
  void onWatchFailed(String ownerSessionId, {required bool secured}) =>
      log.add('watch:$ownerSessionId:$secured');
}

class FakeScreenCapture implements EngineScreenCapture {
  FakeScreenCapture({this.failure});

  final Error? failure;
  Completer<void>? ready;
  final List<String> log = <String>[];
  VoidCallback? onEnded;

  @override
  Future<void> start(int connection, {required VoidCallback onEnded}) async {
    final Error? error = failure;
    if (error != null) {
      throw error;
    }
    await ready?.future;
    this.onEnded = onEnded;
    log.add('start:$connection');
  }

  @override
  Future<void> stop() async => log.add('stop');
}

class RecordingObserver implements EngineCallObserver {
  final List<String> log = <String>[];

  @override
  void onConnected() => log.add('connected');

  @override
  void onReconnecting() => log.add('reconnecting');

  @override
  void onReconnected() => log.add('reconnected');

  @override
  void onGrantExpired() => log.add('grant_expired');

  @override
  void onClosed(EngineCloseReason reason) => log.add('closed:${reason.name}');

  @override
  void onAudioFault(EngineAudioFault fault) => log.add('fault:${fault.name}');

  @override
  void onCameraEncodeFailed() => log.add('camera_encode_failed');

  @override
  void onQualityNotice(EngineQualityNotice notice) =>
      log.add('quality:${notice.name}');

  @override
  void onIdentity(EngineIdentity identity) =>
      log.add('identity:${identity.publicKey}');

  @override
  void onParticipantJoined(
    EngineParticipant participant, {
    required bool existing,
  }) => log.add('${existing ? 'present' : 'joined'}:${participant.userId}');

  @override
  void onParticipantLeft(EngineParticipant participant) =>
      log.add('left:${participant.userId}');
}

EngineGrant testGrant({bool stage = false}) => EngineGrant(
  kind: EngineConnectionKind.voice,
  endpoint: 'wss://voice.example.com',
  token: 'token',
  serverId: '1',
  channelId: '2',
  userId: '3',
  sessionId: 'self',
  stage: stage,
  receiveOnly: stage,
);
