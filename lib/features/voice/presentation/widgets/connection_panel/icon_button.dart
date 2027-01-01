import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class ConnectionPanelIconButton extends StatelessWidget {
  const ConnectionPanelIconButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.isDanger = false,
    this.isLit = false,
    this.toggled,
    super.key,
  });

  static double sizeOf(BuildContext context) =>
      usesDesktopPointerUi(context) ? _kSize : context.layout.touchTargetMin;

  static const double _kSize = 32;
  static const double _kIconSize = 20;

  final PhosphorIconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool isDanger;
  final bool isLit;
  final bool? toggled;

  @override
  Widget build(BuildContext context) {
    final FluxerColorTheme colors = context.colors;
    final double size = sizeOf(context);
    return FluxerTooltip(
      message: label,
      excludeFromSemantics: true,
      child: FluxerTappable(
        onTap: onPressed,
        semanticLabel: label,
        toggled: toggled,
        excludeChildSemantics: true,
        focusRingRadius: context.layout.radiusLg,
        builder: (BuildContext context, Set<WidgetState> states) {
          final bool hovered = states.contains(WidgetState.hovered);
          return AnimatedContainer(
            duration: context.motion.fast,
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: !hovered
                  ? colors.backgroundTertiary.withValues(alpha: 0)
                  : isDanger
                  ? colors.statusDanger
                  : colors.backgroundTertiary,
              borderRadius: context.layout.radiusLg,
            ),
            child: PhosphorIcon(
              icon,
              size: _kIconSize,
              color: hovered && isDanger
                  ? Colors.white
                  : hovered || isLit
                  ? colors.controlButtonHoverText
                  : colors.controlButtonNormalText,
            ),
          );
        },
      ),
    );
  }
}
