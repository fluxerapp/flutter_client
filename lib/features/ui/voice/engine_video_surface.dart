import 'package:fluxer_app/features/ui/voice/video_surface_host.dart';
import 'package:fluxer_app/features/voice/utils/media/pip_video_source.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

class VoiceEngineVideoSurface extends StatefulWidget {
  const VoiceEngineVideoSurface({
    required this.video,
    required this.fit,
    required this.mirror,
    super.key,
  });

  final EngineVideo video;
  final BoxFit fit;
  final bool mirror;

  @override
  State<VoiceEngineVideoSurface> createState() =>
      _VoiceEngineVideoSurfaceState();
}

class _VoiceEngineVideoSurfaceState extends State<VoiceEngineVideoSurface>
    with VoiceVideoSurfaceHost<VoiceEngineVideoSurface> {
  @override
  Size? get videoSize => widget.video.size;

  @override
  void initState() {
    super.initState();
    _attach();
  }

  @override
  void didUpdateWidget(VoiceEngineVideoSurface oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.video, widget.video)) {
      oldWidget.video.removeListener(markSurfaceChanged);
      _attach();
    }
  }

  @override
  void dispose() {
    widget.video.removeListener(markSurfaceChanged);
    super.dispose();
  }

  void _attach() {
    widget.video.addListener(markSurfaceChanged);
    registerSurface(engineVideoSurfaceKey(widget.video));
  }

  @override
  Widget build(BuildContext context) {
    return EngineVideoView(
      video: widget.video,
      fit: widget.fit,
      mirror: widget.mirror,
    );
  }
}
