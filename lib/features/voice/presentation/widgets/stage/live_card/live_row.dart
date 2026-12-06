import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageLiveRow extends StatelessWidget {
  const VoiceStageLiveRow({
    required this.live,
    required this.hidden,
    required this.status,
    required this.topic,
    required this.onDismiss,
    this.onTopicTap,
    super.key,
  });

  final bool live;
  final bool hidden;
  final String status;
  final String topic;
  final VoidCallback onDismiss;
  final VoidCallback? onTopicTap;

  static const double _kHeight = 20;
  static const double _kDotSlot = 20;
  static const double _kDotSize = 8;
  static const double _kTopicSize = 16;
  static const double _kDismissSize = 24;
  static const double _kDismissIconSize = 16;
  static const double _kDismissOverhang = 4;
  static const double _kLiveDarken = 0.72;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool light = Theme.of(context).brightness == Brightness.light;
    final Color dot = !live || hidden
        ? context.colors.textTertiary
        : light
        ? fluxerCssColorMix(
            context.colors.statusOnline,
            const Color(0xFF000000),
            _kLiveDarken,
          )
        : context.colors.statusOnline;
    final bool noTopic = topic.isEmpty;
    final Widget topicText = Text(
      noTopic ? l10n.stageLiveCardNoTopic : topic,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: context.textStyles.bodyMedium.copyWith(
        color: noTopic
            ? context.colors.textSecondary
            : context.colors.textPrimary,
        fontSize: _kTopicSize,
        fontWeight: FontWeight.w700,
        height: _kHeight / _kTopicSize,
      ),
    );
    final VoidCallback? onTopicTap = this.onTopicTap;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: _kHeight),
      child: Row(
        spacing: context.layout.s1_5,
        children: <Widget>[
          Semantics(
            liveRegion: true,
            label: status,
            child: SizedBox.square(
              dimension: _kDotSlot,
              child: Center(
                child: Container(
                  width: _kDotSize,
                  height: _kDotSize,
                  decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
                ),
              ),
            ),
          ),
          Expanded(
            child: onTopicTap == null
                ? topicText
                : FluxerTappable(
                    onTap: onTopicTap,
                    semanticLabel: topic,
                    excludeChildSemantics: true,
                    focusRingRadius: context.layout.radiusSm,
                    builder: (BuildContext context, Set<WidgetState> _) =>
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          widthFactor: 1,
                          child: topicText,
                        ),
                  ),
          ),
          SizedBox(
            width: _kDismissSize - _kDismissOverhang,
            height: _kHeight,
            child: OverflowBox(
              alignment: AlignmentDirectional.centerStart,
              maxWidth: _kDismissSize,
              maxHeight: _kDismissSize,
              child: Visibility.maintain(
                visible: !hidden,
                child: FluxerTooltip(
                  message: l10n.stageLiveCardDismiss,
                  excludeFromSemantics: true,
                  child: FluxerTappable(
                    enabled: !hidden,
                    onTap: hidden ? null : onDismiss,
                    semanticLabel: l10n.stageLiveCardDismiss,
                    excludeChildSemantics: true,
                    focusRingRadius: context.layout.radiusMd,
                    builder: (BuildContext context, Set<WidgetState> states) {
                      final bool hovered = states.contains(WidgetState.hovered);
                      return Container(
                        width: _kDismissSize,
                        height: _kDismissSize,
                        decoration: BoxDecoration(
                          color: hovered
                              ? context.colors.backgroundModifierHover
                              : null,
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
            ),
          ),
        ],
      ),
    );
  }
}
