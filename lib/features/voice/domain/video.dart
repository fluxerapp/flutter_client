import 'package:flutter/foundation.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:livekit_client/livekit_client.dart';

@immutable
sealed class VoiceVideo {
  const VoiceVideo();

  VideoTrack? get webRtcTrack => null;
}

class WebRtcVoiceVideo extends VoiceVideo {
  const WebRtcVoiceVideo(this.track);

  static WebRtcVoiceVideo? of(VideoTrack? track) =>
      track == null ? null : WebRtcVoiceVideo(track);

  final VideoTrack track;

  @override
  VideoTrack get webRtcTrack => track;

  @override
  bool operator ==(Object other) =>
      other is WebRtcVoiceVideo && identical(other.track, track);

  @override
  int get hashCode => identityHashCode(track);
}

class EngineVoiceVideo extends VoiceVideo {
  const EngineVoiceVideo(this.video);

  static EngineVoiceVideo? of(EngineVideo? video) =>
      video == null ? null : EngineVoiceVideo(video);

  final EngineVideo video;

  @override
  bool operator ==(Object other) =>
      other is EngineVoiceVideo && identical(other.video, video);

  @override
  int get hashCode => identityHashCode(video);
}
