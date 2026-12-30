import 'dart:async';

import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connection_stats_provider.g.dart';

typedef VoiceEncoders = ({
  EngineVideoEncoder? camera,
  EngineVideoEncoder? screen,
});

const VoiceEncoders kNoVoiceEncoders = (camera: null, screen: null);

const int _kLatencyHistoryMax = 60;

class VoiceConnectionStats {
  const VoiceConnectionStats({
    this.currentLatencyMs,
    this.latencyHistory = const <int>[],
    this.connectedAt,
    this.participantCount,
    this.jitterMs,
    this.sendBandwidthBps,
    this.receiveBandwidthBps,
    this.encoders = kNoVoiceEncoders,
    this.quality,
  });

  final int? currentLatencyMs;
  final List<int> latencyHistory;
  final DateTime? connectedAt;
  final int? participantCount;
  final double? jitterMs;
  final double? sendBandwidthBps;
  final double? receiveBandwidthBps;
  final VoiceEncoders encoders;
  final EngineCallQuality? quality;

  int? get averageLatencyMs => latencyHistory.isEmpty
      ? null
      : (latencyHistory.reduce((int a, int b) => a + b) / latencyHistory.length)
            .round();

  Duration? get sessionDuration {
    final DateTime? start = connectedAt;
    return start == null ? null : DateTime.now().difference(start);
  }

  VoiceConnectionStats copyWith({
    int? currentLatencyMs,
    List<int>? latencyHistory,
    DateTime? connectedAt,
    bool clearConnectedAt = false,
    int? participantCount,
    double? jitterMs,
    double? sendBandwidthBps,
    double? receiveBandwidthBps,
    VoiceEncoders? encoders,
    EngineCallQuality? quality,
  }) {
    return VoiceConnectionStats(
      currentLatencyMs: currentLatencyMs ?? this.currentLatencyMs,
      latencyHistory: latencyHistory ?? this.latencyHistory,
      connectedAt: clearConnectedAt ? null : (connectedAt ?? this.connectedAt),
      participantCount: participantCount ?? this.participantCount,
      jitterMs: jitterMs ?? this.jitterMs,
      sendBandwidthBps: sendBandwidthBps ?? this.sendBandwidthBps,
      receiveBandwidthBps: receiveBandwidthBps ?? this.receiveBandwidthBps,
      encoders: encoders ?? this.encoders,
      quality: quality ?? this.quality,
    );
  }
}

@Riverpod(keepAlive: true)
class VoiceConnectionStatsNotifier extends _$VoiceConnectionStatsNotifier {
  Timer? _latencyTimer;
  bool _foreground = true;
  EventsListener<RoomEvent>? _listener;
  Room? _listenedRoom;

  @override
  VoiceConnectionStats build() {
    ref.onDispose(() {
      _latencyTimer?.cancel();
      unawaited(_listener?.dispose());
    });
    _foreground = ref.read(appUiForegroundProvider);
    ref.listen<bool>(appUiForegroundProvider, (_, bool foreground) {
      _foreground = foreground;
      if (!foreground) {
        _stopLatencyPolling();
        return;
      }
      if (ref.read(voiceSessionProvider).isInVoice) {
        _startPolling();
      }
    });
    ref.listen<VoiceSessionState>(voiceSessionProvider, _syncSession);
    final VoiceSessionState voice = ref.read(voiceSessionProvider);
    scheduleMicrotask(() {
      if (!ref.mounted) {
        return;
      }
      _syncSession(
        null,
        ref.read(voiceSessionProvider),
        trackConnectEdge: false,
        resetWhenIdle: false,
      );
    });
    return VoiceConnectionStats(
      connectedAt: voice.isConnected ? DateTime.now() : null,
    );
  }

  void _syncSession(
    VoiceSessionState? previous,
    VoiceSessionState next, {
    bool trackConnectEdge = true,
    bool resetWhenIdle = true,
  }) {
    if (trackConnectEdge && ref.mounted) {
      if (next.isConnected && !(previous?.isConnected ?? false)) {
        state = state.copyWith(connectedAt: DateTime.now());
      } else if (!next.isConnected && state.connectedAt != null) {
        state = state.copyWith(clearConnectedAt: true);
      }
    }
    if (!next.isInVoice) {
      _stopLatencyPolling();
      _detachListener();
      if (resetWhenIdle && ref.mounted) {
        state = const VoiceConnectionStats();
      }
      return;
    }
    if (!identical(_listenedRoom, next.liveKitRoom)) {
      _attachToRoom(next.liveKitRoom);
    }
    _startPolling();
  }

