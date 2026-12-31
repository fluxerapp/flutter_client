import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_app/features/voice/services/capture_queue.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_peer.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_signal.dart';
import 'package:fluxer_app/features/voice/utils/audio/device_selection.dart';
import 'package:fluxer_app/features/voice/utils/audio/publish_options.dart';
import 'package:fluxer_app/features/voice/utils/audio/visualizer_level.dart';
import 'package:fluxer_app/features/voice/utils/media/camera_platform.dart';
import 'package:fluxer_app/features/voice/utils/media/camera_resolution_presets.dart';
import 'package:fluxer_app/features/voice/utils/media/track_snapshot.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_presets.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_sender.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_target.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:livekit_client/livekit_client.dart';

const int _kInboxLimit = 64;
const int _kCameraBudgetBps = 4000000;
const int _kScreenShareBudgetBps = 12000000;
const int _kPhoneCameraMaxFrameRate = 30;
const int _kPhoneCameraMaxShortSide = 720;
const double _kSpeakingLevel = 0.2;
const Duration _kSpeakingRelease = Duration(milliseconds: 300);
const int _kOutboxLimitPerPeer = 64;
const Duration _kCameraSwitchTimeout = Duration(seconds: 5);

typedef VoiceMeshSignalSink =
    bool Function({
      required String? guildId,
      required String channelId,
      required String to,
      required Map<String, Object?> data,
    });

Map<String, VoiceState>? voiceMeshRosterTargets({
  required Iterable<VoiceState> states,
  required String channelId,
  required String connectionId,
}) {
  final Map<String, VoiceState> inChannel = <String, VoiceState>{
    for (final VoiceState state in states)
      if (state.channelId == channelId && state.connectionId != null)
        state.connectionId!: state,
  };
  final VoiceState? own = inChannel[connectionId];
  if (own == null) {
    return null;
  }
  if (!own.p2p) {
    return const <String, VoiceState>{};
  }
  return <String, VoiceState>{
    for (final MapEntry<String, VoiceState> entry in inChannel.entries)
      if (entry.key != connectionId && entry.value.p2p) entry.key: entry.value,
  };
}

int? candidatePairRoundTripMs(Iterable<StatsReport> reports) {
  final Set<Object?> selectedIds = <Object?>{
    for (final StatsReport report in reports)
      if (report.type == 'transport') ?report.values['selectedCandidatePairId'],
  };
  final List<StatsReport> succeeded = <StatsReport>[
    for (final StatsReport report in reports)
      if (report.type == 'candidate-pair' &&
          report.values['state'] == 'succeeded')
        report,
  ];
  List<StatsReport> active = <StatsReport>[
    for (final StatsReport pair in succeeded)
      if (selectedIds.contains(pair.id)) pair,
  ];
  if (active.isEmpty) {
    active = <StatsReport>[
      for (final StatsReport pair in succeeded)
        if (pair.values['nominated'] == true) pair,
    ];
  }
  int? worst;
  for (final StatsReport pair in active.isEmpty ? succeeded : active) {
    final Object? rtt = pair.values['currentRoundTripTime'];
    if (rtt is num) {
      final int ms = (rtt * 1000).round();
      worst = worst == null ? ms : math.max(worst, ms);
    }
  }
  return worst;
}

List<RTCRtpCodecCapability> _codecsByMime(
  List<RTCRtpCodecCapability> codecs,
  List<String> mimeTypes,
) {
  return <RTCRtpCodecCapability>[
    for (final String mimeType in mimeTypes)
      ...codecs.where(
        (RTCRtpCodecCapability codec) =>
            codec.mimeType.toLowerCase() == mimeType,
      ),
  ];
}

const Map<String, int> _kH264ProfileRanks = <String, int>{
  '6400': 0,
  '640c': 1,
  '42e0': 2,
  '4d00': 3,
  '4200': 4,
};
const int _kH264UnrankedProfileScore = 5;
const int _kH264MissingProfileScore = 6;
const int _kH264PacketizationMode0Score = 20;

String? _fmtpParameter(String? fmtpLine, String key) {
  for (final String part in (fmtpLine ?? '').split(';')) {
    final int separator = part.indexOf('=');
    final String name = separator < 0 ? part : part.substring(0, separator);
    if (name.trim().toLowerCase() != key) {
      continue;
    }
    final String value = separator < 0
        ? ''
        : part.substring(separator + 1).trim().toLowerCase();
    return value.isEmpty ? null : value;
  }
  return null;
}

