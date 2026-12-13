import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/plain_text.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/text.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/voters/answer_filter.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/voters/voter_list.dart';
import 'package:fluxer_app/features/chat/providers/messages/live_poll_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

Future<void> showPollVoters(
  BuildContext context, {
  required String title,
  required String channelId,
  required String messageId,
  required MessagePoll poll,
  required int initialAnswerId,
}) {
  if (usesDesktopPointerUi(context)) {
    return FluxerBottomSheet.show<void>(
      context,
      title: title,
      desktop: const FluxerDesktopPresentation(width: 640),
      builder: (_, _) => _PollVotersBody(
        channelId: channelId,
        messageId: messageId,
        poll: poll,
        initialAnswerId: initialAnswerId,
      ),
    );
  }
  return FluxerBottomSheet.showScrollable<void>(
    context,
    title: title,
    initialChildSize: FluxerBottomSheet.scrollableSheetHalfSize,
    builder: (_, ScrollController scrollController, _) => _PollVotersBody(
      channelId: channelId,
      messageId: messageId,
      poll: poll,
      initialAnswerId: initialAnswerId,
      scrollController: scrollController,
    ),
  );
}

class _PollVotersBody extends ConsumerStatefulWidget {
  const _PollVotersBody({
    required this.channelId,
    required this.messageId,
    required this.poll,
    required this.initialAnswerId,
    this.scrollController,
  });

  final String channelId;
  final String messageId;
  final MessagePoll poll;
  final int initialAnswerId;
  final ScrollController? scrollController;

  @override
  ConsumerState<_PollVotersBody> createState() => _PollVotersBodyState();
}

class _PollVotersBodyState extends ConsumerState<_PollVotersBody> {
  static const double _kDesktopHeight = 376;
  static const double _kSidebarWidth = 224;

  late int _answerId = widget.initialAnswerId;
  late MessagePoll _poll = widget.poll;

  void _select(int answerId) {
    if (answerId == _answerId) {
      return;
    }
    setState(() => _answerId = answerId);
    final ScrollController? controller = widget.scrollController;
    if (controller != null && controller.hasClients) {
      controller.jumpTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(livePollProvider(widget.channelId, widget.messageId), (
      _,
      MessagePoll? live,
    ) {
      if (live != null && live != _poll) {
        setState(() => _poll = live);
      }
    });
    return widget.scrollController == null
        ? _buildDesktop(context, _poll)
        : _buildSheet(context, _poll);
  }

  Widget _buildFilter(
    MessagePoll poll,
    PollAnswer answer, {
    bool chip = false,
  }) => PollAnswerFilter(
    key: ValueKey<int>(answer.id),
    label: watchPollPlainText(
      ref,
      FluxerLocalizations.of(context),
      answer.text,
      channelId: widget.channelId,
    ),
    answer: answer,
    count: poll.countFor(answer.id).count,
    selected: answer.id == _answerId,
    chip: chip,
    onTap: () => _select(answer.id),
  );

  Widget _buildList(EdgeInsets padding) => PollVoterList(
    key: ValueKey<int>(_answerId),
    channelId: widget.channelId,
    messageId: widget.messageId,
    answerId: _answerId,
    controller: widget.scrollController,
    padding: padding,
  );

  Widget _buildDesktop(BuildContext context, MessagePoll poll) => SizedBox(
    height: _kDesktopHeight,
    child: ColoredBox(
      color: context.colors.backgroundSecondary,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(
            width: _kSidebarWidth,
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(6, 6, 6, 7),
              itemCount: poll.answers.length,
              separatorBuilder: (_, _) => const SizedBox(height: 4),
              itemBuilder: (_, int index) =>
                  _buildFilter(poll, poll.answers[index]),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(7, 0, 7, 7),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: context.colors.backgroundSecondaryLighter,
                  borderRadius: context.layout.radiusLg,
                  border: Border.all(color: context.colors.borderColor),
                ),
                child: _buildList(
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _buildSheet(BuildContext context, MessagePoll poll) {
    final layout = context.layout;
    final PollAnswer selected = poll.answers.firstWhere(
      (PollAnswer answer) => answer.id == _answerId,
      orElse: () => poll.answers.first,
    );
    final TextStyle headerStyle = context.textStyles.label.copyWith(
      color: context.colors.textPrimary,
      fontWeight: FontWeight.w600,
    );
    return Column(
      children: <Widget>[
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(
            horizontal: layout.s4,
            vertical: layout.s2,
          ),
          child: Row(
            spacing: 8,
            children: <Widget>[
              for (final PollAnswer answer in poll.answers)
                _buildFilter(poll, answer, chip: true),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(layout.s4, 0, layout.s4, layout.s2),
          child: Row(
            spacing: 12,
            children: <Widget>[
              Expanded(
                child: PollText(
                  text: selected.text,
                  channelId: widget.channelId,
                  messageId: widget.messageId,
                  maxLines: 1,
                  style: headerStyle,
                ),
              ),
              Text(
                FluxerLocalizations.of(
                  context,
                ).pollVoteCount(poll.countFor(selected.id).count),
                style: headerStyle.copyWith(
                  color: context.colors.textPrimaryMuted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: _buildList(
            FluxerBottomSheet.scrollViewPadding(
              context,
              padding: EdgeInsets.symmetric(
                horizontal: layout.s4,
                vertical: layout.s2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
