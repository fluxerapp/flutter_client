import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/poll_colors.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/fade_swap.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/separator_dot.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/vote_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/votes_button.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart'
    show isMobileLayout;
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class PollCardFooter extends StatelessWidget {
  const PollCardFooter({
    required this.totalVotes,
    required this.status,
    required this.canVote,
    required this.hasVoted,
    required this.viewingResults,
    required this.canPreviewResults,
    required this.compact,
    required this.onToggleResults,
    required this.onRemoveVote,
    this.onShowVoters,
    this.onVote,
    this.resultsLine,
    super.key,
  });

  static const double _kTouchHeight = 32;

  final int totalVotes;
  final String status;
  final bool canVote;
  final bool hasVoted;
  final bool viewingResults;
  final bool canPreviewResults;
  final bool compact;
  final VoidCallback onToggleResults;
  final VoidCallback onRemoveVote;
  final VoidCallback? onShowVoters;
  final VoidCallback? onVote;
  final Widget? resultsLine;

  @override
  Widget build(BuildContext context) {
    final Widget footer = _buildFooter(context);
    final Widget? line = resultsLine;
    if (line == null) {
      return footer;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: 8,
      children: <Widget>[line, footer],
    );
  }

  Widget _buildFooter(BuildContext context) {
    final PollColors colors = PollColors.of(context);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final TextStyle style = context.textStyles.bodySmall.copyWith(
      color: colors.meta,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.5,
    );
    final Widget meta = Wrap(
      spacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: <Widget>[
        PollVotesButton(
          label: l10n.pollVoteCount(totalVotes),
          style: style,
          hoverColor: context.colors.textPrimary,
          touchHeight: _kTouchHeight,
          onTap: onShowVoters,
        ),
        PollSeparatorDot(color: colors.meta),
        Text(status, style: style),
      ],
    );
    if (!canVote) {
      return meta;
    }
    final bool stretch = compact && isMobileLayout(context);
    Widget sized(Widget action) =>
        stretch ? Expanded(child: action) : Flexible(child: action);
    final Widget actions = PollFadeSwap(
      fill: compact,
      child: Row(
        key: ValueKey<(bool, bool)>((hasVoted, viewingResults)),
        mainAxisSize: compact ? MainAxisSize.max : MainAxisSize.min,
        spacing: 8,
        children: <Widget>[
          if (hasVoted)
            sized(
              FluxerButton.secondary(
                label: l10n.pollRemoveVote,
                size: FluxerButtonSize.small,
                fitContent: !stretch,
                onPressed: onRemoveVote,
              ),
            )
          else ...<Widget>[
            if (canPreviewResults)
              sized(
                FluxerButton.secondary(
                  label: viewingResults
                      ? l10n.pollGoBack
                      : l10n.pollShowResults,
                  size: FluxerButtonSize.small,
                  fitContent: !stretch,
                  onPressed: onToggleResults,
                ),
              ),
            if (!viewingResults) sized(PollVoteButton(onPressed: onVote)),
          ],
        ],
      ),
    );
    if (compact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: <Widget>[
          actions,
          Align(alignment: AlignmentDirectional.centerStart, child: meta),
        ],
      );
    }
    return Row(
      spacing: 12,
      children: <Widget>[
        Expanded(child: meta),
        actions,
      ],
    );
  }
}