int _h264CodecScore(RTCRtpCodecCapability codec) {
  final String? profileLevelId = _fmtpParameter(
    codec.sdpFmtpLine,
    'profile-level-id',
  );
  final int packetizationScore =
      _fmtpParameter(codec.sdpFmtpLine, 'packetization-mode') == '1'
      ? 0
      : _kH264PacketizationMode0Score;
  if (profileLevelId == null) {
    return packetizationScore + _kH264MissingProfileScore;
  }
  final String profile = profileLevelId.substring(
    0,
    math.min(4, profileLevelId.length),
  );
  return packetizationScore +
      (_kH264ProfileRanks[profile] ?? _kH264UnrankedProfileScore);
}

List<RTCRtpCodecCapability> _rankedH264Codecs(
  List<RTCRtpCodecCapability> codecs,
) {
  final List<RTCRtpCodecCapability> h264 = _codecsByMime(codecs, const <String>[
    'video/h264',
  ]);
  final List<int> order = List<int>.generate(h264.length, (int i) => i)
    ..sort((int a, int b) {
      final int byScore = _h264CodecScore(
        h264[a],
      ).compareTo(_h264CodecScore(h264[b]));
      return byScore != 0 ? byScore : a.compareTo(b);
    });
  return <RTCRtpCodecCapability>[for (final int i in order) h264[i]];
}

class VoiceMeshTransport extends ChangeNotifier implements VoiceTransport {
  VoiceMeshTransport({
    required this.connectionId,
    required this.userId,
    required this.guildId,
    required this.channelId,
    required List<VoiceIceServer> iceServers,
    required this._sendSignal,
    required this._onRemoteAudioTrack,
  }) : iceServers = <Map<String, Object?>>[
         for (final VoiceIceServer server in iceServers)
           <String, Object?>{'urls': server.urls},
       ] {
    local = VoiceMeshLocalParticipant._(this);
  }

  @override
  final String connectionId;
  final String? userId;
  final String? guildId;
  @override
  final String channelId;
  final List<Map<String, Object?>> iceServers;
  final VoiceMeshSignalSink _sendSignal;
  final void Function(String userId) _onRemoteAudioTrack;
  @override
  late final VoiceMeshLocalParticipant local;

  final Map<String, VoiceMeshPeer> _peers = <String, VoiceMeshPeer>{};
  final Map<String, List<VoiceMeshSignal>> _inbox =
      <String, List<VoiceMeshSignal>>{};
  final Map<String, List<VoiceMeshSignal>> _outbox =
      <String, List<VoiceMeshSignal>>{};
  final Map<VoiceMeshSource, LocalTrack> _localTracks =
      <VoiceMeshSource, LocalTrack>{};
  final CaptureQueue _microphoneQueue = CaptureQueue();
  final CaptureQueue _cameraQueue = CaptureQueue();
  final CaptureQueue _screenShareQueue = CaptureQueue();
  CameraCaptureOptions? _cameraOptions;
  ScreenShareCaptureOptions? _screenShareOptions;
  ScreenShareTargetResolver? _screenShareTarget;
  VideoDimensions? _screenShareSource;
  String? _screenShareSourceReadTrackId;
  int? _micMaxBitrate;
  bool _micMuted = true;
  bool _micWanted = false;
  bool _deafened = false;
  int _version = DateTime.now().millisecondsSinceEpoch;
  bool _closed = false;
  Future<List<RTCRtpCodecCapability>>? _videoCodecs;
  Future<List<RTCRtpCodecCapability>>? _audioCodecs;
  AudioVisualizer? _micVisualizer;
  EventsListener<AudioVisualizerEvent>? _micVisualizerListener;
  final Set<String> _speaking = <String>{};
  final Map<String, Timer> _speakingRelease = <String, Timer>{};

  Iterable<VoiceMeshPeer> get peers => _peers.values;

  @override
  int get participantCount => _peers.length + 1;

  @override
  bool get isConnected => !_closed;

  @override
  bool get isReconnecting => false;

  @override
  bool get isCameraOn => _cameraOptions != null;

  @override
  Set<String> get speakingKeys => Set<String>.unmodifiable(_speaking);

  @override
  bool get serverAnnouncesScreenShare => false;

