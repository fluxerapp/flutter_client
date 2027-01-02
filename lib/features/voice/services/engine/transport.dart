// ignore_for_file: document_ignores, implementation_imports

import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/services/capture_queue.dart';
import 'package:fluxer_app/features/voice/services/engine/microphone_processing.dart';
import 'package:fluxer_app/features/voice/services/engine/participant.dart';
import 'package:fluxer_app/features/voice/utils/audio/engine_device_names.dart';
import 'package:fluxer_app/features/voice/utils/media/camera_resolution_presets.dart';
import 'package:fluxer_app/features/voice/utils/media/track_snapshot.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/broadcast_request.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_labels.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_target.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:livekit_client/src/managers/broadcast_manager.dart';

const Duration _kBroadcastTimeout = Duration(minutes: 1);

class EngineTransport implements VoiceTransport {
  EngineTransport({
    required EngineClient client,
    required EngineGrant grant,
    required EngineCallObserver observer,
    required EngineStreamGateway streamGateway,
    EngineStreamObserver? streamObserver,
  }) : this._(
         client: client,
         call: EngineCall(client: client, grant: grant, observer: observer),
         streamGateway: streamGateway,
         streamObserver: streamObserver,
       );

  EngineTransport._({
    required EngineClient client,
    required this.call,
    required EngineStreamGateway streamGateway,
    required EngineStreamObserver? streamObserver,
  }) : _client = client,
       streams = EngineStreams(
         client: client,
         voice: call.grant,
         gateway: streamGateway,
         voiceConnection: () => call.connection,
         observer: streamObserver,
       );

  final EngineClient _client;
  final EngineCall call;
  final EngineStreams streams;

  late final EngineMediaParticipant _local = EngineMediaParticipant(
    call.local,
    streams,
    localCamera: () => _camera,
    localScreen: () => _screen?.track,
  );
  final Expando<EngineMediaParticipant> _participants =
      Expando<EngineMediaParticipant>('engineMediaParticipants');
  final Map<String, int> _cameraWants = <String, int>{};
  Timer? _wantsTimer;
  final CaptureQueue _cameraQueue = CaptureQueue();
  final CaptureQueue _screenQueue = CaptureQueue();
  bool _microphoneWanted = false;
  LocalVideoTrack? _camera;
  String? region;
  CameraCaptureOptions? _cameraOptions;
  Set<String> _watched = const <String>{};
  _ScreenCapture? _screen;

  EngineMediaParticipant _wrap(EngineParticipant participant) =>
      _participants[participant] ??= EngineMediaParticipant(
        participant,
        streams,
        onCameraWanted: _setCameraWanted,
      );

  void _setCameraWanted(String sessionId, int? quality) {
    if (quality == null) {
      _cameraWants.remove(sessionId);
    } else {
      _cameraWants[sessionId] = quality;
    }
    _wantsTimer ??= Timer(Duration.zero, () {
      _wantsTimer = null;
      call.setCameraWants(_cameraWants);
    });
  }

  @override
  void addListener(VoidCallback listener) => call.addListener(listener);

  @override
  void removeListener(VoidCallback listener) => call.removeListener(listener);

  @override
  String get connectionId => call.grant.sessionId;

  @override
  String get channelId => call.grant.channelId;

  @override
  VoiceMediaParticipant get local => _local;

  @override
  bool get isConnected => call.state == EngineConnectionState.connected;

  @override
  bool get isReconnecting => call.state == EngineConnectionState.reconnecting;

  @override
  int get participantCount => call.remote.length + 1;

  @override
  Set<String> get speakingKeys => call.speaking.toSet();

  @override
  bool get isCameraOn => _cameraOptions != null;

  @override
  bool get hasScreenShare => streams.isPublishing;

  @override
  bool get serverAnnouncesScreenShare => true;

  @override
  Iterable<VoiceMediaParticipant> get participants => <VoiceMediaParticipant>[
    local,
    ...call.remote.values.map(_wrap),
  ];

  @override
  VoiceMediaParticipant? participantFor({
    required VoiceState voice,
    required String userId,
    required String? currentUserId,
    required String? localConnectionId,
  }) {
    final String? id = voice.connectionId;
    if (id == connectionId) {
      return local;
    }
    return id == null
        ? null
        : _wrap(call.participant(userId: userId, sessionId: id));
  }

  @override
  void setDeafened({required bool deafened}) =>
      call.setDeafened(deafened: deafened);

  @override
  void setAudioHeld({required bool held}) => call.setAudioHeld(held: held);

  @override
  void setMicrophoneGate(VoiceMicrophoneGate gate) => call.setMicrophone(
    call.microphone.withGate(
      open: gate.open,
      manual: gate.pushToTalk,
      priority: gate.priority,
      activityThreshold: gate.activityThreshold,
    ),
  );

