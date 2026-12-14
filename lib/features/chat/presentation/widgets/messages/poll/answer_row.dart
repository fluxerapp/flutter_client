import 'package:flutter/semantics.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/poll_colors.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/answer_emoji.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/answer_stats.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/fade_swap.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/text.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/vote_mark.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class PollAnswerRow extends StatefulWidget {
  const PollAnswerRow({
    required this.channelId,
    required this.messageId,
    required this.label,
    required this.answer,
    required this.count,
    required this.totalVotes,
    required this.showResult,
    required this.selected,
    required this.multiselect,
    required this.closed,
    required this.winner,
    required this.tied,
    required this.reserveMark,
    required this.compact,
    required this.focusNode,
    this.spoilerLabel,
    this.onChoose,
    this.onShowVoters,
    super.key,
  });

  final String channelId;
  final String messageId;
  final String label;
  final PollAnswer answer;
  final PollAnswerCount count;
  final int totalVotes;
  final bool showResult;
  final bool selected;
  final bool multiselect;
  final bool closed;
  final bool winner;
  final bool tied;
  final bool reserveMark;
  final bool compact;
  final FocusNode focusNode;
  final String? spoilerLabel;
  final VoidCallback? onChoose;
  final VoidCallback? onShowVoters;

  @override
  State<PollAnswerRow> createState() => _PollAnswerRowState();
}

class _PollAnswerRowState extends State<PollAnswerRow> {
  static const double _kGap = 12;
  static const Duration _kColorDuration = Duration(milliseconds: 120);
  static const Duration _kFillDuration = Duration(milliseconds: 300);
  static const Curve _kFillCurve = Cubic(0.2, 0, 0, 1);

  final GlobalKey _surfaceKey = GlobalKey();

  bool _spoilersRevealed = false;

  bool get _mine => widget.showResult && widget.count.hasVoted;

  String get _label =>
      _spoilersRevealed ? widget.spoilerLabel ?? widget.label : widget.label;

  Map<CustomSemanticsAction, VoidCallback>? _semanticActions(
    BuildContext context,
  ) => widget.spoilerLabel == null || _spoilersRevealed
      ? null
      : <CustomSemanticsAction, VoidCallback>{
          CustomSemanticsAction(
            label: FluxerLocalizations.of(context).messageA11yReadSpoilers,
          ): () =>
              setState(() => _spoilersRevealed = true),
        };

