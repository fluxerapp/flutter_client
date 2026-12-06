import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_overlay_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceDesktopStageHudItem extends ConsumerStatefulWidget {
  const VoiceDesktopStageHudItem({
    required this.pinned,
    required this.child,
    super.key,
  });

  final bool pinned;
  final Widget child;

  @override
  ConsumerState<VoiceDesktopStageHudItem> createState() =>
      _VoiceDesktopStageHudItemState();
}

class _VoiceDesktopStageHudItemState
    extends ConsumerState<VoiceDesktopStageHudItem> {
  static const Duration _kFade = Duration(milliseconds: 160);

  bool _hovered = false;

  void _setHovered(bool value) {
    if (_hovered != value) {
      setState(() => _hovered = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool overlay = ref.watch(
      voiceCallOverlayProvider.select(
        (VoiceCallOverlayState state) => state.showsOverlay,
      ),
    );
    final bool visible = widget.pinned || overlay || _hovered;
    return MouseRegion(
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: IgnorePointer(
        ignoring: !visible,
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : _kFade,
          curve: Curves.easeOut,
          child: widget.child,
        ),
      ),
    );
  }
}