  @override
  bool get hasScreenShare =>
      _localTracks.containsKey(VoiceMeshSource.screenShare);

  LocalTrack? localTrack(VoiceMeshSource source) => _localTracks[source];

  int nextVersion() => ++_version;

  @override
  Iterable<VoiceMediaParticipant> get participants => <VoiceMediaParticipant>[
    local,
    ..._peers.values,
  ];

  @override
  VoiceMediaParticipant? participantFor({
    required VoiceState voice,
    required String userId,
    required String? currentUserId,
    required String? localConnectionId,
  }) {
    final String? id = voice.connectionId;
    if (id == null) {
      return null;
    }
    if (id == connectionId) {
      return local;
    }
    return _peers[id];
  }

  ({int added, int removed}) syncRoster(Iterable<VoiceState> states) {
    if (_closed) {
      return (added: 0, removed: 0);
    }
    final Map<String, VoiceState>? targets = voiceMeshRosterTargets(
      states: states,
      channelId: channelId,
      connectionId: connectionId,
    );
    if (targets == null) {
      return (added: 0, removed: 0);
    }
    final Map<String, VoiceState> next = <String, VoiceState>{
      ...targets,
      for (final VoiceState state in states)
        if (state.channelId == channelId &&
            _peers.containsKey(state.connectionId))
          state.connectionId!: state,
    };
    int removed = 0;
    for (final String id in _peers.keys.toList()) {
      if (next.containsKey(id)) {
        continue;
      }
      final VoiceMeshPeer peer = _peers.remove(id)!;
      _outbox.remove(id);
      clearSpeaking(id);
      unawaited(peer.close());
      removed++;
    }
    int added = 0;
    for (final MapEntry<String, VoiceState> entry in next.entries) {
      final bool serverMuted = entry.value.mute || entry.value.suppress;
      final VoiceMeshPeer? existing = _peers[entry.key];
      if (existing != null) {
        existing.setServerMuted(muted: serverMuted);
        continue;
      }
      final VoiceMeshPeer peer = VoiceMeshPeer(
        transport: this,
        connectionId: entry.key,
        remoteUserId: entry.value.userId,
        deafened: _deafened,
        serverMuted: serverMuted,
      );
      _peers[entry.key] = peer;
      peer.start(inbox: _inbox.remove(entry.key) ?? const <VoiceMeshSignal>[]);
      added++;
    }
    if (added > 0 || removed > 0) {
      _syncAllSenders();
      notifyListeners();
    }
    return (added: added, removed: removed);
  }

  void handleSignal(VoiceSignalEvent event) {
    if (_closed || event.channelId != channelId) {
      return;
    }
    final VoiceMeshSignal? signal = parseVoiceMeshSignal(event.data);
    if (signal == null) {
      talker.debug(
        '[Voice][Mesh] Dropped malformed signal from ${event.from}.',
      );
      return;
    }
    final VoiceMeshPeer? peer = _peers[event.from];
    if (peer != null) {
      peer.handleSignal(signal);
      return;
    }
    final List<VoiceMeshSignal> inbox = _inbox.putIfAbsent(
      event.from,
      () => <VoiceMeshSignal>[],
    );
    if (inbox.length < _kInboxLimit) {
      inbox.add(signal);
    }
  }

  void handleGatewayResumed() {
    if (_closed) {
      return;
    }
    _flushOutbox();
    for (final VoiceMeshPeer peer in _peers.values.toList()) {
      peer.handleGatewayResumed();
    }
  }

  void _flushOutbox() {
    if (_outbox.isEmpty) {
      return;
    }
    final Map<String, List<VoiceMeshSignal>> pending =
        Map<String, List<VoiceMeshSignal>>.of(_outbox);
    _outbox.clear();
    for (final MapEntry<String, List<VoiceMeshSignal>> entry
        in pending.entries) {
      if (!_peers.containsKey(entry.key)) {
        continue;
      }
      for (final VoiceMeshSignal signal in entry.value) {
        send(entry.key, signal);
      }
    }
  }

  void _queueUnsent(String to, VoiceMeshSignal signal) {
    final List<VoiceMeshSignal> queue = _outbox.putIfAbsent(
      to,
      () => <VoiceMeshSignal>[],
    );
    if (queue.length >= _kOutboxLimitPerPeer) {
      queue.removeAt(0);
    }
    queue.add(signal);
  }

