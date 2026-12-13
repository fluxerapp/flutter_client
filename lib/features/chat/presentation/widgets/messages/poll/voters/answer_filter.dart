import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/reaction_chip_colors.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/answer_emoji.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:intl/intl.dart';

class PollAnswerFilter extends StatelessWidget {
  const PollAnswerFilter({
    required this.label,
    required this.answer,
    required this.count,
    required this.selected,
    required this.onTap,
    this.chip = false,
    super.key,
  });

  static const double _kChipMaxWidth = 192;

  final String label;
  final PollAnswer answer;
  final int count;
  final bool selected;
  final bool chip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final BorderRadius radius = chip
        ? context.layout.radiusLg
        : context.layout.radiusMd;
    return FluxerTappable(
      onTap: onTap,
      selected: selected,
      semanticLabel: l10n.pollAnswerVotes(label, l10n.pollVoteCount(count)),
      excludeChildSemantics: true,
      focusRingRadius: radius,
      builder: (BuildContext context, Set<WidgetState> states) {
        final colors = context.colors;
        final bool hovered = states.contains(WidgetState.hovered);
        final Color card = FluxerBottomSheet.cardColorOf(context);
        final SelectedReactionChipColors chipColors =
            selectedReactionChipColors(context, surface: card);
        final Color background = chip
            ? (selected ? chipColors.background : card)
            : selected
            ? colors.backgroundModifierSelected
            : hovered
            ? colors.backgroundModifierHover
            : Colors.transparent;
        final Color foreground = chip && selected
            ? chipColors.foreground
            : selected || hovered
            ? colors.textPrimary
            : colors.textSecondary;
        final Widget text = Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textStyles.bodySmall.copyWith(
            color: foreground,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            height: 1.5,
          ),
        );
        return AnimatedContainer(
          duration: context.motion.fast,
          curve: Curves.ease,
          constraints: BoxConstraints(
            minHeight: chip ? 40 : 36,
            maxWidth: chip ? _kChipMaxWidth : double.infinity,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: background,
            borderRadius: radius,
            border: chip
                ? Border.all(
                    color: selected
                        ? chipColors.border
                        : colors.backgroundModifierAccent,
                  )
                : null,
          ),
          child: Row(
            mainAxisSize: chip ? MainAxisSize.min : MainAxisSize.max,
            spacing: 8,
            children: <Widget>[
              if (answer.emoji case final PollEmoji emoji)
                PollAnswerEmoji(emoji: emoji),
              if (chip) Flexible(child: text) else Expanded(child: text),
              Text(
                NumberFormat.decimalPattern(l10n.localeName).format(count),
                style: context.textStyles.bodySmall.copyWith(
                  color: chip && selected
                      ? chipColors.foreground
                      : colors.textTertiary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  height: 1.5,
                  fontFeatures: const <FontFeature>[
                    FontFeature.tabularFigures(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
