import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/reply_mention_lock.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_bar/mention_icon.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_bar/mention_tooltip.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';

class ReplyMentionPill extends StatelessWidget {
  const ReplyMentionPill({
    required this.mentioning,
    required this.label,
    required this.tooltipLines,
    required this.semanticLabel,
    required this.onPressed,
    required this.lockBackground,
    this.lock = ReplyMentionLock.none,
    this.semanticHint,
    super.key,
  });

  static const double _kWidth = 56;
  static const double _kHeight = 28;
  static const double _kIconSize = 16;
  static const double _kIconGap = 3;
  static const double _kFontSize = 12;
  static const Color _kOnColor = Color(0xFF60A5FA);

  final bool mentioning;
  final String label;
  final List<String> tooltipLines;
  final String semanticLabel;
  final String? semanticHint;
  final VoidCallback onPressed;
  final ReplyMentionLock lock;
  final Color lockBackground;

  @override
  Widget build(BuildContext context) {
    return FluxerTooltip(
      richMessage: ReplyMentionTooltipContent(lines: tooltipLines),
      child: FluxerTappable(
        onTap: onPressed,
        toggled: mentioning,
        semanticLabel: semanticLabel,
        semanticHint: semanticHint,
        excludeChildSemantics: true,
        focusRingRadius: BorderRadius.circular(_kHeight / 2),
        builder: (BuildContext context, Set<WidgetState> states) {
          final Color color = mentioning
              ? _kOnColor
              : states.contains(WidgetState.hovered)
              ? context.colors.textPrimary
              : context.colors.textPrimaryMuted;
          return AnimatedContainer(
            duration: context.motion.normal,
            width: _kWidth,
            height: _kHeight,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(_kHeight / 2),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                ReplyMentionIcon(
                  size: _kIconSize,
                  color: color,
                  lock: lock,
                  lockBackground: lockBackground,
                ),
                const SizedBox(width: _kIconGap),
                Text(
                  label,
                  maxLines: 1,
                  style: context.textStyles.smallText.copyWith(
                    fontSize: _kFontSize,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
