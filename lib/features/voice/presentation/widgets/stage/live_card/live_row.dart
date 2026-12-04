import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageLiveRow extends StatelessWidget {
  const VoiceStageLiveRow({required this.onDismiss, super.key});

  final VoidCallback onDismiss;

  static const double _kHeight = 20;
  static const double _kDotSize = 8;
  static const double _kFontSize = 13;
  static const double _kDismissSize = 24;
  static const double _kDismissIconSize = 16;
  static const double _kDismissNudge = 4;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool light = Theme.of(context).brightness == Brightness.light;
    final Color live = light
        ? fluxerCssColorMix(
            context.colors.statusOnline,
            const Color(0xFF000000),
            0.72,
          )
        : context.colors.statusOnline;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: _kHeight),
      child: Row(
        children: <Widget>[
          Container(
            width: _kDotSize,
            height: _kDotSize,
            decoration: BoxDecoration(color: live, shape: BoxShape.circle),
          ),
          SizedBox(width: context.layout.s1_5),
          Expanded(
            child: Text(
              l10n.stageLiveNow,
              style: context.textStyles.bodyMedium.copyWith(
                color: live,
                fontSize: _kFontSize,
                fontWeight: FontWeight.w600,
                height: _kHeight / _kFontSize,
              ),
            ),
          ),
          Transform.translate(
            offset: Offset(
              Directionality.of(context) == TextDirection.rtl
                  ? -_kDismissNudge
                  : _kDismissNudge,
              0,
            ),
            child: FluxerTooltip(
              message: l10n.stageLiveCardDismiss,
              excludeFromSemantics: true,
              child: FluxerTappable(
                onTap: onDismiss,
                semanticLabel: l10n.stageLiveCardDismiss,
                excludeChildSemantics: true,
                focusRingRadius: context.layout.radiusMd,
                builder: (BuildContext context, Set<WidgetState> states) {
                  final bool hovered = states.contains(WidgetState.hovered);
                  return AnimatedContainer(
                    duration: context.motion.fast,
                    width: _kDismissSize,
                    height: _kDismissSize,
                    decoration: BoxDecoration(
                      color: hovered
                          ? context.colors.backgroundModifierHover
                          : Colors.transparent,
                      borderRadius: context.layout.radiusMd,
                    ),
                    child: Icon(
                      PhosphorIconsBold.x,
                      size: _kDismissIconSize,
                      color: hovered
                          ? context.colors.textPrimary
                          : context.colors.textTertiary,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