  VoiceMeshSendResult send(String to, VoiceMeshSignal signal) {
    if (_closed) {
      return VoiceMeshSendResult.unsent;
    }
    final Map<String, Object?> data = signal.toJson();
    final int bytes = voiceSignalFrameBytes(
      guildId: guildId,
      channelId: channelId,
      to: to,
      data: data,
    );
    if (bytes > kVoiceSignalMaxJsonBytes) {
      return VoiceMeshSendResult.oversized;
    }
    final bool sent = _sendSignal(
      guildId: guildId,
      channelId: channelId,
      to: to,
      data: data,
    );
    if (!sent) {
      _queueUnsent(to, signal);
      return VoiceMeshSendResult.unsent;
    }
    return VoiceMeshSendResult.sent;
  }

  VoiceMeshTracks tracksSnapshot() {
    return VoiceMeshTracks(
      v: nextVersion(),
      tracks: <VoiceMeshTrackInfo>[
        for (final VoiceMeshSource source in VoiceMeshSource.values)
          if (_localTracks.containsKey(source))
            VoiceMeshTrackInfo(
              source: source,
              sid: voiceMeshTrackSid(connectionId, source),
              muted: source == VoiceMeshSource.microphone && _micMuted,
              width: _videoDimensions(source)?.width,
              height: _videoDimensions(source)?.height,
            ),
      ],
    );
  }

  VideoDimensions? _videoDimensions(VoiceMeshSource source) {
    return switch (source) {
      VoiceMeshSource.camera => _cameraOptions?.params.dimensions,
      VoiceMeshSource.screenShare => _screenShareOptions?.params.dimensions,
      VoiceMeshSource.microphone || VoiceMeshSource.screenShareAudio => null,
    };
  }

  RTCRtpEncoding? encodingFor(VoiceMeshSource source) {
    switch (source) {
      case VoiceMeshSource.microphone:
        final int? maxBitrate = _micMaxBitrate;
        return maxBitrate == null
            ? null
            : RTCRtpEncoding(
                maxBitrate: maxBitrate,
                numTemporalLayers: null,
                scaleResolutionDownBy: null,
              );
      case VoiceMeshSource.screenShareAudio:
        return RTCRtpEncoding(
          maxBitrate: kOpusMaxAudioBitrateBps,
          numTemporalLayers: null,
          scaleResolutionDownBy: null,
        );
      case VoiceMeshSource.camera:
        final VideoParameters? params = _cameraOptions?.params;
        final int budget = _kCameraBudgetBps ~/ math.max(1, _peers.length);
        int? frameRate = params?.encoding?.maxFramerate;
        double scale = 1;
        if (isFluxerMobileOs) {
          frameRate = math.min(
            frameRate ?? _kPhoneCameraMaxFrameRate,
            _kPhoneCameraMaxFrameRate,
          );
          final VideoDimensions? dimensions = params?.dimensions;
          final int shortSide = dimensions == null
              ? 0
              : math.min(dimensions.width, dimensions.height);
          if (shortSide > _kPhoneCameraMaxShortSide) {
            scale = shortSide / _kPhoneCameraMaxShortSide;
          }
        }
        return RTCRtpEncoding(
          maxBitrate: math.min(params?.encoding?.maxBitrate ?? budget, budget),
          maxFramerate: frameRate,
          scaleResolutionDownBy: scale,
        );
      case VoiceMeshSource.screenShare:
        final int watchers = _peers.values
            .where(
              (VoiceMeshPeer peer) =>
                  peer.wantsFromMe(VoiceMeshSource.screenShare),
            )
            .length;
        final int budget = _kScreenShareBudgetBps ~/ math.max(1, watchers);
        final ScreenShareTarget? target = _screenShareTarget?.call(
          _screenShareSource,
        );
        if (target == null) {
          return null;
        }
        return screenShareEncoding(
          target: target,
          source: _screenShareSource,
          maxBitrateBps: math.min(target.maxBitrate, budget),
        );
    }
  }

  RTCDegradationPreference get screenShareDegradationPreference {
    final ScreenShareTarget? target = _screenShareTarget?.call(
      _screenShareSource,
    );
    return rtcDegradationPreference(
      target?.degradationPreference ?? DegradationPreference.maintainFramerate,
    );
  }