  @override
  Future<void> setMicrophoneEnabled({
    required bool enabled,
    required AudioCaptureOptions options,
    required VoiceEngineCapture engine,
    required double inputGain,
    required int? maxBitrate,
  }) async {
    _microphoneWanted = enabled;
    if (!enabled) {
      call.setMicrophone(
        call.microphone.copyWith(muted: true, bitrate: maxBitrate),
      );
      return;
    }
    await _selectInput(options.deviceId, engine.inputChannels);
    if (!_microphoneWanted) {
      return;
    }
    call.setMicrophone(
      call.microphone.copyWith(
        open: true,
        muted: false,
        processing: engineMicrophoneProcessing(options, engine),
        gain: inputGain,
        bitrate: maxBitrate,
      ),
    );
  }

  @override
  Future<void> refreshMicrophone({
    required AudioCaptureOptions options,
    required VoiceEngineCapture engine,
    required double inputGain,
    bool reopen = false,
  }) async {
    await _selectInput(options.deviceId, engine.inputChannels);
    call.setMicrophone(
      call.microphone.copyWith(
        processing: engineMicrophoneProcessing(options, engine),
        gain: inputGain,
      ),
    );
    if (reopen) {
      call.restartMicrophone();
    }
  }

  void setMutedSpeechDetection({required bool enabled}) =>
      call.setMicrophone(call.microphone.copyWith(detectsMutedSpeech: enabled));

  Future<void> _selectInput(
    String? deviceId,
    EngineInputChannels channels,
  ) async => call.setInputDevice(
    await engineInputDeviceName(deviceId),
    channels: channels,
  );

  @override
  Future<void> selectOutput(String deviceId) async =>
      call.setOutputDevice(await engineOutputDeviceName(deviceId));

  @override
  Future<void> selectStreamOutput(String deviceId) async =>
      call.setStreamOutput(
        await engineOutputDeviceName(deviceId),
        sameAsVoice: deviceId == kSameAsVoiceDeviceId,
      );

  @override
  Future<void> applyInputGain(double inputGain) async =>
      call.setMicrophone(call.microphone.copyWith(gain: inputGain));

  @override
  Future<void> setCamera(CameraCaptureOptions? options) async {
    if (options == null) {
      _cameraOptions = null;
      await _cameraQueue.stop(_closeCamera);
      return;
    }
    await _cameraQueue.run(
      (bool Function() isWanted) => _openCamera(options, isWanted),
    );
  }

  @override
  Future<void> applyCameraOptions(CameraCaptureOptions options) {
    return _cameraQueue.run((bool Function() isWanted) async {
      final CameraCaptureOptions? current = _cameraOptions;
      if (current != null && !cameraCaptureOptionsMatch(current, options)) {
        await _openCamera(options, isWanted);
      }
    });
  }

  @override
  Future<void> restartCamera(CameraCaptureOptions options) {
    return _cameraQueue.run((bool Function() isWanted) async {
      if (_camera != null) {
        await _openCamera(options, isWanted);
      }
    });
  }

  Future<void> _openCamera(
    CameraCaptureOptions options,
    bool Function() isWanted,
  ) async {
    await _closeCamera();
    if (!isWanted()) {
      return;
    }
    LocalVideoTrack? track;
    try {
      track = await LocalVideoTrack.createCameraTrack(options);
      await track.start();
      if (!isWanted()) {
        await track.dispose();
        return;
      }
      _camera = track;
      _cameraOptions = options;
      await call.startCamera(
        track.mediaStreamTrack.id!,
        _captureSettings(options.params),
      );
      if (!isWanted()) {
        await call.stopCamera();
        return;
      }
    } on Object {
      _camera = null;
      _cameraOptions = null;
      await track?.dispose();
      rethrow;
    }
    call.local.changed();
  }

  Future<void> _closeCamera() async {
    final LocalVideoTrack? track = _camera;
    _camera = null;
    await call.stopCamera();
    call.local.changed();
    await track?.dispose();
  }

  EngineSound? playSound(SoundClip clip, {required double gain}) =>
      _client.playSound(clip, gain: gain);

  Set<String> get watchedSessionIds => _watched;

  void watchStreams(Iterable<String> sessionIds) {
    _watched = sessionIds.toSet();
    refreshWatched();
  }

  void refreshWatched() {
    streams.setWatched(<String, String>{
      for (final String sessionId in _watched)
        sessionId: ?call.remote[sessionId]?.userId,
    });
  }

  @override
  Future<bool> requestScreenCapture() => _client.requestScreen();

