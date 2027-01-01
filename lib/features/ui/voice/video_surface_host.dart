import 'package:fluxer_app/features/voice/utils/pip/video_surface_registry.dart';
import 'package:fluxer_app/material_ui.dart';

mixin VoiceVideoSurfaceHost<T extends StatefulWidget> on State<T>
    implements VoiceVideoSurface {
  String? _surfaceKey;

  @override
  Rect? get globalRect =>
      mounted ? voiceVideoSurfaceGlobalRect(context.findRenderObject()) : null;

  void registerSurface(String? key) {
    if (!VoiceVideoSurfaceRegistry.instance.enabled) {
      return;
    }
    final String? previous = _surfaceKey;
    if (previous == key) {
      return;
    }
    if (previous != null) {
      VoiceVideoSurfaceRegistry.instance.remove(previous, this);
    }
    _surfaceKey = key;
    if (key != null) {
      VoiceVideoSurfaceRegistry.instance.add(key, this);
    }
  }

  void markSurfaceChanged() {
    final String? key = _surfaceKey;
    if (key != null) {
      VoiceVideoSurfaceRegistry.instance.markChanged(key);
    }
  }

  @override
  void dispose() {
    registerSurface(null);
    super.dispose();
  }
}
