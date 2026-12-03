import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/features/voice/utils/pip/pip_morph.dart';
import 'package:fluxer_app/features/voice/utils/pip/stage_pip_tile.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStagePipSlot extends ConsumerWidget {
  const VoiceStagePipSlot({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final VoicePipOverlayPhase phase = ref.watch(voicePipOverlayPhaseProvider);
    if (!voicePipHostsFeatured(phase)) {
      return child;
    }
    final String? featured = ref.watch(voicePipFeaturedTileIdProvider);
    if (featured == null || voiceStagePipChannelId(featured) == null) {
      return child;
    }
    return KeyedSubtree(
      key: kVoicePipExpandSlotKey,
      child: Visibility(
        visible: !voicePipHidesFeaturedTile(phase),
        maintainSize: true,
        maintainAnimation: true,
        maintainState: true,
        child: child,
      ),
    );
  }
}
