import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/stream_quality_submenu.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/material_ui.dart';

typedef VoiceHudMenuBuilder = Widget Function(VoidCallback close);

Future<void> showVoiceHudMenu(
  BuildContext anchor,
  WidgetRef ref, {
  required VoiceHudMenuBuilder builder,
  FluxerDesktopPlacement placement = FluxerDesktopPlacement.aboveStart,
}) => showVoiceHudPopout(
  anchor,
  ref,
  placement: placement,
  builder: (VoidCallback close) => FluxerDesktopMenuPanel(
    width: VoiceStreamQualitySubmenu.kMenuWidth,
    child: SingleChildScrollView(child: builder(close)),
  ),
);

Future<void> showVoiceHudPopout(
  BuildContext anchor,
  WidgetRef ref, {
  required VoiceHudMenuBuilder builder,
  required FluxerDesktopPlacement placement,
}) async {
  final RenderObject? renderObject = anchor.findRenderObject();
  if (renderObject is! RenderBox || !renderObject.hasSize) {
    return;
  }
  final Rect anchorRect =
      renderObject.localToGlobal(Offset.zero) & renderObject.size;
  final VoiceCallOverlay overlay = ref.read(voiceCallOverlayProvider.notifier)
    ..setMenuPinned(value: true);
  try {
    await pushFluxerDesktopMenu<void>(
      anchor,
      position: anchorRect.topLeft,
      anchorRect: anchorRect,
      placement: placement,
      builder: (BuildContext menuContext, VoidCallback close) => builder(close),
    );
  } finally {
    overlay.setMenuPinned(value: false);
  }
}
