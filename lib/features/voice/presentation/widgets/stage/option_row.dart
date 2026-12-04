import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageOptionRow extends StatelessWidget {
  const VoiceStageOptionRow({
    required this.icon,
    required this.title,
    required this.description,
    required this.onPressed,
    this.primary = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback? onPressed;
  final bool primary;

  static const double _kHeight = 72;
  static const double _kDiscSize = 40;
  static const double _kIconSize = 20;
  static const double _kDisabledOpacity = 0.6;
  static const double _kTitleSize = 16;
  static const double _kDescriptionSize = 14;

  @override
  Widget build(BuildContext context) {
    final bool light = Theme.of(context).brightness == Brightness.light;
    final Color surface = light
        ? context.colors.backgroundSecondary
        : context.colors.backgroundTertiary;
    return Opacity(
      opacity: onPressed == null ? _kDisabledOpacity : 1,
      child: FluxerTappable(
        enabled: onPressed != null,
        onTap: onPressed,
        semanticLabel: title,
        semanticHint: description,
        excludeChildSemantics: true,
        focusRingRadius: context.layout.radiusXl,
        builder: (BuildContext context, Set<WidgetState> states) =>
            AnimatedContainer(
              duration: context.motion.fast,
              constraints: const BoxConstraints(minHeight: _kHeight),
              padding: EdgeInsets.symmetric(
                horizontal: context.layout.s4,
                vertical: context.layout.s2,
              ),
              decoration: BoxDecoration(
                color: states.contains(WidgetState.hovered)
                    ? context.colors.controlButtonHoverBg
                    : surface,
                borderRadius: context.layout.radiusXl,
              ),
              child: Row(
                spacing: context.layout.s3,
                children: <Widget>[
                  Container(
                    width: _kDiscSize,
                    height: _kDiscSize,
                    decoration: BoxDecoration(
                      color: primary
                          ? context.colors.brandPrimary
                          : context.colors.backgroundModifierAccent,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon,
                      size: _kIconSize,
                      color: primary
                          ? context.colors.textOnBrandPrimary
                          : context.colors.textSecondary,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 2,
                      children: <Widget>[
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyles.bodyMedium.copyWith(
                            color: context.colors.textPrimary,
                            fontSize: _kTitleSize,
                            fontWeight: FontWeight.w600,
                            height: 20 / _kTitleSize,
                          ),
                        ),
                        Text(
                          description,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyles.bodyMedium.copyWith(
                            color: context.colors.textTertiary,
                            fontSize: _kDescriptionSize,
                            height: 18 / _kDescriptionSize,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    PhosphorIconsBold.caretRight,
                    size: _kIconSize,
                    color: context.colors.textTertiary,
                  ),
                ],
              ),
            ),
      ),
    );
  }
}
