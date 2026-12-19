import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/focus_ring/fluxer_focus_ring.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class LocationTabIconButton extends StatelessWidget {
  const LocationTabIconButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.tooltip,
    this.enabled = true,
    this.size = 28,
    this.hitArea,
    this.iconSize = 16,
    this.radius = 6,
    super.key,
  });

  final PhosphorIconData icon;
  final String label;
  final String? tooltip;
  final VoidCallback onTap;
  final bool enabled;
  final double size;
  final Size? hitArea;
  final double iconSize;
  final double radius;

  @override
  Widget build(BuildContext context) => FluxerTooltip(
    message: tooltip ?? label,
    position: FluxerTooltipPosition.below,
    excludeFromSemantics: true,
    child: FluxerTappable(
      onTap: onTap,
      enabled: enabled,
      container: true,
      semanticLabel: label,
      excludeChildSemantics: true,
      showFocusRing: false,
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool hovered = states.contains(WidgetState.hovered);
        return SizedBox.fromSize(
          size: hitArea ?? Size.square(size),
          child: Center(
            child: FluxerFocusRing(
              focused: states.contains(WidgetState.focused),
              borderRadius: BorderRadius.circular(radius),
              child: Container(
                width: size,
                height: size,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: hovered
                      ? context.colors.backgroundModifierHover
                      : null,
                  borderRadius: BorderRadius.circular(radius),
                ),
                child: PhosphorIcon(
                  icon,
                  size: iconSize,
                  color: !enabled
                      ? context.colors.textPrimaryMuted
                      : hovered
                      ? context.colors.textPrimary
                      : context.colors.textSecondary,
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
