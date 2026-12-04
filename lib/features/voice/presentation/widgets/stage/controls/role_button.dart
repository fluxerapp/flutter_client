import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageRoleButton extends StatelessWidget {
  const VoiceStageRoleButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.showLabel = false,
    this.active = false,
    this.pending = false,
    super.key,
  });

  final Widget icon;
  final String label;
  final VoidCallback? onPressed;
  final bool showLabel;
  final bool active;
  final bool pending;

  static const double _kSize = 48;
  static const double _kDisabledOpacity = 0.6;
  static const double _kLabelSize = 14;
  static const double _kIconSize = 20;

  @override
  Widget build(BuildContext context) {
    final bool disabled = onPressed == null;
    final Widget button = Opacity(
      opacity: disabled ? _kDisabledOpacity : 1,
      child: FluxerTappable(
        enabled: !pending,
        onTap: onPressed,
        semanticLabel: label,
        excludeChildSemantics: true,
        focusRingRadius: BorderRadius.circular(_kSize / 2),
        builder: (BuildContext context, Set<WidgetState> states) {
          final bool hovered =
              !disabled && !active && states.contains(WidgetState.hovered);
          final Color background = active
              ? context.colors.statusOnline
              : hovered
              ? fluxerCssColorMix(
                  context.colors.backgroundTertiary,
                  context.colors.textPrimary,
                  0.92,
                )
              : context.colors.backgroundTertiary;
          final Color foreground = disabled
              ? context.colors.textTertiary
              : active
              ? context.colors.textOnBrandPrimary
              : context.colors.textPrimary;
          return AnimatedContainer(
            duration: context.motion.fast,
            constraints: const BoxConstraints(
              minWidth: _kSize,
              minHeight: _kSize,
            ),
            padding: showLabel
                ? EdgeInsetsDirectional.only(
                    start: context.layout.s4,
                    end: context.layout.s5,
                  )
                : EdgeInsets.zero,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(_kSize / 2),
            ),
            child: IconTheme(
              data: IconThemeData(color: foreground, size: _kIconSize),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: context.layout.s2,
                children: <Widget>[
                  icon,
                  if (showLabel)
                    Text(
                      label,
                      style: context.textStyles.bodyMedium.copyWith(
                        color: foreground,
                        fontSize: _kLabelSize,
                        fontWeight: FontWeight.w600,
                        height: 20 / _kLabelSize,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
    if (showLabel) {
      return button;
    }
    return FluxerTooltip(
      message: label,
      excludeFromSemantics: true,
      child: button,
    );
  }
}