  Future<List<RTCRtpCodecCapability>> videoCodecPreferences() {
    return _videoCodecs ??= getRtpReceiverCapabilities('video').then((
      RTCRtpCapabilities capabilities,
    ) {
      final List<RTCRtpCodecCapability> codecs =
          capabilities.codecs ?? const <RTCRtpCodecCapability>[];
      return <RTCRtpCodecCapability>[
        ..._rankedH264Codecs(codecs),
        ..._codecsByMime(codecs, const <String>['video/vp8', 'video/rtx']),
      ];
    });
  }

  Future<List<RTCRtpCodecCapability>> audioCodecPreferences() {
    return _audioCodecs ??= getRtpReceiverCapabilities('audio').then(
      (RTCRtpCapabilities capabilities) => _codecsByMime(
        capabilities.codecs ?? const <RTCRtpCodecCapability>[],
        const <String>['audio/red', 'audio/opus'],
      ),
    );
  }

  void onPeerWantsChanged() {
    _syncAllSenders();
  }

  void onPeerStatusChanged() {
    if (!_closed) {
      notifyListeners();
    }
  }

  void onPeerAudioTrackAdded(VoiceMeshPeer peer) {
    if (!_closed) {
      _onRemoteAudioTrack(peer.remoteUserId);
    }
  }

  void _syncAllSenders() {
    for (final VoiceMeshPeer peer in _peers.values) {
      peer.syncSenders();
    }
    final LocalTrack? screenShare = _localTracks[VoiceMeshSource.screenShare];
    if (screenShare is LocalVideoTrack &&
        _screenShareSource == null &&
        _peers.isNotEmpty &&
        _screenShareSourceReadTrackId != screenShare.mediaStreamTrack.id) {
      unawaited(_readScreenShareSource(screenShare));
    }
  }

  void _publishLocalChange() {
    if (_closed) {
      return;
    }
    local._notify();
    final VoiceMeshTracks tracks = tracksSnapshot();
    for (final VoiceMeshPeer peer in _peers.values) {
      peer.sendTracks(tracks);
    }
    _syncAllSenders();
  }

  void reportLevel(String key, double level) {
    if (_closed) {
      return;
    }
    if (level >= _kSpeakingLevel) {
      _speakingRelease.remove(key)?.cancel();
      if (_speaking.add(key)) {
        notifyListeners();
      }
      return;
    }
    if (!_speaking.contains(key) || _speakingRelease.containsKey(key)) {
      return;
    }
    _speakingRelease[key] = Timer(_kSpeakingRelease, () {
      _speakingRelease.remove(key);
      if (!_closed && _speaking.remove(key)) {
        notifyListeners();
      }
    });
  }

  void clearSpeaking(String key) {
    _speakingRelease.remove(key)?.cancel();
    if (_speaking.remove(key) && !_closed) {
      notifyListeners();
    }
  }

  @override
  void setDeafened({required bool deafened}) {
    _deafened = deafened;
    for (final VoiceMeshPeer peer in _peers.values) {
      peer.setDeafened(deafened: deafened);
    }
  }

  bool _micGateOpen = true;

  @override
  void setMicrophoneGate(VoiceMicrophoneGate gate) {
    _micGateOpen = gate.open;
    if (_micWanted) {
      _applyMicrophoneEnabled();
    }
  }

  void _applyMicrophoneEnabled() {
    _localTracks[VoiceMeshSource.microphone]?.mediaStreamTrack.enabled =
        _micWanted && _micGateOpen;
  }

  @override
  Future<void> setMicrophoneEnabled({
    required bool enabled,
    required AudioCaptureOptions options,
    required VoiceEngineCapture engine,
    required double inputGain,
    required int? maxBitrate,
  }) async {
    _micMaxBitrate = maxBitrate;
    _micWanted = enabled;
    _applyMicrophoneEnabled();
    if (!enabled) {
      if (!_micMuted) {
        _micMuted = true;
        _publishLocalChange();
      }
      return;
    }
    if (!_localTracks.containsKey(VoiceMeshSource.microphone)) {
      await _microphoneQueue.run((_) async {
        if (_micWanted &&
            !_localTracks.containsKey(VoiceMeshSource.microphone)) {
          await _openMicrophone(options: options, inputGain: inputGain);
        }
      });
    }
    _micMuted = !_micWanted;
    _publishLocalChange();
  }

  @override
  void setAudioHeld({required bool held}) {}

