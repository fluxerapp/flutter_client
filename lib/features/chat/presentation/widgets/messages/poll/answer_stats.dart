import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/poll_colors.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/votes_button.dart';
import 'package:fluxer_app/features/chat/utils/messages/poll_format.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class PollAnswerStats extends StatelessWidget {
  const PollAnswerStats({
    required this.answerText,
    required this.count,
    required this.totalVotes,
    required this.winner,
    required this.quiet,
    required this.compact,
    this.onShowVoters,
    super.key,
  });

  static const double _kTrophySize = 14;
  static const double _kPercentMinWidth = 44;

  final String answerText;
  final int count;
  final int totalVotes;
  final bool winner;
  final bool quiet;
  final bool compact;
  final VoidCallback? onShowVoters;

  @override
  Widget build(BuildContext context) {
    final PollColors colors = PollColors.of(context);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String votesLabel = l10n.pollVoteCount(count);
    final Widget votes = PollVotesButton(
      label: votesLabel,
      semanticLabel: '${l10n.pollShowVoters(answerText)}, $votesLabel',
      style: context.textStyles.bodySmall.copyWith(
        color: colors.count,
        fontSize: 13,
        fontWeight: FontWeight.w500,
        height: 1.25,
        fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
      ),
      onTap: onShowVoters,
    );
    final Widget percent = Text(
      formatPollPercent(l10n.localeName, pollPercent(count, totalVotes)),
      textAlign: compact ? TextAlign.start : TextAlign.end,
      style: context.textStyles.bodySmall.copyWith(
        color: quiet ? colors.quietPercent : context.colors.textPrimary,
        fontSize: compact ? 14 : 15,
        fontWeight: quiet ? FontWeight.w600 : FontWeight.w700,
        height: 1.25,
        fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
      ),
    );
    final Widget numbers = Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      spacing: compact ? 6 : 8,
      children: compact
          ? <Widget>[percent, votes]
          : <Widget>[
              votes,
              ConstrainedBox(
                constraints: const BoxConstraints(minWidth: _kPercentMinWidth),
                child: percent,
              ),
            ],
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: compact ? 6 : 4,
      children: <Widget>[
        if (winner)
          ExcludeSemantics(
            child: PhosphorIcon(
              PhosphorIconsFill.trophy,
              size: _kTrophySize,
              color: colors.trophy,
            ),
          ),
        if (compact) Flexible(child: numbers) else numbers,
      ],
    );
  }
}
