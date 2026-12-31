import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fluxer_voice_native/src/client.dart';
import 'package:fluxer_voice_native/src/codec.dart';
import 'package:fluxer_voice_native/src/event.dart';
import 'package:fluxer_voice_native/src/quality.dart';
import 'package:fluxer_voice_native/src/video.dart';
import 'package:fluxer_voice_native/src/want.dart';

const Duration _kPublishTimeout = Duration(seconds: 20);
const Duration _kRetryInterval = Duration(seconds: 2);
const int _kRetriesMax = 15;
const int _kReconnectsMax = 5;
const String _kUserRequested = 'user_requested';
const int _kHiddenQuality = 0;

abstract interface class EngineStreamGateway {
  bool create();

  void delete(String streamKey);

  bool watch(String streamKey);

  bool ping(String streamKey);
}

enum EngineShareEnd {
  sourceEnded,
  locked,
  encodeFailed,
  callFull,
  overLimit,
  notSecured,
  failed,
}

abstract interface class EngineStreamObserver {
  void onShareEnded(EngineShareEnd end);

  void onWatchFailed(String ownerSessionId, {required bool secured});
}

class EngineStreamException implements Exception {
  const EngineStreamException(this.reason);

  final String reason;

  @override
  String toString() => 'EngineStreamException($reason)';
}

abstract interface class EngineScreenCapture {
  Future<void> start(int connection, {required VoidCallback onEnded});

  Future<void> stop();
}

class EngineStream {
  EngineStream._(
    this.key, {
    required this.ownerId,
    required this.ownerSessionId,
    required this.publishing,
  });

  final String key;
  final String ownerId;
  final String ownerSessionId;
  final bool publishing;

  int? _connection;
  int? _online;
  int? _capturedFor;
  int? _capturingFor;
  bool _syncing = false;
  String? _channelId;
  bool _connected = false;
  bool _hasAudio = false;
  int _reconnects = 0;
  bool _watching = false;
  EngineVideo? _video;
  EngineVideoEncoder? _encoder;
  int? _loweredFramerate;
  String? _privacyCode;
  EngineCallQuality? _quality;
  Timer? _retry;

  int? get connection => _connection;

  bool get isConnected => _connected;

  bool get hasAudio => _hasAudio;

  EngineVideo? get video => _video;

  String? get privacyCode => _privacyCode;
}

class EngineStreams extends ChangeNotifier {
  EngineStreams({
    required this._client,
    required this._voice,
    required this._gateway,
    this._voiceConnection,
    this._observer,
  }) {
    _subscription = _client.events.listen(_onEvent);
  }

  final EngineClient _client;
  final EngineGrant _voice;
  final EngineStreamGateway _gateway;
  final int? Function()? _voiceConnection;
  final EngineStreamObserver? _observer;
  late final StreamSubscription<EngineEvent> _subscription;
  final Map<String, EngineStream> _streams = <String, EngineStream>{};
  final Set<String> _hidden = <String>{};
  final Set<String> _unfocused = <String>{};
  final Map<int, Timer> _wantsTimers = <int, Timer>{};
  final Set<String> _sharingOnLane = <String>{};
  bool _sharesOnLane = false;
  EngineScreenCapture? _capture;
  Future<void> _captureStopped = Future<void>.value();
  Completer<void>? _publishing;
  bool _closed = false;

  int? get _call => _voiceConnection?.call();

  int? get _lane => switch (_call) {
    final int connection => EngineClient.screenLaneOf(connection),
    null => null,
  };

  bool _usesLane(EngineStream stream) => stream.publishing
      ? _sharesOnLane
      : _sharingOnLane.contains(stream.ownerSessionId);

  void _joinLane(EngineStream stream) {
    final int? lane = _lane;
    if (lane == null || stream._connection == lane) {
      return;
    }
    _disconnect(stream);
    stream
      .._connection = lane
      .._online = lane;
    if (stream.publishing) {
      unawaited(_syncCapture(stream));
    }
  }

  String _keyFor(String ownerId) => _voice.serverId == _voice.channelId
      ? 'call:${_voice.channelId}:$ownerId'
      : 'guild:${_voice.serverId}:${_voice.channelId}:$ownerId';

