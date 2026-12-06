import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageCornerButton extends StatelessWidget {
  const VoiceStageCornerButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.focusNode,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final FocusNode? focusNode;

  static const double _kSize = 32;
  static const double _kIconSize = 20;

  @override
  Widget build(BuildContext context) {
    final bool light = Theme.of(context).brightness == Brightness.light;
    return FluxerTooltip(
      message: label,
      position: FluxerTooltipPosition.below,
      excludeFromSemantics: true,
      child: FluxerTappable(
        onTap: onPressed,
        focusNode: focusNode,
        semanticLabel: label,
        excludeChildSemantics: true,
        focusRingRadius: context.layout.radiusLg,
        builder: (BuildContext context, Set<WidgetState> states) {
          final bool hovered = states.contains(WidgetState.hovered);
          return AnimatedContainer(
            duration: context.motion.fast,
            width: _kSize,
            height: _kSize,
            decoration: BoxDecoration(
              color: hovered
                  ? (light
                        ? context.colors.backgroundModifierHover
                        : context.colors.controlButtonHoverBg)
                  : Colors.transparent,
              borderRadius: context.layout.radiusLg,
            ),
            child: Icon(
              icon,
              size: _kIconSize,
              color: hovered
                  ? context.colors.textPrimary
                  : context.colors.textSecondary,
            ),
          );
        },
      ),
    );
  }
}
