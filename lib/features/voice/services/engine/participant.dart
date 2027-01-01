import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:livekit_client/livekit_client.dart';

typedef EngineVideoWantSink = void Function(String sessionId, int? quality);

class EngineMediaParticipant implements VoiceMediaParticipant {
  EngineMediaParticipant(
    this._participant,
    this._streams, {
    this._localCamera,
    this._localScreen,
    this._onCameraWanted,
  });

  final EngineParticipant _participant;
  final EngineStreams _streams;
  final VideoTrack? Function()? _localCamera;
  final VideoTrack? Function()? _localScreen;
  final EngineVideoWantSink? _onCameraWanted;

  late final Listenable _changes = Listenable.merge(<Listenable>[
    _participant,
    _streams,
  ]);

  EngineStream? get _stream => _streams.streamOf(identity);

  @override
  String get identity => _participant.sessionId;

  @override
  String get userId => _participant.userId;

  @override
  void addListener(VoidCallback listener) => _changes.addListener(listener);

  @override
  void removeListener(VoidCallback listener) =>
      _changes.removeListener(listener);

  @override
  bool get hasCamera => cameraTrack != null;

  @override
  VoiceVideo? get cameraTrack =>
      WebRtcVoiceVideo.of(_localCamera?.call()) ??
      EngineVoiceVideo.of(_participant.camera);

  @override
  bool get hasScreenShare => _stream?.isConnected ?? false;

  @override
  VoiceVideo? get screenShareTrack =>
      WebRtcVoiceVideo.of(_localScreen?.call()) ??
      EngineVoiceVideo.of(_stream?.video);

  @override
  bool get hasScreenShareAudio => _stream?.hasAudio ?? false;

  @override
  AudioTrack? get screenShareAudioTrack => null;

  @override
  VideoDimensions? get screenShareDimensions {
    final size = _stream?.video?.size;
    return size == null
        ? null
        : VideoDimensions(size.width.round(), size.height.round());
  }

  @override
  Iterable<AudioTrack> get voiceAudioTracks => const <AudioTrack>[];

  @override
  bool get directConnectionFailed => _participant.isUnreachable;

  @override
  bool get hasSeparateScreenShareAudio => true;

  @override
  Future<void> setVideoWanted(
    TrackSource source, {
    required bool wanted,
    VideoQuality? quality,
  }) async {
    if (source == TrackSource.screenShareVideo) {
      _streams.setVideoShown(
        identity,
        shown: wanted,
        focused: quality == null || quality == VideoQuality.HIGH,
      );
    } else if (source == TrackSource.camera) {
      _onCameraWanted?.call(
        identity,
        wanted ? _videoQuality(quality ?? VideoQuality.HIGH) : null,
      );
    }
  }

  @override
  Future<void> setScreenShareAudioWanted({required bool wanted}) async {}
}

int _videoQuality(VideoQuality quality) => switch (quality) {
  VideoQuality.HIGH => 100,
  VideoQuality.MEDIUM => 50,
  VideoQuality.LOW => 25,
};
