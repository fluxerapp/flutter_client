import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fluxer_voice_native/src/backend.dart';
import 'package:fluxer_voice_native/src/codec.dart';
import 'package:fluxer_voice_native/src/direct.dart';
import 'package:fluxer_voice_native/src/event.dart';
import 'package:fluxer_voice_native/src/host.dart';
import 'package:fluxer_voice_native/src/identity.dart';
import 'package:fluxer_voice_native/src/microphone.dart';
import 'package:fluxer_voice_native/src/native/engine.dart';
import 'package:fluxer_voice_native/src/probe.dart';
import 'package:fluxer_voice_native/src/sound.dart';
import 'package:fluxer_voice_native/src/video.dart';
import 'package:fluxer_voice_native/src/want.dart';

enum EngineConnectionKind {
  voice('voice'),
  streamPublish('stream_publish'),
  streamWatch('stream_watch');

  const EngineConnectionKind(this.wireName);

  final String wireName;
}

class EngineGrant {
  const EngineGrant({
    required this.kind,
    required this.endpoint,
    required this.token,
    required this.serverId,
    required this.channelId,
    required this.userId,
    required this.sessionId,
    this.stage = false,
    this.receiveOnly = false,
    this.identity,
  });

  final EngineConnectionKind kind;
  final String endpoint;
  final String token;
  final String serverId;
  final String channelId;
  final String userId;
  final String sessionId;
  final bool stage;
  final bool receiveOnly;
  final EngineSavedIdentity? identity;

  EngineGrant renewed({required String endpoint, required String token}) =>
      EngineGrant(
        kind: kind,
        endpoint: endpoint,
        token: token,
        serverId: serverId,
        channelId: channelId,
        userId: userId,
        sessionId: sessionId,
        stage: stage,
        receiveOnly: receiveOnly,
        identity: identity,
      );
}

const int _kScreenLane = 1 << 30;

class EngineSound {
  EngineSound._(this._client, this._id);

  final EngineClient _client;
  final int _id;
  final Completer<void> _ended = Completer<void>();

  Future<void> get ended => _ended.future;

  void setGain(double gain) => _client._send(
    'set_sound_gain',
    <String, Object?>{'sound': _id, 'gain': gain},
  );

  void stop() => _client._send('stop_sound', <String, Object?>{'sound': _id});
}

class EngineClient implements EngineHostListener, EngineVideoViews {
  @visibleForTesting
  EngineClient(
    this._backend,
    this._host, {
    this.videoCodecs = const <EngineCodecSupport>[],
    this.capturesScreen = false,
  }) {
    _host.setListener(this);
    _subscription = _backend.events.listen((Map<String, Object?> json) {
      final EngineEvent? event = EngineEvent.parse(json);
      if (event is EngineViewSizeEvent) {
        onViewSize(event.viewId, event.width, event.height);
      } else if (event is EngineSoundEndedEvent) {
        _sounds.remove(event.sound)?._ended.complete();
      } else if (event is EngineInputChannelsEvent) {
        _channelCounts.remove(event.device)?.complete(event.channels);
      } else if (event is EngineVerificationCodeEvent) {
        _comparisons.remove(event.request)?.complete(event.code);
      } else if (event != null) {
        _events.add(event);
      }
    });
  }

  static bool get isSupported => NativeVoiceEngine.isSupported;

  static Future<EngineClient?>? _shared;

  static Future<EngineClient?> shared() => _shared ??= _openShared();

  static Future<EngineClient?> _openShared() async {
    EngineClient? client;
    try {
      return client = await _open();
    } finally {
      if (client == null) {
        _shared = null;
      }
    }
  }

  static Future<EngineClient?> _open() async {
    final EngineHost host = NativeHost();
    if (!isSupported || !await host.prepare()) {
      return null;
    }
    final NativeVoiceEngine? engine = NativeVoiceEngine.open();
    if (engine == null) {
      return null;
    }
    try {
      await host.attach(engine.address);
    } on Object {
      engine.dispose();
      rethrow;
    }
    return EngineClient(
      engine,
      host,
      videoCodecs: await deviceVideoCodecs(),
      capturesScreen: await host.capturesScreen(),
    );
  }

  final EngineBackend _backend;
  final EngineHost _host;
  final List<EngineCodecSupport> videoCodecs;
  final bool capturesScreen;
  EngineEncoderPreference screenEncoder = EngineEncoderPreference.automatic;
  final Map<int, EngineVideo> _views = <int, EngineVideo>{};
  final Map<int, (int, int)> _earlySizes = <int, (int, int)>{};
  final StreamController<EngineEvent> _events =
      StreamController<EngineEvent>.broadcast(sync: true);
  late final StreamSubscription<Map<String, Object?>> _subscription;
  final Map<int, EngineSound> _sounds = <int, EngineSound>{};
  final Map<String?, Completer<int?>> _channelCounts =
      <String?, Completer<int?>>{};
  final Map<int, Completer<String?>> _comparisons = <int, Completer<String?>>{};
  int _lastConnection = 0;
  int _lastComparison = 0;
  int _lastSound = 0;