  EngineStream? streamOf(String ownerSessionId) => _streams.values
      .where((EngineStream stream) => stream.ownerSessionId == ownerSessionId)
      .firstOrNull;

  EngineStream? get _own => streamOf(_voice.sessionId);

  bool get isPublishing => _own?.isConnected ?? false;

  EngineVideoEncoder? get screenEncoder => _own?._encoder;

  int? get loweredFramerate => _own?._loweredFramerate;

  bool get fellBackToSoftware => switch (screenEncoder) {
    (:final EngineVideoCodec codec, hardware: false) =>
      _client.screenEncoder != EngineEncoderPreference.software &&
          _client.videoCodecs.any(
            (EngineCodecSupport support) =>
                support.codec == codec && support.hardwareEncoder,
          ),
    _ => false,
  };

  bool sharesCallKeys(EngineStream stream) => _usesLane(stream);

  Iterable<EngineCallQuality?> get qualities =>
      _streams.values.map((EngineStream stream) => stream._quality);

  Future<void> publish(EngineScreenCapture capture) async {
    await stopPublishing();
    final String key = _keyFor(_voice.userId);
    if (_streams[key] case final EngineStream otherDevice) {
      _end(otherDevice);
    }
    final Completer<void> publishing = Completer<void>();
    _capture = capture;
    _publishing = publishing;
    _streams[key] = EngineStream._(
      key,
      ownerId: _voice.userId,
      ownerSessionId: _voice.sessionId,
      publishing: true,
    );
    if (!_gateway.create()) {
      _failPublish('gateway');
    } else if (_sharesOnLane) {
      _joinLane(_streams[key]!);
    }
    try {
      await publishing.future.timeout(
        _kPublishTimeout,
        onTimeout: () => throw const EngineStreamException('timeout'),
      );
    } on Object {
      await stopPublishing();
      rethrow;
    }
  }

  Future<void> stopPublishing() async {
    _failPublish('stopped');
    final EngineStream? stream = _own;
    if (stream != null) {
      _end(stream);
    }
    await _stopCapture();
  }

  void _endShare(EngineShareEnd end) {
    final bool wasSharing = _own != null && _publishing == null;
    unawaited(stopPublishing());
    if (wasSharing) {
      _observer?.onShareEnded(end);
    }
  }

  Future<void> _stopCapture() {
    if (_capture case final EngineScreenCapture capture) {
      _capture = null;
      _captureStopped = capture.stop();
    }
    return _captureStopped;
  }

  void _end(EngineStream stream) {
    _gateway.delete(stream.key);
    _remove(stream);
  }

  void setWatched(Map<String, String> ownerIdsBySession) {
    if (_closed) {
      return;
    }
    for (final EngineStream stream in _streams.values.toList()) {
      if (!stream.publishing &&
          !ownerIdsBySession.containsKey(stream.ownerSessionId)) {
        _end(stream);
      }
    }
    for (final MapEntry<String, String> owner in ownerIdsBySession.entries) {
      final String key = _keyFor(owner.value);
      if (!_streams.containsKey(key)) {
        final EngineStream stream = EngineStream._(
          key,
          ownerId: owner.value,
          ownerSessionId: owner.key,
          publishing: false,
        );
        _streams[key] = stream;
        _watch(stream);
        if (_usesLane(stream)) {
          _joinLane(stream);
          _onVideo(stream, _lane!, stream.ownerSessionId, active: true);
        }
      }
    }
  }

  void setVideoShown(
    String ownerSessionId, {
    required bool shown,
    bool focused = true,
  }) {
    final bool shownChanged = shown
        ? _hidden.remove(ownerSessionId)
        : _hidden.add(ownerSessionId);
    final bool focusChanged = focused
        ? _unfocused.remove(ownerSessionId)
        : _unfocused.add(ownerSessionId);
    if (shownChanged || focusChanged) {
      _sendVideoWant(streamOf(ownerSessionId));
    }
  }

  void _sendVideoWant(EngineStream? stream) {
    if (stream?._video case final EngineVideo video) {
      _sendVideoWants(video.connection);
    }
  }

