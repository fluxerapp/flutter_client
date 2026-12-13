import 'dart:async';
import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/poll_colors.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/domain/poll_privacy.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/poll_voters_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/double_tap_exemption.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/answer_row.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/card_footer.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/plain_text.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/privacy_line.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/results_line.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/text.dart';
import 'package:fluxer_app/features/chat/providers/channel/poll_access_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/live_poll_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/poll_votes_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/spoiler_reveal_provider.dart';
import 'package:fluxer_app/features/chat/utils/messages/content_stripper.dart';
import 'package:fluxer_app/features/chat/utils/messages/poll_format.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';
import 'package:fluxer_dart/export.dart' show PollResultsVisibility;

class PollCard extends ConsumerStatefulWidget {
  const PollCard({required this.message, required this.poll, super.key});

  static const double kMaxWidth = 448;

  final Message message;
  final MessagePoll poll;

  @override
  ConsumerState<PollCard> createState() => _PollCardState();
}

class _PollCardState extends ConsumerState<PollCard> {
  static const double _kPadding = 16;
  static const double _kCompactContentWidth = 352;
  static const Duration _kResultsRefreshInterval = Duration(seconds: 10);
  static final Map<LogicalKeyboardKey, int> _kArrowSteps =
      <LogicalKeyboardKey, int>{
        LogicalKeyboardKey.arrowDown: 1,
        LogicalKeyboardKey.arrowRight: 1,
        LogicalKeyboardKey.arrowUp: -1,
        LogicalKeyboardKey.arrowLeft: -1,
      };

  final Map<int, FocusNode> _focusNodes = <int, FocusNode>{};
  late MessagePoll _poll = widget.poll;
  List<int>? _draft;
  bool _viewingResults = false;
  String _questionLabel = '';
  Timer? _clock;
  Timer? _resultsRefresh;

  List<int> get _selection => _draft ?? _poll.votedAnswerIds;

  bool get _canVote =>
      widget.message.deliveryState == MessageDeliveryState.sent &&
      !_poll.isClosedAt(clock.now());

  bool get _canChoose => _canVote && _poll.votedAnswerIds.isEmpty;

  bool get _refreshesResults {
    if (widget.message.deliveryState != MessageDeliveryState.sent) {
      return false;
    }
    final bool closed = _poll.isClosedAt(clock.now());
    return closed
        ? _poll.countsHidden
        : _poll.resultsVisibility == PollResultsVisibility.afterVoting &&
              _poll.votedAnswerIds.isNotEmpty;
  }

  @override
  void initState() {
    super.initState();
    _scheduleClock();
  }

  @override
  void didUpdateWidget(PollCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    final Message message = widget.message;
    final bool sameMessage =
        message.id == oldWidget.message.id ||
        (message.clientNonce != null &&
            message.clientNonce == oldWidget.message.clientNonce);
    if (!sameMessage) {
      _draft = null;
      _viewingResults = false;
    }
    if (!sameMessage || widget.poll != oldWidget.poll) {
      _poll = widget.poll;
      _scheduleClock();
    }
  }