  Stream<EngineEvent> get events => _events.stream;

  int _audioUse = 0;
  bool _audioHeld = false;

  int startAudio({required bool speaker}) {
    final int use = ++_audioUse;
    if (_host.hasAudioSession) {
      unawaited(_startAudio(use, speaker: speaker));
    } else if (_audioHeld) {
      setAudioHeld(held: false);
    }
    return use;
  }

  Future<void> _startAudio(int use, {required bool speaker}) async {
    _setAudioActive(active: false);
    final bool active = await _host.startAudio(speaker: speaker);
    if (use == _audioUse) {
      _setAudioActive(active: active);
    }
  }

  Future<void> stopAudio(int use) async {
    if (use == _audioUse && _host.hasAudioSession) {
      await _host.stopAudio();
    }
  }

  @override
  void onAudioActive({required bool active}) => _setAudioActive(active: active);

  @override
  void onCaptureEnded(int connection) =>
      _events.add(EngineCaptureEndedEvent(connection: connection));

  @override
  void onCaptureLocked(int connection) => _events.add(
    EngineCaptureEndedEvent(connection: connection, locked: true),
  );

  @override
  void onCaptureStalled(int connection) =>
      _events.add(EngineCaptureStalledEvent(connection: connection));

  @override
  void onCaptureVisible(int connection, {required bool visible}) => _events.add(
    EngineCaptureVisibilityEvent(connection: connection, visible: visible),
  );

  int _microphoneSession = 0;

  int? get microphoneSession =>
      _microphoneSession == 0 ? null : _microphoneSession;

  @override
  void onMicrophoneSession(int session) {
    if (session != _microphoneSession) {
      _microphoneSession = session;
      _events.add(EngineMicrophoneSessionEvent(session: session));
    }
  }

  @override
  void onViewSize(int viewId, int width, int height) {
    if (_views[viewId] case final EngineVideo video) {
      video.setSize(width, height);
    } else {
      _earlySizes[viewId] = (width, height);
    }
  }

  @override
  Future<int> openView(EngineVideo video) async {
    final int viewId = await _host.createView(
      video.connection,
      video.sessionId,
    );
    _views[viewId] = video;
    if (_earlySizes.remove(viewId) case (final int width, final int height)) {
      video.setSize(width, height);
    }
    return viewId;
  }

  @override
  Future<void> closeView(int viewId) async {
    _views.remove(viewId);
    await _host.disposeView(viewId);
    _earlySizes.remove(viewId);
  }

  void _setAudioActive({required bool active}) {
    _send('set_audio_active', <String, Object?>{'active': active});
  }

  void setAudioHeld({required bool held}) {
    _audioHeld = held;
    _setAudioActive(active: !held);
  }

  static int screenLaneOf(int connection) => connection | _kScreenLane;

  int connect(EngineGrant grant) {
    final int connection = ++_lastConnection;
    _send('connect', <String, Object?>{
      'connection': connection,
      'kind': grant.kind.wireName,
      'endpoint': grant.endpoint,
      'token': grant.token,
      'server_id': grant.serverId,
      'channel_id': grant.channelId,
      'user_id': grant.userId,
      'session_id': grant.sessionId,
      'stage': grant.stage,
      'receive_only': grant.receiveOnly,
      'video_codecs': videoCodecs.offered(screenEncoder),
      'screen_encoder': screenEncoder.name,
      if (grant.kind == EngineConnectionKind.voice)
        'screen_connection': screenLaneOf(connection),
      if (grant.identity case final EngineSavedIdentity identity)
        'identity': <String, Object?>{
          'private_key': identity.privateKey,
          'session_id': identity.sessionId,
        },
    });
    return connection;
  }

  void renewGrant(
    int connection, {
    required String endpoint,
    required String token,
  }) {
    _send('renew_grant', <String, Object?>{
      'connection': connection,
      'endpoint': endpoint,
      'token': token,
    });
  }

  void disconnect(int connection) {
    _send('disconnect', <String, Object?>{'connection': connection});
  }

  void setMicrophone(MicrophoneState microphone) {
    _send('set_microphone', microphone.toJson());
  }

  void restartMicrophone() =>
      _send('restart_microphone', const <String, Object?>{});

  void setInputMeter({required bool enabled}) {
    _send('set_input_meter', <String, Object?>{'enabled': enabled});
  }

  void setShareAudioMuted({required bool muted}) {
    _send('set_share_audio_muted', <String, Object?>{'muted': muted});
  }

  void setDeafened({required bool deafened}) {
    _send('set_deafened', <String, Object?>{'deafened': deafened});
  }

  void setMicTest(MicrophoneState microphone, {required double monitorGain}) {
    _send('set_mic_test', <String, Object?>{
      'microphone': microphone.toJson(),
      'monitor_gain': monitorGain,
    });
  }