  @override
  void didUpdateWidget(covariant PollAnswerRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.answer.text != widget.answer.text) {
      _spoilersRevealed = false;
    }
  }

  @override
  Widget build(BuildContext context) =>
      widget.showResult ? _buildResult(context) : _buildChoice(context);

  Widget _buildChoice(BuildContext context) {
    final VoidCallback? onChoose = widget.onChoose;
    return SelectionContainer.disabled(
      child: onChoose == null
          ? Semantics(
              container: true,
              enabled: false,
              checked: widget.selected,
              inMutuallyExclusiveGroup: !widget.multiselect,
              label: _label,
              customSemanticsActions: _semanticActions(context),
              excludeSemantics: true,
              child: _buildSurface(context, const <WidgetState>{}),
            )
          : FluxerTappable(
              onTap: onChoose,
              button: false,
              container: true,
              checked: widget.selected,
              inMutuallyExclusiveGroup: !widget.multiselect,
              semanticLabel: _label,
              customSemanticsActions: _semanticActions(context),
              excludeChildSemantics: true,
              focusNode: widget.focusNode,
              focusRingRadius: context.layout.radiusLg,
              builder: _buildSurface,
            ),
    );
  }

  Widget _buildResult(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoidCallback? onShowVoters = widget.onShowVoters;
    final Widget surface = _buildSurface(context, const <WidgetState>{});
    final List<String> standing = <String>[
      if (_mine) l10n.pollYourVote,
      if (widget.winner && widget.tied)
        l10n.pollTiedForMostVotes
      else if (widget.winner)
        l10n.pollWinningAnswer,
    ];
    return Semantics(
      container: true,
      value: standing.isEmpty ? null : standing.join(', '),
      customSemanticsActions: _semanticActions(context),
      child: onShowVoters == null || usesDesktopPointerUi(context)
          ? surface
          : FluxerGestureDetector(
              behavior: HitTestBehavior.opaque,
              excludeFromSemantics: true,
              onTap: onShowVoters,
              child: surface,
            ),
    );
  }

  Color _background(PollColors colors, Set<WidgetState> states) {
    if (widget.showResult) {
      return _mine ? colors.mine : colors.row;
    }
    final bool hovered = states.contains(WidgetState.hovered);
    final bool pressed = states.contains(WidgetState.pressed);
    if (widget.selected) {
      return hovered || pressed ? colors.selectedHover : colors.selected;
    }
    return pressed
        ? colors.rowPressed
        : hovered
        ? colors.rowHover
        : colors.row;
  }

  Widget _buildSurface(BuildContext context, Set<WidgetState> states) {
    final PollColors colors = PollColors.of(context);
    final bool still = MediaQuery.disableAnimationsOf(context);
    final Duration colorDuration = still ? Duration.zero : _kColorDuration;
    final Duration fillDuration = still ? Duration.zero : _kFillDuration;
    final BorderRadius radius = context.layout.radiusLg;
    final bool outlined = widget.showResult ? _mine : widget.selected;
    final double fraction = widget.showResult && widget.totalVotes > 0
        ? (widget.count.count / widget.totalVotes).clamp(0.0, 1.0)
        : 0;
    final Widget content = ConstrainedBox(
      constraints: BoxConstraints(minHeight: widget.compact ? 44 : 48),
      child: Padding(
        padding: widget.compact
            ? const EdgeInsets.symmetric(horizontal: 13, vertical: 9)
            : const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
        child: _buildContent(context),
      ),
    );
    return AnimatedContainer(
      key: _surfaceKey,
      duration: colorDuration,
      curve: Curves.ease,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: _background(colors, states),
        borderRadius: radius,
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(
          color: outlined
              ? colors.selectedBorder
              : colors.selectedBorder.withValues(alpha: 0),
        ),
      ),
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: ExcludeSemantics(
              child: AnimatedFractionallySizedBox(
                duration: fillDuration,
                curve: _kFillCurve,
                alignment: AlignmentDirectional.centerStart,
                widthFactor: fraction,
                heightFactor: 1,
                child: AnimatedContainer(
                  duration: colorDuration,
                  curve: Curves.ease,
                  color: widget.count.hasVoted
                      ? colors.mineBar
                      : widget.winner
                      ? colors.winnerBar
                      : colors.bar,
                ),
              ),
            ),
          ),
          if (widget.compact || still)
            content
          else
            AnimatedSize(
              duration: fillDuration,
              curve: _kFillCurve,
              alignment: AlignmentDirectional.topStart,
              child: content,
            ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final bool enabled = widget.showResult || widget.onChoose != null;
    final Widget text = Semantics(
      label: _label,
      excludeSemantics: true,
      child: PollText(
        text: widget.answer.text,
        channelId: widget.channelId,
        messageId: widget.messageId,
        revealSpoilers: _spoilersRevealed,
        style: context.textStyles.bodySmall.copyWith(
          color: enabled
              ? context.colors.textPrimary
              : context.colors.textSecondary,
          fontSize: 15,
          fontWeight: widget.showResult && widget.winner
              ? FontWeight.w600
              : FontWeight.w500,
          height: 1.25,
        ),
      ),
    );
    return Row(
      children: <Widget>[
        if (widget.answer.emoji case final PollEmoji emoji) ...<Widget>[
          PollAnswerEmoji(emoji: emoji),
          const SizedBox(width: _kGap),
        ],
        Expanded(
          child: widget.compact
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[text, _buildStats()],
                )
              : text,
        ),
        if (!widget.compact) _buildStats(),
        _buildMark(enabled: enabled),
      ],
    );
  }

  Widget _buildStats() => PollFadeSwap(
    collapse: widget.compact,
    child: widget.showResult
        ? Padding(
            key: const ValueKey<String>('stats'),
            padding: widget.compact
                ? const EdgeInsetsDirectional.only(top: 2)
                : const EdgeInsetsDirectional.only(start: _kGap),
            child: PollAnswerStats(
              answerText: _label,
              count: widget.count.count,
              totalVotes: widget.totalVotes,
              winner: widget.winner,
              quiet: widget.closed && !widget.winner,
              compact: widget.compact,
              onShowVoters: widget.onShowVoters,
            ),
          )
        : const SizedBox.shrink(key: ValueKey<String>('no-stats')),
  );

  Widget _buildMark({required bool enabled}) => PollFadeSwap(
    child: !widget.showResult || _mine
        ? Padding(
            key: const ValueKey<String>('mark'),
            padding: const EdgeInsetsDirectional.only(start: _kGap),
            child: PollVoteMark(
              checked: _mine || widget.selected,
              square: !widget.showResult && widget.multiselect,
              enabled: enabled,
            ),
          )
        : SizedBox(
            key: const ValueKey<String>('no-mark'),
            width: widget.reserveMark && !widget.compact
                ? _kGap + PollVoteMark.kSize
                : 0,
          ),
  );
}
