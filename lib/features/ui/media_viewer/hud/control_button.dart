import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/focus_ring/fluxer_focus_ring.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/pressable.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/surface.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class MediaViewerControlButton extends StatelessWidget {
  const MediaViewerControlButton({
    required this.icon,
    required this.tooltip,
    this.onPressed,
    this.active = false,
    this.surface = false,
    this.iconSize = _kIconSize,
    this.tooltipPosition = FluxerTooltipPosition.above,
    super.key,
  });

  static const double kSize = 38;
  static const double _kRadius = 12;
  static const double _kIconSize = 20;
  static const double _kDisabledOpacity = 0.38;
  static const double _kFocusRingOutset = 2;
  static const Color _kIdle = Color(0x00FFFFFF);
  static const Color _kHover = Color(0x24FFFFFF);
  static const Color _kActive = Color(0x29FFFFFF);
  static const Color _kActiveHover = Color(0x38FFFFFF);
  static const BorderRadius _kBorderRadius = BorderRadius.all(
    Radius.circular(_kRadius),
  );

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool active;
  final bool surface;
  final double iconSize;
  final FluxerTooltipPosition tooltipPosition;

  Color _background(Set<WidgetState> states) {
    final bool hovered = states.contains(WidgetState.hovered);
    if (active) {
      return hovered ? _kActiveHover : _kActive;
    }
    return hovered ? _kHover : _kIdle;
  }

  @override
  Widget build(BuildContext context) {
    return MediaViewerPressable(
      tooltip: tooltip,
      tooltipPosition: tooltipPosition,
      toggled: active ? true : null,
      onPressed: onPressed,
      builder: (BuildContext context, Set<WidgetState> states) {
        final Widget glyph = Center(
          child: PhosphorIcon(icon, size: iconSize, color: Colors.white),
        );
        final Widget button = surface
            ? MediaViewerSurface(size: kSize, radius: _kRadius, child: glyph)
            : AnimatedContainer(
                duration: context.motion.normal,
                curve: Curves.easeOut,
                width: kSize,
                height: kSize,
                transform: states.contains(WidgetState.pressed)
                    ? Matrix4.translationValues(0, 1, 0)
                    : Matrix4.identity(),
                decoration: BoxDecoration(
                  color: _background(states),
                  borderRadius: _kBorderRadius,
                ),
                child: glyph,
              );
        return FluxerFocusRing(
          focused: states.contains(WidgetState.focused),
          borderRadius: _kBorderRadius,
          outset: _kFocusRingOutset,
          child: Opacity(
            opacity: states.contains(WidgetState.disabled)
                ? _kDisabledOpacity
                : 1,
            child: button,
          ),
        );
      },
    );
  }
}
