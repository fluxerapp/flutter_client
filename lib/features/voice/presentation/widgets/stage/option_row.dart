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
    this.waiting = false,
    this.height = _kHeight,
    super.key,
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback? onPressed;
  final bool primary;
  final bool waiting;
  final double height;

  static const double _kHeight = 72;
  static const double _kWaitingHeight = 64;
  static const double _kWaitingTitleSize = 15;
  static const double _kWaitingDescriptionSize = 13;
  static const double _kWaitingSurfaceAlpha = 0.88;
  static const double _kPrimaryMix = 0.76;
  static const double _kDiscSize = 40;
  static const double _kIconSize = 20;
  static const double _kDisabledOpacity = 0.6;
  static const double _kTitleSize = 16;
  static const double _kDescriptionSize = 14;

  @override
  Widget build(BuildContext context) {
    final bool light = Theme.of(context).brightness == Brightness.light;
    final Color base = light
        ? context.colors.backgroundSecondary
        : context.colors.backgroundTertiary;
    final Color surface = waiting
        ? base.withValues(alpha: base.a * _kWaitingSurfaceAlpha)
        : base;
    final double titleSize = waiting ? _kWaitingTitleSize : _kTitleSize;
    final double descriptionSize = waiting
        ? _kWaitingDescriptionSize
        : _kDescriptionSize;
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
              constraints: BoxConstraints(
                minHeight: waiting ? _kWaitingHeight : height,
              ),
              padding: EdgeInsets.symmetric(
                horizontal: context.layout.s4,
                vertical: waiting ? context.layout.s3 : context.layout.s2,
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
                          ? fluxerCssColorMix(
                              context.colors.statusOnline,
                              const Color(0xFF000000),
                              _kPrimaryMix,
                            )
                          : context.colors.backgroundModifierAccent,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon,
                      size: _kIconSize,
                      color: primary
                          ? Colors.white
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
                            fontSize: titleSize,
                            fontWeight: FontWeight.w600,
                            height: 20 / titleSize,
                          ),
                        ),
                        Text(
                          description,
                          maxLines: waiting ? 2 : 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyles.bodyMedium.copyWith(
                            color: waiting
                                ? context.colors.textSecondary
                                : context.colors.textTertiary,
                            fontSize: descriptionSize,
                            height: 18 / descriptionSize,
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