  @override
  Future<void> refreshMicrophone({
    required AudioCaptureOptions options,
    required VoiceEngineCapture engine,
    required double inputGain,
    bool reopen = false,
  }) {
    return _microphoneQueue.run((_) async {
      if (!_localTracks.containsKey(VoiceMeshSource.microphone)) {
        return;
      }
      await _openMicrophone(options: options, inputGain: inputGain);
      _publishLocalChange();
    });
  }

  @override
  Future<void> selectOutput(String deviceId) async {}

  @override
  Future<void> selectStreamOutput(String deviceId) async {}

  @override
  Future<void> applyInputGain(double inputGain) async {
    final LocalTrack? track = _localTracks[VoiceMeshSource.microphone];
    if (track == null) {
      return;
    }
    await Helper.setVolume(inputGain, track.mediaStreamTrack);
  }

  Future<void> _openMicrophone({
    required AudioCaptureOptions options,
    required double inputGain,
  }) async {
    final LocalAudioTrack track = await createVoiceMicrophoneTrack(options);
    if (_closed) {
      await track.dispose();
      return;
    }
    await track.start();
    await Helper.setVolume(inputGain, track.mediaStreamTrack);
    await _stopMicVisualizer();
    track.mediaStreamTrack.enabled = _micWanted && _micGateOpen;
    await _replaceLocalTrack(VoiceMeshSource.microphone, track);
    if (_closed) {
      return;
    }
    final AudioVisualizer visualizer = createVisualizer(
      track,
      options: const AudioVisualizerOptions(barCount: 8),
    );
    _micVisualizer = visualizer;
    _micVisualizerListener = visualizer.createListener()
      ..on<AudioVisualizerEvent>((AudioVisualizerEvent event) {
        reportLevel(connectionId, audioVisualizerPeak(event));
      });
    try {
      await visualizer.start();
    } on Object catch (error) {
      talker.debug('[Voice][Mesh] Local visualizer failed: $error');
    }
  }

  Future<void> _stopMicVisualizer() async {
    final AudioVisualizer? visualizer = _micVisualizer;
    final EventsListener<AudioVisualizerEvent>? listener =
        _micVisualizerListener;
    _micVisualizer = null;
    _micVisualizerListener = null;
    await listener?.dispose();
    if (visualizer != null) {
      await visualizer.stop();
      await visualizer.dispose();
    }
    clearSpeaking(connectionId);
  }

  @override
  Future<void> setCamera(CameraCaptureOptions? options) async {
    if (options == null) {
      _cameraOptions = null;
      await _cameraQueue.stop(
        () => _replaceLocalTrack(VoiceMeshSource.camera, null),
      );
      _publishLocalChange();
      return;
    }
    await _cameraQueue.run((bool Function() isWanted) async {
      if (_localTracks.containsKey(VoiceMeshSource.camera)) {
        await _applyCameraOptions(options, isWanted);
      } else {
        await _openCamera(options, isWanted);
      }
    });
  }

  @override
  Future<void> applyCameraOptions(CameraCaptureOptions options) {
    return _cameraQueue.run(
      (bool Function() isWanted) => _applyCameraOptions(options, isWanted),
    );
  }

  Future<void> _applyCameraOptions(
    CameraCaptureOptions options,
    bool Function() isWanted,
  ) async {
    final LocalTrack? track = _localTracks[VoiceMeshSource.camera];
    if (track is! LocalVideoTrack) {
      return;
    }
    final VideoCaptureOptions current = track.currentOptions;
    if (current is CameraCaptureOptions) {
      if (cameraCaptureOptionsMatch(current, options)) {
        return;
      }
      if (isNativeMobileVoiceCameraPlatform() &&
          isCameraFacingOnlyChange(current: current, next: options)) {
        await Helper.switchCamera(
          track.mediaStreamTrack,
        ).timeout(_kCameraSwitchTimeout);
        track.currentOptions = current.copyWith(
          cameraPosition: options.cameraPosition,
        );
        if (isWanted()) {
          _cameraOptions = options;
        }
        return;
      }
    }
    await _openCamera(options, isWanted);
  }

  @override
  Future<void> restartCamera(CameraCaptureOptions options) {
    return _cameraQueue.run((bool Function() isWanted) async {
      if (_localTracks.containsKey(VoiceMeshSource.camera)) {
        await _openCamera(options, isWanted);
      }
    });
  }

