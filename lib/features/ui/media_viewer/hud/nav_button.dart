import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/focus_ring/fluxer_focus_ring.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/pressable.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/surface.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class MediaViewerNavButton extends StatelessWidget {
  const MediaViewerNavButton({
    required this.icon,
    required this.tooltip,
    required this.tooltipPosition,
    required this.onPressed,
    super.key,
  });

  static const double kSize = 48;
  static const double _kRadius = 18;
  static const double _kIconSize = 24;
  static const double _kFocusRingOutset = 2;
  static const Color _kHover = Color(0x21FFFFFF);
  static const Color _kIcon = Color(0xB8FFFFFF);
  static const Color _kIconHover = Color(0xEBFFFFFF);

  final IconData icon;
  final String tooltip;
  final FluxerTooltipPosition tooltipPosition;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return MediaViewerPressable(
      tooltip: tooltip,
      tooltipPosition: tooltipPosition,
      onPressed: onPressed,
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool hovered = states.contains(WidgetState.hovered);
        final Duration duration = context.motion.normal;
        return FluxerFocusRing(
          focused: states.contains(WidgetState.focused),
          borderRadius: BorderRadius.circular(_kRadius),
          outset: _kFocusRingOutset,
          child: AnimatedSlide(
            duration: duration,
            curve: Curves.ease,
            offset: states.contains(WidgetState.pressed)
                ? const Offset(0, 1 / kSize)
                : Offset.zero,
            child: MediaViewerSurface(
              size: kSize,
              radius: _kRadius,
              color: hovered ? _kHover : MediaViewerSurface.kBackground,
              child: Center(
                child: TweenAnimationBuilder<Color?>(
                  duration: duration,
                  curve: Curves.ease,
                  tween: ColorTween(end: hovered ? _kIconHover : _kIcon),
                  builder: (BuildContext context, Color? color, _) =>
                      PhosphorIcon(icon, size: _kIconSize, color: color),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
