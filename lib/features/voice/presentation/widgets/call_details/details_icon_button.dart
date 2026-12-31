import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_fade_switcher.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class CallDetailsIconButton extends StatelessWidget {
  const CallDetailsIconButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.color,
    super.key,
  });

  static const double _kSize = 28;
  static const double _kIconSize = 16;
  static const double _kIconScale = 0.6;

  final PhosphorIconData icon;
  final String label;
  final VoidCallback onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final double size = usesDesktopPointerUi(context)
        ? _kSize
        : context.layout.touchTargetMin;
    return FluxerTooltip(
      message: label,
      excludeFromSemantics: true,
      child: FluxerTappable(
        onTap: onPressed,
        semanticLabel: label,
        excludeChildSemantics: true,
        focusRingRadius: context.layout.radiusMd,
        builder: (BuildContext context, Set<WidgetState> states) {
          final bool hovered = states.contains(WidgetState.hovered);
          return Container(
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: hovered ? colors.backgroundModifierHover : null,
              borderRadius: context.layout.radiusMd,
            ),
            child: FluxerFadeSwitcher(
              value: icon,
              alignment: Alignment.center,
              minScale: _kIconScale,
              child: PhosphorIcon(
                icon,
                size: _kIconSize,
                color:
                    color ??
                    (hovered ? colors.textPrimary : colors.textPrimaryMuted),
              ),
            ),
          );
        },
      ),
    );
  }
}
