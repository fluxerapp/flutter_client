import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_item.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list_row_motion.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/answer_row.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/card.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/vote_button.dart';
import 'package:fluxer_app/features/chat/providers/core/view_state.dart';
import 'package:fluxer_app/features/chat/providers/messages/poll_votes_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/poll_fixtures.dart';
import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/rendered_text_test_helpers.dart';
import '../../../../../helpers/test_l10n.dart';
import 'message_list_test_harness.dart';

class _ListPollVotes extends Fake implements PollVotes {
  _ListPollVotes(this.chat);

  final InstrumentedChatViewModel chat;

  @override
  Future<void> setVotes({
    required String channelId,
    required String messageId,
    required MessagePoll poll,
    required List<int> answerIds,
  }) async {
    chat.testState = chat.testState.copyWith(
      write: (
        messages: <Message>[
          for (final Message message in chat.testState.messages)
            if (message.id == messageId)
              message.copyWith(poll: poll.withCurrentUserVotes(answerIds))
            else
              message,
        ],
        origin: MessagesOrigin.realtimeEvent,
      ),
    );
  }
}

void main() {
  testWidgets('voting and removing the vote animate the poll card in place', (
    WidgetTester tester,
  ) async {
    configureMessageListViewport(tester);
    final List<Message> seed = seedMessages(10);
    final DateTime sent = seed.last.timestamp.add(const Duration(minutes: 1));
    final Message pollMessage =
        harnessMessage(
          id: snowflakeForUtc(sent),
          content: '',
          timestamp: sent,
        ).copyWith(
          poll: testPoll(
            counts: const <int, PollAnswerCount>{1: PollAnswerCount(count: 2)},
          ),
        );
    final InstrumentedChatViewModel chat = InstrumentedChatViewModel(
      detachedState(<Message>[...seed, pollMessage], hasMoreNewer: false),
    );
    await tester.pumpWidget(
      messageListApp(
        database: openTestDatabase(),
        chatViewModel: chat,
        disableMessageListAnimations: false,
        overrides: [pollVotesProvider.overrideWithValue(_ListPollVotes(chat))],
      ),
    );
    await pumpFluxerFrames(tester);
    await tester.pump(const Duration(seconds: 1));
    final State card = tester.state(find.byType(PollCard));
    double pizzaBar() => tester
        .getSize(
          find.descendant(
            of: find.ancestor(
              of: findRenderedTextContaining('Pizza').first,
              matching: find.byType(PollAnswerRow),
            ),
            matching: find.descendant(
              of: find.byType(AnimatedFractionallySizedBox),
              matching: find.byType(AnimatedContainer),
            ),
          ),
        )
        .width;

    Finder around(Type type) =>
        find.ancestor(of: find.byType(PollCard), matching: find.byType(type));
    Future<void> expectSmoothResize() async {
      final double bottom = tester.getRect(find.byType(PollCard)).bottom;
      for (int frame = 0; frame < 12; frame++) {
        await tester.pump(const Duration(milliseconds: 16));
        expect(
          tester.getSize(around(MessageListRowResize)),
          tester.getSize(around(MessageItem)),
        );
        expect(tester.getRect(find.byType(PollCard)).bottom, bottom);
      }
    }

    await tester.tap(
      find
          .ancestor(
            of: findRenderedTextContaining('Sushi').first,
            matching: find.byType(PollAnswerRow),
          )
          .first,
    );
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.byType(PollVoteButton));
    await tester.pump();
    expect(tester.state(find.byType(PollCard)), same(card));
    expect(pizzaBar(), 0);
    await expectSmoothResize();
    final double midway = pizzaBar();
    expect(midway, greaterThan(0));

    await tester.pump(const Duration(milliseconds: 400));
    expect(pizzaBar(), greaterThan(midway));

    await tester.tap(find.text(testL10n.pollRemoveVote));
    await tester.pump();
    await expectSmoothResize();
    await tester.pump(const Duration(milliseconds: 400));
    expect(pizzaBar(), 0);
    expect(tester.state(find.byType(PollCard)), same(card));
    await disposeMessageList(tester);
  });
}
