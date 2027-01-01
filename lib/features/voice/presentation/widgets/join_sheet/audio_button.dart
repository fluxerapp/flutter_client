import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceJoinSheetAudioButton extends StatelessWidget {
  const VoiceJoinSheetAudioButton({
    required this.icon,
    required this.label,
    required this.off,
    required this.onPressed,
    super.key,
  });

  final PhosphorIconData icon;
  final String label;
  final bool off;
  final VoidCallback onPressed;

  static const double kSize = 52;
  static const double _kIconSize = 24;

  @override
  Widget build(BuildContext context) {
    return FluxerTooltip(
      message: label,
      excludeFromSemantics: true,
      child: FluxerTappable(
        onTap: onPressed,
        semanticLabel: label,
        excludeChildSemantics: true,
        focusRingRadius: context.layout.radiusXxl,
        builder: (BuildContext context, Set<WidgetState> states) =>
            AnimatedContainer(
              duration: context.motion.fast,
              curve: context.motion.curve,
              width: kSize,
              height: kSize,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: off
                    ? context.colors.dangerTintFill
                    : context.colors.buttonSecondaryFill,
                borderRadius: context.layout.radiusXxl,
              ),
              child: PhosphorIcon(
                icon,
                size: _kIconSize,
                color: off
                    ? context.colors.dangerTintForeground
                    : context.colors.buttonSecondaryText,
              ),
            ),
      ),
    );
  }
}