  Future<void> _openCamera(
    CameraCaptureOptions options,
    bool Function() isWanted,
  ) async {
    await _replaceLocalTrack(VoiceMeshSource.camera, null);
    if (!isWanted()) {
      return;
    }
    LocalVideoTrack? track;
    try {
      track = await LocalVideoTrack.createCameraTrack(options);
      await track.start();
    } on Object {
      await track?.dispose();
      if (isWanted()) {
        _cameraOptions = null;
        _publishLocalChange();
      }
      rethrow;
    }
    if (!isWanted()) {
      await track.dispose();
      return;
    }
    _cameraOptions = options;
    await _replaceLocalTrack(VoiceMeshSource.camera, track);
    _publishLocalChange();
  }

  @override
  Future<bool> setScreenShare(
    ScreenShareCaptureOptions? options, {
    ScreenShareTargetResolver? target,
    bool shareAudio = false,
    void Function(Object? error)? onBroadcastSettled,
  }) async {
    if (options == null) {
      _screenShareOptions = null;
      _screenShareTarget = null;
      _screenShareSource = null;
      await _screenShareQueue.stop(() => _replaceScreenShareTracks(null, null));
      _publishLocalChange();
      return false;
    }
    await _screenShareQueue.run(
      (bool Function() isWanted) => _openScreenShare(options, target, isWanted),
    );
    return false;
  }

  Future<void> _replaceScreenShareTracks(
    LocalVideoTrack? video,
    LocalAudioTrack? audio,
  ) {
    return Future.wait<void>(<Future<void>>[
      _replaceLocalTrack(VoiceMeshSource.screenShare, video),
      _replaceLocalTrack(VoiceMeshSource.screenShareAudio, audio),
    ]);
  }

  Future<void> _openScreenShare(
    ScreenShareCaptureOptions options,
    ScreenShareTargetResolver? target,
    bool Function() isWanted,
  ) async {
    List<LocalTrack> tracks = const <LocalTrack>[];
    LocalVideoTrack? video;
    LocalAudioTrack? audio;
    try {
      tracks = options.captureScreenAudio
          ? await LocalVideoTrack.createScreenShareTracksWithAudio(options)
          : <LocalTrack>[await LocalVideoTrack.createScreenShareTrack(options)];
      for (final LocalTrack track in tracks) {
        await track.start();
        if (track is LocalVideoTrack) {
          video = track;
        } else if (track is LocalAudioTrack) {
          audio = track;
        }
      }
    } on Object {
      for (final LocalTrack track in tracks) {
        await track.dispose();
      }
      rethrow;
    }
    if (!isWanted()) {
      for (final LocalTrack track in tracks) {
        await track.dispose();
      }
      return;
    }
    _screenShareOptions = options;
    _screenShareTarget = target;
    _screenShareSource = nativeMobileScreenCaptureDimensions();
    if (video != null) {
      final LocalVideoTrack shared = video;
      shared.mediaStreamTrack.onEnded = () {
        if (identical(_localTracks[VoiceMeshSource.screenShare], shared)) {
          unawaited(setScreenShare(null));
        }
      };
    }
    await _replaceScreenShareTracks(video, audio);
    _publishLocalChange();
  }

  @override
  Future<bool> requestScreenCapture() => Helper.requestCapturePermission();

  @override
  Future<void> applyScreenShareTarget({
    required ScreenShareCaptureOptions options,
    required ScreenShareTargetResolver target,
  }) {
    return _screenShareQueue.run((bool Function() isWanted) async {
      if (!_localTracks.containsKey(VoiceMeshSource.screenShare)) {
        return;
      }
      final ScreenShareCaptureOptions next = options.copyWith(
        sourceId: _screenShareOptions?.deviceId,
      );
      if (canRestartScreenCaptureSilently &&
          _screenShareOptions?.maxFrameRate != next.maxFrameRate) {
        await _openScreenShare(next, target, isWanted);
        return;
      }
      _screenShareOptions = next;
      _screenShareTarget = target;
      _syncAllSenders();
    });
  }

  @override
  Future<VideoSnapshot?> snapshotScreenShare({required int maxLongEdge}) =>
      snapshotTrack(
        _localTracks[VoiceMeshSource.screenShare],
        maxLongEdge: maxLongEdge,
      );

