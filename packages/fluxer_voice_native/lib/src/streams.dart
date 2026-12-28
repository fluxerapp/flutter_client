import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fluxer_voice_native/src/client.dart';
import 'package:fluxer_voice_native/src/event.dart';
import 'package:fluxer_voice_native/src/video.dart';

const Duration _kPublishTimeout = Duration(seconds: 20);
const Duration _kRetryInterval = Duration(seconds: 2);
const int _kRetriesMax = 15;
const int _kReconnectsMax = 5;
const String _kUserRequested = 'user_requested';
const int _kShownQuality = 100;
const int _kHiddenQuality = 0;

abstract interface class EngineStreamGateway {
  bool create();

  void delete(String streamKey);

  bool watch(String streamKey);

  bool ping(String streamKey);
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
  EngineStream._(this.key, this.ownerId, {required this.publishing});

  final String key;
  final String ownerId;
  final bool publishing;

  int? _connection;
  int? _online;
  int? _capturedFor;
  bool _syncing = false;
  String? _channelId;
  bool _connected = false;
  bool _hasAudio = false;
  int _reconnects = 0;
  bool _watching = false;
  EngineVideo? _video;
  Timer? _retry;

  int? get connection => _connection;

  bool get isConnected => _connected;

  bool get hasAudio => _hasAudio;

  EngineVideo? get video => _video;
}

class EngineStreams extends ChangeNotifier {
  EngineStreams({
    required this._client,
    required this._voice,
    required this._gateway,
  }) {
    _subscription = _client.events.listen(_onEvent);
  }

  final EngineClient _client;
  final EngineGrant _voice;
  final EngineStreamGateway _gateway;
  late final StreamSubscription<EngineEvent> _subscription;
  final Map<String, EngineStream> _streams = <String, EngineStream>{};
  final Set<String> _hidden = <String>{};
  EngineScreenCapture? _capture;
  Future<void> _captureStopped = Future<void>.value();
  Completer<void>? _publishing;
  bool _closed = false;

  String _keyFor(String ownerId) => _voice.serverId == _voice.channelId
      ? 'call:${_voice.channelId}:$ownerId'
      : 'guild:${_voice.serverId}:${_voice.channelId}:$ownerId';

  EngineStream? streamOf(String ownerId) => _streams[_keyFor(ownerId)];

  bool get isPublishing => streamOf(_voice.userId)?.isConnected ?? false;

  Future<void> publish(EngineScreenCapture capture) async {
    await stopPublishing();
    final String key = _keyFor(_voice.userId);
    final Completer<void> publishing = Completer<void>();
    _capture = capture;
    _publishing = publishing;
    _streams[key] = EngineStream._(key, _voice.userId, publishing: true);
    if (!_gateway.create()) {
      _failPublish('gateway');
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
    final EngineStream? stream = streamOf(_voice.userId);
    if (stream != null) {
      _gateway.delete(stream.key);
      _remove(stream);
    }
    await _stopCapture();
  }

  Future<void> _stopCapture() {
    if (_capture case final EngineScreenCapture capture) {
      _capture = null;
      _captureStopped = capture.stop();
    }
    return _captureStopped;
  }

  void setWatched(Set<String> ownerIds) {
    if (_closed) {
      return;
    }
    for (final EngineStream stream in _streams.values.toList()) {
      if (!stream.publishing && !ownerIds.contains(stream.ownerId)) {
        _gateway.delete(stream.key);
        _remove(stream);
      }
    }
    for (final String ownerId in ownerIds) {
      final String key = _keyFor(ownerId);
      if (ownerId != _voice.userId && !_streams.containsKey(key)) {
        final EngineStream stream = EngineStream._(
          key,
          ownerId,
          publishing: false,
        );
        _streams[key] = stream;
        _watch(stream);
      }
    }
  }

  void setVideoShown(String ownerId, {required bool shown}) {
    final bool changed = shown ? _hidden.remove(ownerId) : _hidden.add(ownerId);
    if (changed) {
      _sendVideoWant(streamOf(ownerId));
    }
  }

  void _sendVideoWant(EngineStream? stream) {
    final EngineVideo? video = stream?._video;
    if (stream == null || video == null) {
      return;
    }
    _client.setVideoWants(video.connection, <EngineVideoWant>[
      EngineVideoWant(
        userId: stream.ownerId,
        sessionId: video.sessionId,
        quality: _hidden.contains(stream.ownerId)
            ? _kHiddenQuality
            : _kShownQuality,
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
    if (stream == null || _closed) {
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
    if (stream == null) {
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
      if (streamOf(_voice.userId)?._capturedFor == event.connection) {
        unawaited(stopPublishing());
      }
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
        _onVideo(stream, event);
      case EngineSpeakingEvent(
        source: EngineAudioSource.screenAudio,
        speaking: true,
      ):
        if (!stream._hasAudio) {
          stream._hasAudio = true;
          _changed();
        }
      default:
        break;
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
        await stopPublishing();
      }
    } finally {
      stream._syncing = false;
    }
  }

  Future<void> _captureFor(
    EngineStream stream,
    EngineScreenCapture capture,
    int target,
  ) {
    final int? previous = stream._capturedFor;
    return previous == null
        ? capture.start(target, onEnded: () => unawaited(stopPublishing()))
        : _client.moveCapture(previous, target);
  }

  void _onVideo(EngineStream stream, EngineParticipantVideoEvent event) {
    if (!event.active) {
      stream._video?.close();
      stream._video = null;
    } else if (stream._video == null) {
      stream._video = _client.openVideo(event.connection, event.sessionId)
        ..addListener(_changed);
      _sendVideoWant(stream);
    }
    stream._connected = event.active;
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
    _giveUp(stream, reason.name);
  }

  void _giveUp(EngineStream stream, String reason) {
    if (stream.publishing) {
      _failPublish(reason);
    }
    _gateway.delete(stream.key);
    _remove(stream);
  }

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
        _giveUp(stream, 'timeout');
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
      .._connected = stream.publishing && stream._connected
      .._video?.close()
      .._video = null;
    if (connection != null) {
      _client.disconnect(connection);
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
    for (final EngineStream stream in _streams.values.toList()) {
      _gateway.delete(stream.key);
      _remove(stream);
    }
    await _subscription.cancel();
  }
}