  void _scheduleVideoWants(int connection) {
    _wantsTimers[connection] ??= Timer(
      kWantsDelay,
      () => _sendVideoWants(connection),
    );
  }

  void _sendVideoWants(int connection) {
    _wantsTimers.remove(connection)?.cancel();
    _client.setVideoWants(connection, <EngineVideoWant>[
      for (final EngineStream stream in _streams.values)
        if (stream._video case final EngineVideo video
            when video.connection == connection)
          wantFor(
            video,
            userId: stream.ownerId,
            sessionId: video.sessionId,
            quality: _hidden.contains(stream.ownerSessionId)
                ? _kHiddenQuality
                : kFullQuality,
            focused: !_unfocused.contains(stream.ownerSessionId),
          ),
    ]);
  }

  void onCreated({required String streamKey, required String rtcChannelId}) {
    final EngineStream? stream = _streams[streamKey];
    if (stream != null) {
      stream._channelId = rtcChannelId;
    } else if (!_closed && streamKey == _keyFor(_voice.userId)) {
      _gateway.delete(streamKey);
    }
  }

  void onServerUpdate({
    required String streamKey,
    required String token,
    required String? endpoint,
  }) {
    final EngineStream? stream = _streams[streamKey];
    if (stream == null || _closed || _usesLane(stream)) {
      return;
    }
    _disconnect(stream);
    if (endpoint == null || endpoint.isEmpty || token.isEmpty) {
      _retry(stream);
      return;
    }
    stream._connection = _client.connect(
      EngineGrant(
        kind: stream.publishing
            ? EngineConnectionKind.streamPublish
            : EngineConnectionKind.streamWatch,
        endpoint: endpoint,
        token: token,
        serverId: streamKey,
        channelId: stream._channelId ?? _voice.channelId,
        userId: _voice.userId,
        sessionId: _voice.sessionId,
        stage: _voice.stage,
      ),
    );
  }

  void onDeleted({
    required String streamKey,
    required String reason,
    bool unavailable = false,
  }) {
    final EngineStream? stream = _streams[streamKey];
    if (stream == null || reason == _kUserRequested && _usesLane(stream)) {
      return;
    }
    if (reason == _kUserRequested || unavailable && !stream.publishing) {
      _disconnect(stream);
      stream._watching = !unavailable;
      _retry(stream);
      return;
    }
    if (stream.publishing) {
      _failPublish(reason);
    }
    _remove(stream);
  }

  EngineStream? _byConnection(int connection) => _streams.values
      .where((EngineStream stream) => stream._connection == connection)
      .firstOrNull;

  void _onEvent(EngineEvent event) {
    if (event is! EngineConnectionEvent) {
      return;
    }
    if (event is EngineCaptureEndedEvent) {
      if (_own?._capturedFor == event.connection ||
          _own?._capturingFor == event.connection) {
        _endShare(
          event.locked ? EngineShareEnd.locked : EngineShareEnd.sourceEnded,
        );
      }
      return;
    }
    if (_own case final EngineStream own
        when own._connection == event.connection) {
      switch (event) {
        case EngineEncodeFailedEvent():
          _endShare(EngineShareEnd.encodeFailed);
          return;
        case final EngineFramerateLoweredEvent event:
          own._loweredFramerate = event.framerate;
          _changed();
          return;
        case final EngineVideoEncoderEvent event:
          own._encoder = event.encoder;
          _changed();
          return;
        default:
          break;
      }
    }
    if (event.connection == _lane) {
      _onLaneEvent(event);
      return;
    }
    if (event is EngineParticipantLeftEvent && event.connection == _call) {
      _onLaneVideo(event.sessionId, active: false);
      return;
    }
    final EngineStream? stream = _byConnection(event.connection);
    if (stream == null) {
      return;
    }
    switch (event) {
      case EngineStateEvent(state: EngineConnectionState.connected):
        stream
          .._reconnects = 0
          .._online = event.connection;
        if (stream.publishing) {
          unawaited(_syncCapture(stream));
        }
      case EngineStateEvent(
        state: EngineConnectionState.closed,
        :final EngineCloseReason? reason,
      ):
        _onConnectionClosed(stream, reason ?? EngineCloseReason.internal);
      case final EngineParticipantVideoEvent event when !stream.publishing:
        _onVideo(
          stream,
          event.connection,
          event.sessionId,
          active: event.active,
        );
      case EngineSpeakingEvent(
        source: EngineAudioSource.screenAudio,
        speaking: true,
      ):
        _onAudio(stream);
      case final EngineVideoStatusEvent event:
        stream._video?.status = event.status;
      case final EngineEncryptedEvent event:
        stream._privacyCode = event.code;
        _changed();
      case final EngineStatsEvent event:
        stream._quality = event.quality;
      default:
        break;
    }
  }