  void _attachToRoom(Room? room) {
    _detachListener();
    _listenedRoom = room;
    if (room == null) {
      return;
    }
    final EventsListener<RoomEvent> listener = room.createListener();
    _listener = listener;
    listener.on<ParticipantConnectionQualityUpdatedEvent>((
      ParticipantConnectionQualityUpdatedEvent event,
    ) {
      if (event.participant is LocalParticipant) {
        _refreshFromRoom(room);
      }
    });
  }

  void _detachListener() {
    unawaited(_listener?.dispose());
    _listener = null;
    _listenedRoom = null;
  }

  void _stopLatencyPolling() {
    _latencyTimer?.cancel();
    _latencyTimer = null;
  }

  void _startPolling() {
    if (_latencyTimer != null || !_foreground) {
      return;
    }
    _latencyTimer = Timer.periodic(
      const Duration(seconds: 2),
      (_) => _refresh(),
    );
    scheduleMicrotask(() {
      if (!ref.mounted) {
        return;
      }
      _refresh();
    });
  }

  void _refresh() {
    final VoiceSessionState voice = ref.read(voiceSessionProvider);
    final VoiceTransport? transport = voice.transport;
    final Room? room = voice.liveKitRoom;
    if (transport != null) {
      unawaited(_refreshFromTransport(transport));
    } else if (room != null) {
      _refreshFromRoom(room);
    }
  }

  Future<void> _refreshFromTransport(VoiceTransport transport) async {
    final int? rtt = await transport.roundTripMs();
    if (!ref.mounted ||
        !identical(ref.read(voiceSessionProvider).transport, transport)) {
      return;
    }
    _applySample(
      rtt: rtt,
      participantCount: transport.participantCount,
      encoders: (
        camera: transport.cameraEncoder,
        screen: transport.screenEncoder,
      ),
      quality: transport.quality,
    );
  }

  void _refreshFromRoom(Room room) {
    final LocalParticipant? local = room.localParticipant;
    _applySample(
      rtt: _latencyFromQuality(local?.connectionQuality),
      participantCount: room.remoteParticipants.length + 1,
    );
  }

  void _applySample({
    required int? rtt,
    required int participantCount,
    VoiceEncoders encoders = kNoVoiceEncoders,
    EngineCallQuality? quality,
  }) {
    if (!ref.mounted) {
      return;
    }
    final VoiceSessionState voice = ref.read(voiceSessionProvider);
    if (!voice.isConnected) {
      return;
    }
    final int? latency = rtt ?? state.currentLatencyMs;
    final bool signalChanged =
        latency != state.currentLatencyMs ||
        participantCount != state.participantCount ||
        encoders != state.encoders ||
        quality != null;
    if (!signalChanged) {
      return;
    }
    List<int> history = state.latencyHistory;
    if (rtt != null &&
        (quality != null || history.isEmpty || history.last != rtt)) {
      history = List<int>.from(history)..add(rtt);
      if (history.length > _kLatencyHistoryMax) {
        history.removeAt(0);
      }
    }
    state = state.copyWith(
      currentLatencyMs: latency,
      latencyHistory: history,
      participantCount: participantCount,
      encoders: encoders,
      quality: quality,
    );
  }

  int? _latencyFromQuality(ConnectionQuality? quality) {
    return switch (quality) {
      ConnectionQuality.excellent => 35,
      ConnectionQuality.good => 90,
      ConnectionQuality.poor => 180,
      ConnectionQuality.lost => 450,
      _ => null,
    };
  }
}

enum VoiceLatencySignalTone { green, yellow, orange, red, loading }

VoiceLatencySignalTone voiceLatencySignalTone({required int? latencyMs}) {
  if (latencyMs == null) {
    return VoiceLatencySignalTone.loading;
  }
  if (latencyMs < 100) {
    return VoiceLatencySignalTone.green;
  }
  if (latencyMs < 200) {
    return VoiceLatencySignalTone.yellow;
  }
  if (latencyMs < 400) {
    return VoiceLatencySignalTone.orange;
  }
  return VoiceLatencySignalTone.red;
}
