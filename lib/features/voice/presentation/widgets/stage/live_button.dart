import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageLiveButton extends StatelessWidget {
  const VoiceStageLiveButton({
    required this.label,
    required this.onPressed,
    this.height = 36,
    this.minWidth,
    this.horizontalPadding = 16,
    this.radius = 8,
    this.fontSize = 14,
    this.expand = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final double height;
  final double? minWidth;
  final double horizontalPadding;
  final double radius;
  final double fontSize;
  final bool expand;

  static const double _kDisabledOpacity = 0.5;

  double _mix(Set<WidgetState> states) {
    if (states.contains(WidgetState.pressed)) {
      return 0.60;
    }
    if (states.contains(WidgetState.hovered)) {
      return 0.66;
    }
    return 0.76;
  }

  @override
  Widget build(BuildContext context) {
    final Color online = context.colors.statusOnline;
    return Opacity(
      opacity: onPressed == null ? _kDisabledOpacity : 1,
      child: FluxerTappable(
        enabled: onPressed != null,
        onTap: onPressed,
        semanticLabel: label,
        focusRingRadius: BorderRadius.circular(radius),
        builder: (BuildContext context, Set<WidgetState> states) =>
            AnimatedContainer(
              duration: context.motion.fast,
              curve: Curves.easeOut,
              height: height,
              width: expand ? double.infinity : null,
              constraints: BoxConstraints(minWidth: minWidth ?? 0),
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: fluxerCssColorMix(
                  online,
                  const Color(0xFF000000),
                  _mix(states),
                ),
                borderRadius: BorderRadius.circular(radius),
              ),
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.bodyMedium.copyWith(
                  color: Colors.white,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                  height: 20 / fontSize,
                ),
              ),
            ),
      ),
    );
  }
}
