import 'package:fluxer_app/features/ui/voice/cached_video_track.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_voice/fluxer_voice.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:livekit_client/livekit_client.dart';

String engineVideoSurfaceKey(EngineVideo video) => 'engine:${video.id}';

String voiceVideoSurfaceKey(VoiceVideo video) => switch (video) {
  WebRtcVoiceVideo(:final VideoTrack track) => voiceVideoTrackCacheKey(track),
  EngineVoiceVideo(:final EngineVideo video) => engineVideoSurfaceKey(video),
};

VoicePipVideoSource? voicePipVideoSourceFor(VoiceVideo video) {
  switch (video) {
    case WebRtcVoiceVideo(:final VideoTrack track):
      final String? trackId = track.mediaStreamTrack.id;
      return trackId == null || trackId.isEmpty
          ? null
          : VoicePipVideoSource.webRtcTrack(trackId);
    case EngineVoiceVideo(:final EngineVideo video):
      return VoicePipVideoSource.engineVideo(video.id);
  }
}
