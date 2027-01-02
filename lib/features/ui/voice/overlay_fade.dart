import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceOverlayFade extends ConsumerWidget {
  const VoiceOverlayFade({
    required this.child,
    this.followsOverlay = true,
    this.isHidden = false,
    this.travel = 0,
    super.key,
  });

  final bool followsOverlay;
  final bool isHidden;
  final double travel;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool visible =
        !isHidden &&
        (!followsOverlay ||
            ref.watch(
              voiceCallOverlayProvider.select(
                (VoiceCallOverlayState state) => state.showsOverlay,
              ),
            ));
    return IgnorePointer(
      ignoring: !visible,
      child: ExcludeSemantics(
        excluding: !visible,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(end: visible ? 1 : 0),
          duration: context.motion.normal,
          curve: context.motion.curve,
          builder: (BuildContext _, double t, Widget? child) => Opacity(
            opacity: t,
            child: Transform.translate(
              offset: Offset(0, (1 - t) * travel),
              child: child,
            ),
          ),
          child: RepaintBoundary(child: child),
        ),
      ),
    );
  }
}