  @override
  Future<bool> setScreenShare(
    ScreenShareCaptureOptions? options, {
    ScreenShareTargetResolver? target,
    bool shareAudio = false,
    void Function(Object? error)? onBroadcastSettled,
  }) async {
    BroadcastRequest.cancelPending();
    if (options == null) {
      await _screenQueue.stop(streams.stopPublishing);
      return false;
    }
    final _ScreenCapture capture = _ScreenCapture(
      _client,
      options,
      _captureSettings(options.params, screen: true, shareAudio: shareAudio),
    );
    if (Platform.isIOS &&
        !_client.capturesScreen &&
        !BroadcastManager().isBroadcasting) {
      await _publishWithBroadcast(capture, onBroadcastSettled);
      return true;
    }
    await _publishScreen(capture);
    return false;
  }

  Future<void> _publishScreen(_ScreenCapture capture) {
    return _screenQueue.run((bool Function() isWanted) async {
      _screen = capture;
      await streams.publish(capture);
    });
  }

  Future<void> _publishWithBroadcast(
    _ScreenCapture capture,
    void Function(Object? error)? onSettled,
  ) => BroadcastRequest.start(
    timeout: _kBroadcastTimeout,
    () => unawaited(
      _publishScreen(capture).then(
        (_) => onSettled?.call(null),
        onError: (Object error) {
          unawaited(BroadcastManager().requestStop());
          onSettled?.call(error);
        },
      ),
    ),
  );

  @override
  Future<void> applyScreenShareTarget({
    required ScreenShareCaptureOptions options,
    required ScreenShareTargetResolver target,
  }) async {
    final int? connection = streams.streamOf(connectionId)?.connection;
    if (connection != null && streams.isPublishing) {
      await _client.updateCapture(
        connection,
        _captureSettings(target(null).videoParameters, screen: true),
      );
    }
  }

  @override
  Future<VideoSnapshot?> snapshotScreenShare({required int maxLongEdge}) async {
    if (_screen?.track case final LocalVideoTrack track) {
      return await snapshotTrack(track, maxLongEdge: maxLongEdge);
    }
    final int? connection = streams.streamOf(connectionId)?.connection;
    return connection == null
        ? null
        : await _client.snapshotScreen(connection, maxLongEdge: maxLongEdge);
  }

  @override
  Future<int?> roundTripMs() async => call.quality.roundTripMs;

  @override
  EngineCallQuality get quality => call.quality.withVideoOf(streams.qualities);

  @override
  EngineVideoEncoder? get cameraEncoder => call.cameraEncoder;

  @override
  EngineVideoEncoder? get screenEncoder => streams.screenEncoder;

  bool get sharesAudio =>
      screenShareAudioToggleAvailable && (_screen?.sharesAudio ?? false);

  void setShareAudioMuted({required bool muted}) =>
      _client.setShareAudioMuted(muted: muted);

  @override
  Future<void> close() async {
    _wantsTimer?.cancel();
    BroadcastRequest.cancelPending();
    _cameraQueue.close();
    _screenQueue.close();
    await Future.wait(<Future<void>>[call.close(), streams.close()]);
    await _closeCamera();
  }
}

class _ScreenCapture implements EngineScreenCapture {
  _ScreenCapture(this._client, this._options, this._settings);

  final EngineClient _client;
  final ScreenShareCaptureOptions _options;
  final CaptureSettings _settings;
  LocalVideoTrack? _track;
  VoidCallback? _stopWatching;

  LocalVideoTrack? get track => _track;

  bool get sharesAudio => _settings.shareAudio;

  @override
  Future<void> start(int connection, {required VoidCallback onEnded}) async {
    if (_client.capturesScreen) {
      await _client.startScreen(connection, _settings);
      return;
    }
    final LocalVideoTrack track = await LocalVideoTrack.createScreenShareTrack(
      _options,
    );
    _track = track;
    await track.start();
    track.mediaStreamTrack.onEnded = onEnded;
    if (Platform.isIOS) {
      _watchBroadcast(onEnded);
    }
    await _client.startTrack(
      connection,
      track.mediaStreamTrack.id!,
      _settings
        ..audioTrackId = track.mediaStream.getAudioTracks().firstOrNull?.id,
    );
  }

  void _watchBroadcast(VoidCallback onEnded) {
    final BroadcastManager broadcast = BroadcastManager();
    void onChanged() {
      if (!broadcast.isBroadcasting) {
        onEnded();
      }
    }

    broadcast.addListener(onChanged);
    _stopWatching = () => broadcast.removeListener(onChanged);
  }

  @override
  Future<void> stop() async {
    _stopWatching?.call();
    _stopWatching = null;
    final LocalVideoTrack? track = _track;
    _track = null;
    track?.mediaStreamTrack.onEnded = null;
    await track?.dispose();
  }
}

CaptureSettings _captureSettings(
  VideoParameters params, {
  bool screen = false,
  bool shareAudio = false,
}) => CaptureSettings(
  maxLongEdge: math.max(params.dimensions.width, params.dimensions.height),
  maxFramerate: params.encoding?.maxFramerate ?? 0,
  bitrate: params.encoding?.maxBitrate ?? 0,
  shareAudio: shareAudio,
  screen: screen,
);