  void stopMicTest() => _send('stop_mic_test', const <String, Object?>{});

  void setInputDevice(
    String? label, {
    EngineInputChannels channels = EngineInputChannels.firstTwo,
  }) {
    _send('set_input_device', <String, Object?>{
      'device': label,
      'channels': channels.wireName,
    });
  }

  Future<int?> countInputChannels(String? label) {
    if (_channelCounts[label] case final Completer<int?> counting) {
      return counting.future;
    }
    final Completer<int?> counting = _channelCounts[label] = Completer<int?>();
    _send('count_input_channels', <String, Object?>{'device': label});
    return counting.future;
  }

  Future<String?> verificationCode({
    required String userId,
    required String publicKey,
    required String peerUserId,
    required String peerPublicKey,
  }) {
    final int request = ++_lastComparison;
    final Completer<String?> comparing = _comparisons[request] =
        Completer<String?>();
    _send('compare_identities', <String, Object?>{
      'request': request,
      'user_id': userId,
      'public_key': publicKey,
      'peer_user_id': peerUserId,
      'peer_public_key': peerPublicKey,
    });
    return comparing.future;
  }

  void setOutputDevice(String? label) {
    _send('set_output_device', <String, Object?>{'device': label});
  }

  void setStreamOutput(String? label, {required bool sameAsVoice}) {
    _send('set_stream_output', <String, Object?>{
      'same_as_voice': sameAsVoice,
      'device': label,
    });
  }

  void setBalance(String userId, double balance) {
    _send('set_balance', <String, Object?>{
      'user_id': userId,
      'balance': balance,
    });
  }

  void setVolume({
    required String userId,
    required EngineAudioSource source,
    required double volume,
    String? sessionId,
  }) {
    _send('set_volume', <String, Object?>{
      'user_id': userId,
      'session_id': ?sessionId,
      'source': switch (source) {
        EngineAudioSource.microphone => 'microphone',
        EngineAudioSource.screenAudio => 'screen_audio',
      },
      'volume': volume,
    });
  }

  EngineSound? playSound(SoundClip clip, {required double gain}) {
    final EngineSound sound = EngineSound._(this, ++_lastSound);
    if (!_backend.playSound(sound._id, clip, gain)) {
      return null;
    }
    _sounds[sound._id] = sound;
    return sound;
  }

  void setReceiveOnly(int connection, {required bool receiveOnly}) {
    _send('set_receive_only', <String, Object?>{
      'connection': connection,
      'receive_only': receiveOnly,
    });
  }

  void setDirectConsent(int connection, EngineDirectConsent consent) {
    _send('set_direct_consent', <String, Object?>{
      'connection': connection,
      'consent': consent.consent,
      'relay_only': consent.relayOnly,
      'seq': consent.sequence,
    });
  }

  void setVideoWants(int connection, List<EngineVideoWant> wants) {
    _send('set_video_wants', <String, Object?>{
      'connection': connection,
      'wants': <Map<String, Object?>>[
        for (final EngineVideoWant want in wants) want.toJson(),
      ],
    });
  }

  void setVideoPublished(int connection, {required bool published}) {
    _send('set_video_published', <String, Object?>{
      'connection': connection,
      'published': published,
    });
  }

  EngineVideo openVideo(int connection, String sessionId) => EngineVideo(
    views: this,
    connection: connection,
    sessionId: sessionId,
  );

  Future<void> startTrack(
    int connection,
    String trackId,
    CaptureSettings settings,
  ) => _host.startTrack(connection, trackId, settings);

  Future<bool> requestScreen() => _host.requestScreen();

  Future<void> startScreen(int connection, CaptureSettings settings) =>
      _host.startScreen(connection, settings);

  Future<void> updateCapture(int connection, CaptureSettings settings) =>
      _host.updateCapture(connection, settings);

  Future<void> moveCapture(int from, int to) => _host.moveCapture(from, to);

  Future<void> stopCapture(int connection) => _host.stopCapture(connection);

  Future<VideoSnapshot?> snapshotScreen(
    int connection, {
    required int maxLongEdge,
  }) => _host.snapshotScreen(connection, maxLongEdge: maxLongEdge);

  void _send(String type, Map<String, Object?> body) {
    _backend.send(<String, Object?>{'type': type, ...body});
  }

  Future<void> dispose() async {
    await _subscription.cancel();
    _host.setListener(null);
    _views.clear();
    for (final EngineSound sound in _sounds.values) {
      sound._ended.complete();
    }
    _sounds.clear();
    for (final Completer<int?> counting in _channelCounts.values) {
      counting.complete(null);
    }
    _channelCounts.clear();
    for (final Completer<String?> comparing in _comparisons.values) {
      comparing.complete(null);
    }
    _comparisons.clear();
    await _host.detach();
    _backend.dispose();
    await _events.close();
  }
}