  Future<void> _readScreenShareSource(LocalVideoTrack video) async {
    final VoiceMeshPeer? peer = _peers.values.firstOrNull;
    if (peer == null) {
      return;
    }
    _screenShareSourceReadTrackId = video.mediaStreamTrack.id;
    final VideoDimensions? source = await readScreenShareSourceDimensions(
      peer.getStats,
      trackId: video.mediaStreamTrack.id,
    );
    if (source == null ||
        _closed ||
        !identical(_localTracks[VoiceMeshSource.screenShare], video)) {
      return;
    }
    _screenShareSource = source;
    _syncAllSenders();
  }

  Future<void> _replaceLocalTrack(
    VoiceMeshSource source,
    LocalTrack? track,
  ) async {
    if (_closed && track != null) {
      await track.dispose();
      return;
    }
    final LocalTrack? previous = track == null
        ? _localTracks.remove(source)
        : _localTracks[source];
    if (track != null) {
      _localTracks[source] = track;
    }
    if (previous != null && !identical(previous, track)) {
      try {
        await previous.dispose();
      } on Object catch (error) {
        talker.debug('[Voice][Mesh] Local track dispose failed: $error');
      }
    }
  }

  @override
  EngineVideoEncoder? get cameraEncoder => null;

  @override
  EngineVideoEncoder? get screenEncoder => null;

  @override
  EngineCallQuality? get quality => null;

  @override
  Future<int?> roundTripMs() async {
    int? worst;
    for (final VoiceMeshPeer peer in _peers.values.toList()) {
      try {
        final int? ms = candidatePairRoundTripMs(await peer.getStats());
        if (ms != null) {
          worst = worst == null ? ms : math.max(worst, ms);
        }
      } on Object catch (error) {
        talker.debug('[Voice][Mesh] Peer stats failed: $error');
      }
    }
    return worst;
  }

  @override
  Future<void> close() async {
    if (_closed) {
      return;
    }
    _closed = true;
    _microphoneQueue.close();
    _cameraQueue.close();
    _screenShareQueue.close();
    for (final Timer timer in _speakingRelease.values) {
      timer.cancel();
    }
    _speakingRelease.clear();
    _speaking.clear();
    _inbox.clear();
    _outbox.clear();
    final List<VoiceMeshPeer> peers = _peers.values.toList();
    _peers.clear();
    await _stopMicVisualizer();
    for (final VoiceMeshPeer peer in peers) {
      await peer.close();
    }
    for (final VoiceMeshSource source in VoiceMeshSource.values) {
      await _replaceLocalTrack(source, null);
    }
  }
}

class VoiceMeshLocalParticipant extends ChangeNotifier
    implements VoiceMediaParticipant {
  VoiceMeshLocalParticipant._(this._transport);

  final VoiceMeshTransport _transport;

  void _notify() => notifyListeners();

  LocalVideoTrack? _videoTrack(VoiceMeshSource source) {
    final LocalTrack? track = _transport.localTrack(source);
    return track is LocalVideoTrack ? track : null;
  }

  @override
  String get identity => _transport.connectionId;

  @override
  String? get userId => _transport.userId;

  @override
  bool get hasCamera => cameraTrack != null;

  @override
  VoiceVideo? get cameraTrack =>
      WebRtcVoiceVideo.of(_videoTrack(VoiceMeshSource.camera));

  @override
  bool get hasScreenShare => screenShareTrack != null;

  @override
  VoiceVideo? get screenShareTrack =>
      WebRtcVoiceVideo.of(_videoTrack(VoiceMeshSource.screenShare));

  @override
  bool get hasSeparateScreenShareAudio => false;

  @override
  bool get hasScreenShareAudio => screenShareAudioTrack != null;

  @override
  AudioTrack? get screenShareAudioTrack {
    final LocalTrack? track = _transport.localTrack(
      VoiceMeshSource.screenShareAudio,
    );
    return track is LocalAudioTrack ? track : null;
  }

  @override
  VideoDimensions? get screenShareDimensions =>
      _transport._videoDimensions(VoiceMeshSource.screenShare);

  @override
  Iterable<AudioTrack> get voiceAudioTracks => const <AudioTrack>[];

  @override
  bool get directConnectionFailed => false;

  @override
  Future<void> setVideoWanted(
    TrackSource source, {
    required bool wanted,
    VideoQuality? quality,
  }) async {}

  @override
  Future<void> setScreenShareAudioWanted({required bool wanted}) async {}
}
