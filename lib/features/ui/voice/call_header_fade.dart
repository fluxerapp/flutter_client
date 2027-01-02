import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/voice/overlay_fade.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_mode.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/mode.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceCallHeaderFade extends ConsumerWidget {
  const VoiceCallHeaderFade({
    required this.child,
    this.enabled = true,
    super.key,
  });

  final bool enabled;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return VoiceOverlayFade(
      followsOverlay: enabled,
      isHidden:
          enabled && watchStreamViewMode(context, ref) != StreamViewMode.call,
      child: child,
    );
  }
}
