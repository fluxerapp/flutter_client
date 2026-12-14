import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/poll_colors.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/domain/poll_result.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/answer_emoji.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/card.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/plain_text.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/separator_dot.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/text.dart';
import 'package:fluxer_app/features/chat/providers/messages/spoiler_reveal_provider.dart';
import 'package:fluxer_app/features/chat/utils/messages/poll_format.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class PollResultCard extends ConsumerWidget {
  const PollResultCard({
    required this.result,
    this.channelId,
    this.onViewPoll,
    super.key,
  });

  static const double _kTrophySize = 20;
  static const double _kStackedMaxWidth = 284;

  final PollResult result;
  final String? channelId;
  final VoidCallback? onViewPoll;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final PollColors colors = PollColors.of(context);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final PollAnswer? winner = result.winner;
    final bool hasVotes = result.totalVotes > 0;
    final TextStyle titleStyle = context.textStyles.bodySmall.copyWith(
      color: context.colors.textPrimary,
      fontSize: 15,
      fontWeight: FontWeight.w600,
      height: 1.25,
    );
    final String percent = formatPollPercent(
      l10n.localeName,
      result.winnerPercent,
    );
    final TextStyle subtitleStyle = context.textStyles.bodySmall.copyWith(
      color: colors.meta,
      fontSize: 13,
      fontWeight: FontWeight.w400,
      height: 1.5,
    );
    final Widget summary = Row(
      spacing: 10,
      children: <Widget>[
        if (winner?.emoji case final PollEmoji emoji)
          PollAnswerEmoji(emoji: emoji)
        else if (hasVotes)
          ExcludeSemantics(
            child: PhosphorIcon(
              PhosphorIconsFill.trophy,
              size: _kTrophySize,
              color: colors.trophy,
            ),
          ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            spacing: 2,
            children: <Widget>[
              if (winner != null)
                Semantics(
                  label: watchPollPlainText(
                    ref,
                    l10n,
                    winner.text,
                    channelId: channelId,
                    readSpoilers: watchRevealSpoilers(ref, channelId ?? ''),
                  ),
                  excludeSemantics: true,
                  child: PollText(
                    text: winner.text,
                    channelId: channelId,
                    style: titleStyle,
                  ),
                )
              else
                Text(
                  hasVotes ? l10n.pollResultTied : l10n.pollResultNoVotes,
                  style: titleStyle,
                ),
              if (hasVotes)
                Wrap(
                  spacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      winner == null
                          ? l10n.pollResultTiedAnswers
                          : l10n.pollWinningAnswer,
                      style: subtitleStyle,
                    ),
                    PollSeparatorDot(color: colors.meta),
                    Text(
                      winner == null
                          ? l10n.pollResultTiedPercent(percent)
                          : percent,
                      style: subtitleStyle,
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
    final VoidCallback? onViewPoll = this.onViewPoll;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: PollCard.kMaxWidth),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: context.layout.radiusXl,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: DefaultTextStyle.merge(
            style: const TextStyle(letterSpacing: 0),
            child: onViewPoll == null
                ? summary
                : LayoutBuilder(
                    builder:
                        (BuildContext context, BoxConstraints constraints) {
                          final Widget button = FluxerButton.secondary(
                            label: l10n.pollResultViewPoll,
                            size: FluxerButtonSize.small,
                            fitContent: true,
                            onPressed: onViewPoll,
                          );
                          if (constraints.maxWidth < _kStackedMaxWidth) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              spacing: 12,
                              children: <Widget>[summary, button],
                            );
                          }
                          return Row(
                            spacing: 12,
                            children: <Widget>[
                              Expanded(child: summary),
                              button,
                            ],
                          );
                        },
                  ),
          ),
        ),
      ),
    );
  }
}
