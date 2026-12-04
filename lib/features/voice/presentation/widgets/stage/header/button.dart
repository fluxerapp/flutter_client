import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageHeaderButton extends StatelessWidget {
  const VoiceStageHeaderButton({
    required this.icon,
    required this.label,
    required this.mobile,
    required this.onPressed,
    this.selected = false,
    this.expanded,
    this.semanticLabel,
    this.onPressedAt,
    super.key,
  });

  final IconData icon;
  final String label;
  final bool mobile;
  final VoidCallback? onPressed;
  final ValueChanged<Offset>? onPressedAt;
  final bool selected;
  final bool? expanded;
  final String? semanticLabel;

  static const double _kSize = 32;
  static const double _kMobileSize = 40;
  static const double _kIconSize = 24;
  static const double _kMobileIconSize = 20;

  static double sizeFor({required bool mobile}) =>
      mobile ? _kMobileSize : _kSize;

  @override
  Widget build(BuildContext context) {
    final double size = sizeFor(mobile: mobile);
    return FluxerTooltip(
      message: label,
      excludeFromSemantics: true,
      position: FluxerTooltipPosition.below,
      child: Builder(
        builder: (BuildContext anchorContext) => FluxerTappable(
          onTap: () {
            final ValueChanged<Offset>? at = onPressedAt;
            if (at != null) {
              final RenderBox? box =
                  anchorContext.findRenderObject() as RenderBox?;
              at(
                box == null
                    ? Offset.zero
                    : box.localToGlobal(box.size.bottomRight(Offset.zero)),
              );
              return;
            }
            onPressed?.call();
          },
          expanded: expanded,
          semanticLabel: semanticLabel ?? label,
          excludeChildSemantics: true,
          focusRingRadius: BorderRadius.circular(size / 2),
          builder: (BuildContext context, Set<WidgetState> states) {
            final bool hovered =
                states.contains(WidgetState.hovered) ||
                states.contains(WidgetState.pressed);
            final Color background = mobile
                ? (hovered
                      ? fluxerCssColorMix(
                          context.colors.backgroundTertiary,
                          context.colors.textPrimary,
                          0.9,
                        )
                      : context.colors.backgroundTertiary)
                : Colors.transparent;
            final Color foreground = mobile || hovered || selected
                ? context.colors.textPrimary
                : context.colors.textPrimaryMuted;
            return AnimatedContainer(
              duration: context.motion.fast,
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: background,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: mobile ? _kMobileIconSize : _kIconSize,
                color: foreground,
              ),
            );
          },
        ),
      ),
    );
  }
}