  void _onLaneEvent(EngineConnectionEvent event) {
    switch (event) {
      case EngineStateEvent(state: EngineConnectionState.connected):
        _sharesOnLane = true;
        if (_own case final EngineStream own) {
          _joinLane(own);
        }
      case EngineStateEvent(
        state: EngineConnectionState.closed,
        :final EngineCloseReason? reason,
      ):
        if (_own case final EngineStream own) {
          _onConnectionClosed(own, reason ?? EngineCloseReason.internal);
        }
      case final EngineParticipantVideoEvent event:
        _onLaneVideo(event.sessionId, active: event.active);
      case final EngineVideoStatusEvent event:
        streamOf(event.sessionId)?._video?.status = event.status;
      case EngineSpeakingEvent(:final String sessionId, speaking: true):
        if (streamOf(sessionId) case final EngineStream stream) {
          _onAudio(stream);
        }
      default:
        break;
    }
  }

  void _onLaneVideo(String sessionId, {required bool active}) {
    final bool changed = active
        ? _sharingOnLane.add(sessionId)
        : _sharingOnLane.remove(sessionId);
    final EngineStream? stream = streamOf(sessionId);
    if (!changed || stream == null || stream.publishing) {
      return;
    }
    if (active) {
      _joinLane(stream);
    }
    _onVideo(stream, _lane!, sessionId, active: active);
  }

  void _onAudio(EngineStream stream) {
    if (!stream._hasAudio) {
      stream._hasAudio = true;
      _changed();
    }
  }

  Future<void> _syncCapture(EngineStream stream) async {
    if (stream._syncing) {
      return;
    }
    stream._syncing = true;
    EngineScreenCapture? capture;
    try {
      while (true) {
        capture = _capture;
        final int? target = stream._online;
        if (capture == null ||
            target == null ||
            target == stream._capturedFor) {
          return;
        }
        stream._capturingFor = target;
        await _captureFor(stream, capture, target);
        if (!identical(_capture, capture)) {
          await _client.stopCapture(target);
          await capture.stop();
          return;
        }
        stream._capturedFor = target;
        if (stream._online == target) {
          _client.setVideoPublished(target, published: true);
          stream._connected = true;
          _publishing?.complete();
          _publishing = null;
          _changed();
        }
      }
    } on Object catch (error, stackTrace) {
      if (!identical(_capture, capture)) {
        await capture?.stop();
        return;
      }
      final Completer<void>? publishing = _publishing;
      _publishing = null;
      if (publishing != null) {
        publishing.completeError(error, stackTrace);
      } else {
        _endShare(EngineShareEnd.failed);
        await _captureStopped;
      }
    } finally {
      stream
        .._syncing = false
        .._capturingFor = null;
    }
  }

  Future<void> _captureFor(
    EngineStream stream,
    EngineScreenCapture capture,
    int target,
  ) {
    final int? previous = stream._capturedFor;
    return previous == null
        ? capture.start(
            target,
            onEnded: () => _endShare(EngineShareEnd.sourceEnded),
          )
        : _client.moveCapture(previous, target);
  }

  void _onVideo(
    EngineStream stream,
    int connection,
    String sessionId, {
    required bool active,
  }) {
    if (!active) {
      stream._video?.close();
      stream._video = null;
    } else if (stream._video == null) {
      final EngineVideo video = _client.openVideo(connection, sessionId)
        ..addListener(_changed);
      video.extent.addListener(() => _scheduleVideoWants(video.connection));
      stream._video = video;
      _sendVideoWant(stream);
    }
    stream._connected = active;
    _changed();
  }