  @override
  void dispose() {
    _clock?.cancel();
    _resultsRefresh?.cancel();
    for (final FocusNode node in _focusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  void _scheduleClock() {
    _clock?.cancel();
    final DateTime now = clock.now();
    if (_poll.isClosedAt(now)) {
      return;
    }
    _clock = Timer(pollTimerDelay(_poll.expiry.difference(now)), () {
      setState(_scheduleClock);
    });
  }

  void _adopt(MessagePoll poll) {
    if (poll == _poll) {
      return;
    }
    setState(() {
      _poll = poll;
      _scheduleClock();
    });
  }

  void _syncResultsRefresh() {
    final bool active = _refreshesResults;
    if (active == (_resultsRefresh != null)) {
      return;
    }
    _resultsRefresh?.cancel();
    _resultsRefresh = active
        ? Timer.periodic(
            _kResultsRefreshInterval,
            (_) => ref
                .read(pollVotesProvider)
                .refreshResults(
                  channelId: widget.message.channelId,
                  messageId: widget.message.id,
                ),
          )
        : null;
  }

  void _toggle(int answerId) {
    if (!_canChoose) {
      return;
    }
    FluxerHaptics.selection();
    final List<int> current = _selection;
    setState(() {
      _draft = current.contains(answerId)
          ? <int>[
              for (final int id in current)
                if (id != answerId) id,
            ]
          : _poll.allowMultiselect
          ? <int>[...current, answerId]
          : <int>[answerId];
    });
  }

  void _select(int answerId) {
    if (!_canChoose) {
      return;
    }
    FluxerHaptics.selection();
    setState(() => _draft = <int>[answerId]);
  }

  void _submit(List<int> answerIds) {
    if (!_canVote || (answerIds.isNotEmpty && !_canChoose)) {
      return;
    }
    FluxerHaptics.light();
    final MessagePoll poll = _poll;
    setState(() {
      _poll = poll.withCurrentUserVotes(answerIds);
      _draft = null;
      _viewingResults = false;
    });
    unawaited(
      ref
          .read(pollVotesProvider)
          .setVotes(
            channelId: widget.message.channelId,
            messageId: widget.message.id,
            poll: poll,
            answerIds: answerIds,
          ),
    );
  }

  FocusNode _focusNodeFor(int answerId, {required bool skipTraversal}) =>
      (_focusNodes[answerId] ??= FocusNode(debugLabel: 'PollChoice $answerId'))
        ..skipTraversal = skipTraversal;

  KeyEventResult _handleChoiceKey(FocusNode node, KeyEvent event) {
    final int? step = _kArrowSteps[event.logicalKey];
    if (step == null || event is KeyUpEvent || _poll.allowMultiselect) {
      return KeyEventResult.ignored;
    }
    final List<PollAnswer> answers = _poll.answers;
    final int index = answers.indexWhere(
      (PollAnswer answer) => _focusNodes[answer.id]?.hasPrimaryFocus ?? false,
    );
    if (index == -1) {
      return KeyEventResult.ignored;
    }
    final int next = (index + step) % answers.length;
    _focusNodes[answers[next].id]?.requestFocus();
    _select(answers[next].id);
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final String channelId = widget.message.channelId;
    ref.listen(livePollProvider(channelId, widget.message.id), (
      _,
      MessagePoll? live,
    ) {
      if (live != null) {
        _adopt(live);
      }
    });
    final PollChannelContext channel = ref.watch(
      pollChannelContextProvider(channelId),
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    _questionLabel = watchPollPlainText(
      ref,
      l10n,
      _poll.question,
      channelId: channelId,
    );
    _syncResultsRefresh();
    return MessageDoubleTapExempt(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: PollCard.kMaxWidth),
          child: Semantics(
            container: true,
            explicitChildNodes: true,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: PollColors.of(context).card,
                borderRadius: context.layout.radiusXl,
              ),
              child: Padding(
                padding: const EdgeInsets.all(_kPadding),
                child: DefaultTextStyle.merge(
                  style: const TextStyle(letterSpacing: 0),
                  child: LayoutBuilder(
                    builder:
                        (BuildContext context, BoxConstraints constraints) =>
                            _buildContent(
                              context,
                              l10n,
                              channel: channel,
                              compact:
                                  constraints.maxWidth <= _kCompactContentWidth,
                            ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    FluxerLocalizations l10n, {
    required PollChannelContext channel,
    required bool compact,
  }) {
    final DateTime now = clock.now();
    final MessagePoll poll = _poll;
    final bool closed = poll.isClosedAt(now);
    final bool hasVoted = poll.votedAnswerIds.isNotEmpty;
    final bool countsVisible = poll.countsVisibleAt(now);
    final bool showResults =
        countsVisible && (closed || hasVoted || _viewingResults);
    final PollPrivacy privacy = PollPrivacy.of(
      anonymous: poll.anonymousVoting,
      moderatorsSeeVotes: poll.moderatorsSeeVotes,
    );
    final bool canSeeVoters =
        countsVisible &&
        (privacy == PollPrivacy.public ||
            (privacy == PollPrivacy.moderators &&
                channel.canSeeAnonymousVotes));
    final bool waiting = !countsVisible && !closed;
    final bool waitingForEnd =
        waiting && poll.resultsVisibility == PollResultsVisibility.afterEnd;
    final bool waitingForVote =
        waiting &&
        !hasVoted &&
        poll.resultsVisibility == PollResultsVisibility.afterVoting;
    final List<int> selection = _selection;
    final PollAnswer? firstVoted = poll.answers
        .where((PollAnswer answer) => poll.countFor(answer.id).count > 0)
        .firstOrNull;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: 12,
      children: <Widget>[
        _buildHeader(
          context,
          l10n,
          closed: closed,
          privacyLine: PollPrivacyLine(
            privacy: privacy,
            groupDm: channel.groupDm,
            smallGroupWarning:
                privacy == PollPrivacy.anonymous &&
                poll.canPreviewResults &&
                !closed &&
                channel.smallGroup,
            color: PollColors.of(context).meta,
          ),
        ),
        _buildAnswers(
          showResults: showResults,
          closed: closed,
          hasVoted: hasVoted,
          canSeeVoters: canSeeVoters,
          compact: compact,
        ),
        PollCardFooter(
          totalVotes: poll.totalVotes,
          status: closed
              ? l10n.pollClosed
              : formatPollTimeLeft(l10n, poll.expiry.difference(now)),
          canVote: _canVote,
          hasVoted: hasVoted,
          viewingResults: _viewingResults,
          canPreviewResults: poll.canPreviewResults,
          compact: compact,
          resultsLine: waitingForEnd || waitingForVote
              ? PollResultsLine(
                  afterEnd: waitingForEnd,
                  color: PollColors.of(context).meta,
                )
              : null,
          onShowVoters: canSeeVoters && firstVoted != null
              ? () => _showVoters(firstVoted.id)
              : null,
          onToggleResults: () =>
              setState(() => _viewingResults = !_viewingResults),
          onRemoveVote: () => _submit(const <int>[]),
          onVote: selection.isEmpty ? null : () => _submit(selection),
        ),
      ],
    );
  }

  Widget _buildHeader(
    BuildContext context,
    FluxerLocalizations l10n, {
    required bool closed,
    required Widget privacyLine,
  }) {
    final TextStyle hintStyle = context.textStyles.bodySmall.copyWith(
      color: PollColors.of(context).meta,
      fontSize: 14,
      height: 1.25,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: <Widget>[
        privacyLine,
        Semantics(
          header: true,
          child: PollText(
            text: _poll.question,
            channelId: widget.message.channelId,
            messageId: widget.message.id,
            interactive: true,
            style: context.textStyles.bodySmall.copyWith(
              color: context.colors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              height: 1.375,
            ),
          ),
        ),
        if (!closed)
          Text(
            _poll.allowMultiselect
                ? l10n.pollSelectMultipleAnswers
                : l10n.pollSelectOneAnswer,
            style: hintStyle,
          ),
      ],
    );
  }

  Widget _buildAnswers({
    required bool showResults,
    required bool closed,
    required bool hasVoted,
    required bool canSeeVoters,
    required bool compact,
  }) {
    final MessagePoll poll = _poll;
    final bool multiselect = poll.allowMultiselect;
    final List<int> selection = _selection;
    final int focusableIndex = math.max(
      0,
      poll.answers.indexWhere(
        (PollAnswer answer) => selection.contains(answer.id),
      ),
    );
    final int topCount = poll.answers.fold(
      0,
      (int top, PollAnswer answer) =>
          math.max(top, poll.countFor(answer.id).count),
    );
    bool isWinner(PollAnswer answer) =>
        closed && topCount > 0 && poll.countFor(answer.id).count == topCount;
    final bool tied = poll.answers.where(isWinner).length > 1;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String channelId = widget.message.channelId;
    final bool revealSpoilers = watchRevealSpoilers(ref, channelId);
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: showResults ? null : _handleChoiceKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        spacing: compact ? 6 : 8,
        children: <Widget>[
          for (final (int index, PollAnswer answer) in poll.answers.indexed)
            PollAnswerRow(
              key: ValueKey<int>(answer.id),
              channelId: channelId,
              messageId: widget.message.id,
              label: watchPollPlainText(
                ref,
                l10n,
                answer.text,
                channelId: channelId,
                readSpoilers: revealSpoilers,
              ),
              spoilerLabel:
                  !revealSpoilers &&
                      MessageContentPatterns.spoiler.hasMatch(answer.text)
                  ? watchPollPlainText(
                      ref,
                      l10n,
                      answer.text,
                      channelId: channelId,
                      readSpoilers: true,
                    )
                  : null,
              answer: answer,
              count: poll.countFor(answer.id),
              totalVotes: poll.answeredVotes,
              showResult: showResults,
              selected: selection.contains(answer.id),
              multiselect: multiselect,
              closed: closed,
              winner: isWinner(answer),
              tied: tied,
              reserveMark: hasVoted,
              compact: compact,
              focusNode: _focusNodeFor(
                answer.id,
                skipTraversal: !multiselect && index != focusableIndex,
              ),
              onChoose: _canChoose ? () => _toggle(answer.id) : null,
              onShowVoters: canSeeVoters && poll.countFor(answer.id).count > 0
                  ? () => _showVoters(answer.id)
                  : null,
            ),
        ],
      ),
    );
  }

  void _showVoters(int answerId) => unawaited(
    showPollVoters(
      context,
      title: _questionLabel,
      channelId: widget.message.channelId,
      messageId: widget.message.id,
      poll: _poll,
      initialAnswerId: answerId,
    ),
  );
}
