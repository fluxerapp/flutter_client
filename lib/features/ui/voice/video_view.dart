import 'package:fluxer_app/features/ui/voice/cached_video_track.dart';
import 'package:fluxer_app/features/ui/voice/engine_video_surface.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:livekit_client/livekit_client.dart';

class VoiceVideoView extends StatelessWidget {
  const VoiceVideoView({
    required this.video,
    required this.fit,
    required this.mirrorMode,
    super.key,
  });

  final VoiceVideo video;
  final VideoViewFit fit;
  final VideoViewMirrorMode mirrorMode;

  @override
  Widget build(BuildContext context) {
    return switch (video) {
      WebRtcVoiceVideo(:final VideoTrack track) => VoiceCachedVideoTrack(
        track: track,
        fit: fit,
        mirrorMode: mirrorMode,
      ),
      EngineVoiceVideo(:final EngineVideo video) => VoiceEngineVideoSurface(
        video: video,
        fit: switch (fit) {
          VideoViewFit.contain => BoxFit.contain,
          VideoViewFit.cover => BoxFit.cover,
        },
        mirror: mirrorMode == VideoViewMirrorMode.mirror,
      ),
    };
  }
}