  void _onConnectionClosed(EngineStream stream, EngineCloseReason reason) {
    _disconnect(stream);
    final bool retry =
        reason == EngineCloseReason.rejoin ||
        reason == EngineCloseReason.sessionExpired ||
        reason == EngineCloseReason.internal;
    if (retry && stream._reconnects < _kReconnectsMax) {
      stream._reconnects++;
      _retry(stream);
      return;
    }
    _giveUp(stream, reason);
  }

  void _giveUp(EngineStream stream, [EngineCloseReason? reason]) {
    final bool starting = _publishing != null;
    if (stream.publishing) {
      _failPublish(reason?.name ?? 'timeout');
    }
    _end(stream);
    if (stream.publishing) {
      final EngineShareEnd? end = starting ? null : _shareEnd(reason);
      if (end != null) {
        _observer?.onShareEnded(end);
      }
    } else if (_shareEnd(reason) != null) {
      _observer?.onWatchFailed(
        stream.ownerSessionId,
        secured: reason != EngineCloseReason.encryptionUnsupported,
      );
    }
  }

  EngineShareEnd? _shareEnd(EngineCloseReason? reason) => switch (reason) {
    EngineCloseReason.requested ||
    EngineCloseReason.removed ||
    EngineCloseReason.callEnded => null,
    EngineCloseReason.ingressFull => EngineShareEnd.callFull,
    EngineCloseReason.qosLimit => EngineShareEnd.overLimit,
    EngineCloseReason.encryptionUnsupported => EngineShareEnd.notSecured,
    _ => EngineShareEnd.failed,
  };

  void _watch(EngineStream stream) {
    stream._watching = _gateway.watch(stream.key);
    if (!stream._watching) {
      _retry(stream);
    }
  }

  void _retry(EngineStream stream) {
    int attempts = 0;
    stream._retry?.cancel();
    stream._retry = Timer.periodic(_kRetryInterval, (_) {
      if (attempts == _kRetriesMax) {
        _giveUp(stream);
        return;
      }
      final bool sent;
      if (stream.publishing || stream._watching) {
        sent = _gateway.ping(stream.key);
      } else {
        sent = stream._watching = _gateway.watch(stream.key);
      }
      if (sent) {
        attempts++;
      }
    });
  }

  void _failPublish(String reason) {
    final Completer<void>? publishing = _publishing;
    _publishing = null;
    publishing?.completeError(EngineStreamException(reason));
  }

  void _disconnect(EngineStream stream) {
    stream._retry?.cancel();
    stream._retry = null;
    final int? connection = stream._connection;
    stream
      .._connection = null
      .._online = null
      .._privacyCode = null
      .._quality = null
      .._loweredFramerate = null
      .._connected = stream.publishing && stream._connected
      .._video?.close()
      .._video = null;
    if (connection != null && connection != _lane) {
      _client.disconnect(connection);
    } else if (connection != null && stream.publishing) {
      _client.setVideoPublished(connection, published: false);
    } else if (connection != null) {
      _sendVideoWants(connection);
    }
    _changed();
  }

  void _remove(EngineStream stream) {
    if (identical(_streams[stream.key], stream)) {
      _streams.remove(stream.key);
    }
    stream._connected = false;
    _disconnect(stream);
    final int? captured = stream._capturedFor;
    stream._capturedFor = null;
    if (captured != null) {
      unawaited(_client.stopCapture(captured));
    }
    if (stream.publishing) {
      unawaited(_stopCapture());
    }
  }

  void _changed() {
    if (!_closed) {
      notifyListeners();
    }
  }

  Future<void> close() async {
    if (_closed) {
      return;
    }
    _closed = true;
    _failPublish('closed');
    _streams.values.toList().forEach(_end);
    for (final Timer timer in _wantsTimers.values) {
      timer.cancel();
    }
    await _subscription.cancel();
  }
}
