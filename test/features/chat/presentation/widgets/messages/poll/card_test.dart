import 'package:clock/clock.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/domain/poll_privacy.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/answer_row.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/card.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/vote_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/voters/voter_list.dart';
import 'package:fluxer_app/features/chat/providers/channel/poll_access_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/poll_voters_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/poll_votes_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';
import 'package:material_ui/material_ui.dart' as flutter;

import '../../../../../../helpers/input_modality_override.dart';
import '../../../../../../helpers/open_test_database.dart';
import '../../../../../../helpers/poll_fixtures.dart';
import '../../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../../helpers/rendered_text_test_helpers.dart';
import '../../../../../../helpers/test_l10n.dart';

class _FakePollVotes extends Fake implements PollVotes {
  final List<List<int>> votes = <List<int>>[];

  @override
  Future<void> setVotes({
    required String channelId,
    required String messageId,
    required MessagePoll poll,
    required List<int> answerIds,
  }) async => votes.add(answerIds);
}

class _EmptyVoters extends PollVoters {
  @override
  Future<PollVotersState> build({
    required String channelId,
    required String messageId,
    required int answerId,
  }) async =>
      const PollVotersState(users: <UserPartialResponse>[], hasMore: false);
}

const Map<int, PollAnswerCount> _kFiveForPizza = <int, PollAnswerCount>{
  1: PollAnswerCount(count: 5),
};

const PollChannelContext _kChannel = (
  groupDm: false,
  smallGroup: false,
  moderatorsSeeVotes: false,
  canSeeAnonymousVotes: false,
);

void main() {
  late _FakePollVotes votes;
  FluxerDatabase? db;

  setUp(() {
    votes = _FakePollVotes();
    db = null;
  });

  Future<void> pumpCard(
    WidgetTester tester,
    MessagePoll poll, {
    bool touch = false,
    Size size = const Size(1000, 900),
    double width = 448,
    PollChannelContext channel = _kChannel,
    MessageDeliveryState deliveryState = MessageDeliveryState.sent,
    bool animate = false,
    String messageId = kPollMessageId,
  }) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = size;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          inputModalityOverride(touch: touch),
          fluxerDatabaseProvider.overrideWithValue(db ??= openTestDatabase()),
          pollVotesProvider.overrideWithValue(votes),
          pollVotersProvider.overrideWith2((_) => _EmptyVoters()),
          pollChannelContextProvider.overrideWith((ref, id) => channel),
        ],
        child: MediaQuery(
          data: MediaQueryData(size: size, disableAnimations: !animate),
          child: Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: width,
                child: PollCard(
                  message: testPollMessage(
                    poll,
                    deliveryState: deliveryState,
                  ).copyWith(id: messageId),
                  poll: poll,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  Finder rows({required bool showResult}) => find.byWidgetPredicate(
    (Widget widget) =>
        widget is PollAnswerRow && widget.showResult == showResult,
  );
  Finder choices() => rows(showResult: false);
  Finder answerText(String text) => findRenderedTextContaining(text).first;
  Finder answerRow(String text) => find
      .ancestor(of: answerText(text), matching: find.byType(PollAnswerRow))
      .first;
  Finder results() => rows(showResult: true);

  List<String> selected(WidgetTester tester) => <String>[
    for (final PollAnswerRow row in tester.widgetList<PollAnswerRow>(choices()))
      if (row.selected) row.answer.text,
  ];

  for (final (String name, bool touch, Size size, double width)
      in <(String, bool, Size, double)>[
        ('mouse', false, const Size(1000, 900), 448),
        ('touch on a phone', true, const Size(375, 812), 288),
        ('touch on a tablet', true, const Size(1180, 820), 448),
      ]) {
    testWidgets('picks one answer and votes with $name', (
      WidgetTester tester,
    ) async {
      final PointerDeviceKind kind = touch
          ? PointerDeviceKind.touch
          : PointerDeviceKind.mouse;
      await pumpCard(
        tester,
        testPoll(),
        touch: touch,
        size: size,
        width: width,
      );

      await tester.tap(find.byType(PollVoteButton), kind: kind);
      expect(votes.votes, isEmpty);

      await tester.tap(answerRow('Pizza'), kind: kind);
      await tester.pump();
      await tester.tap(answerRow('Sushi'), kind: kind);
      await tester.pump();
      expect(selected(tester), <String>['Sushi']);

      await tester.tap(find.byType(PollVoteButton), kind: kind);
      await tester.pump();
      expect(votes.votes, <List<int>>[
        <int>[2],
      ]);
      expect(results(), findsNWidgets(3));
      expect(find.text(testL10n.pollRemoveVote), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
    });
  }

  testWidgets('touch rows and buttons are large enough to tap', (
    WidgetTester tester,
  ) async {
    await pumpCard(
      tester,
      testPoll(),
      touch: true,
      size: const Size(375, 812),
      width: 288,
    );

    for (final Element row in choices().evaluate()) {
      expect(row.size!.height, greaterThanOrEqualTo(44));
    }
    expect(
      tester.getSize(find.byType(PollVoteButton)).height,
      greaterThanOrEqualTo(40),
    );
  });

  testWidgets('toggles several answers when allowed', (
    WidgetTester tester,
  ) async {
    await pumpCard(tester, testPoll(multiselect: true));

    for (final String answer in <String>['Pizza', 'Tacos', 'Pizza', 'Sushi']) {
      await tester.tap(answerRow(answer));
      await tester.pump();
    }
    expect(selected(tester), <String>['Sushi', 'Tacos']);

    await tester.tap(find.byType(PollVoteButton));
    expect(votes.votes.single, unorderedEquals(<int>[2, 3]));
  });

  testWidgets('single choice answers announce as radio choices', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pumpCard(tester, testPoll());

    expect(
      tester.getSemantics(find.bySemanticsLabel('Pizza')),
      isSemantics(
        label: 'Pizza',
        hasCheckedState: true,
        isInMutuallyExclusiveGroup: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('multiple choice answers announce as checkboxes', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pumpCard(tester, testPoll(multiselect: true));

    expect(
      tester.getSemantics(find.bySemanticsLabel('Pizza')),
      isSemantics(
        label: 'Pizza',
        hasCheckedState: true,
        isInMutuallyExclusiveGroup: false,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('arrow keys move through the answers and wrap around', (
    WidgetTester tester,
  ) async {
    await pumpCard(tester, testPoll());
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(selected(tester), <String>['Sushi']);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(selected(tester), <String>['Tacos']);
  });

  testWidgets('previews the results without losing the selection', (
    WidgetTester tester,
  ) async {
    await pumpCard(tester, testPoll());
    await tester.tap(answerRow('Pizza'));
    await tester.pump();

    await tester.tap(find.text(testL10n.pollShowResults));
    await tester.pump();
    expect(results(), findsNWidgets(3));
    expect(find.byType(PollVoteButton), findsNothing);

    await tester.tap(find.text(testL10n.pollGoBack));
    await tester.pump();
    expect(selected(tester), <String>['Pizza']);
  });

  double barWidth(WidgetTester tester, String answer) => tester
      .getSize(
        find.descendant(
          of: find.ancestor(
            of: answerText(answer),
            matching: find.byType(PollAnswerRow),
          ),
          matching: find.descendant(
            of: find.byType(AnimatedFractionallySizedBox),
            matching: find.byType(AnimatedContainer),
          ),
        ),
      )
      .width;

  for (final (String name, Size size, double width) in <(String, Size, double)>[
    ('wide', const Size(1000, 900), 448),
    ('compact', const Size(375, 812), 288),
  ]) {
    testWidgets('bars grow into the results and shrink back, $name', (
      WidgetTester tester,
    ) async {
      await pumpCard(
        tester,
        testPoll(
          counts: const <int, PollAnswerCount>{1: PollAnswerCount(count: 2)},
        ),
        size: size,
        width: width,
        animate: true,
      );
      final double full = width - 32;
      expect(barWidth(tester, 'Pizza'), 0);

      await tester.tap(find.text(testL10n.pollShowResults));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      expect(barWidth(tester, 'Pizza'), allOf(greaterThan(0), lessThan(full)));
      await tester.pump(const Duration(milliseconds: 400));
      expect(barWidth(tester, 'Pizza'), full);

      await tester.tap(find.text(testL10n.pollGoBack));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      expect(barWidth(tester, 'Pizza'), allOf(greaterThan(0), lessThan(full)));
      await tester.tap(answerRow('Sushi'));
      await tester.pump();
      expect(selected(tester), <String>['Sushi']);

      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump();
      expect(barWidth(tester, 'Pizza'), 0);
      expect(find.text('100%'), findsNothing);
      expect(find.text(testL10n.pollGoBack), findsNothing);
    });
  }

  testWidgets('results that are already there do not animate in', (
    WidgetTester tester,
  ) async {
    await pumpCard(
      tester,
      testPoll(
        counts: const <int, PollAnswerCount>{
          1: PollAnswerCount(count: 1, voted: true),
        },
      ),
      animate: true,
    );
    expect(barWidth(tester, 'Pizza'), 416);
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('reduced motion swaps to the results at once', (
    WidgetTester tester,
  ) async {
    await pumpCard(
      tester,
      testPoll(
        counts: const <int, PollAnswerCount>{1: PollAnswerCount(count: 2)},
      ),
    );
    await tester.tap(find.text(testL10n.pollShowResults));
    await tester.pump();
    await tester.pump();
    expect(barWidth(tester, 'Pizza'), 416);
    expect(find.text(testL10n.pollShowResults), findsNothing);
  });

  testWidgets('starts over when it is reused for another message', (
    WidgetTester tester,
  ) async {
    await pumpCard(tester, testPoll());
    await tester.tap(answerRow('Pizza'));
    await tester.pump();
    await tester.tap(find.text(testL10n.pollShowResults));
    await tester.pump();

    await pumpCard(tester, testPoll(), messageId: '501');
    expect(choices(), findsNWidgets(3));
    expect(selected(tester), isEmpty);
  });

  testWidgets('removes a vote', (WidgetTester tester) async {
    await pumpCard(
      tester,
      testPoll(
        counts: const <int, PollAnswerCount>{
          1: PollAnswerCount(count: 1, voted: true),
        },
      ),
    );
    await tester.tap(find.text(testL10n.pollRemoveVote));
    await tester.pump();

    expect(votes.votes, <List<int>>[<int>[]]);
    expect(choices(), findsNWidgets(3));
  });

  testWidgets('follows live votes and keeps an unsent selection', (
    WidgetTester tester,
  ) async {
    await pumpCard(tester, testPoll());
    await tester.tap(answerRow('Tacos'));
    await tester.pump();

    ProviderScope.containerOf(tester.element(find.byType(PollCard)))
        .read(messageRealtimeBusProvider)
        .emit(
          MessagePollChanged(
            channelId: kPollChannelId,
            messageId: kPollMessageId,
            poll: testPoll(
              counts: const <int, PollAnswerCount>{
                1: PollAnswerCount(count: 12),
              },
            ),
          ),
        );
    await tester.pump();
    await tester.pump();

    expect(find.text(testL10n.pollVoteCount(12)), findsOneWidget);
    expect(selected(tester), <String>['Tacos']);
  });

  testWidgets('closes by itself when the time runs out', (
    WidgetTester tester,
  ) async {
    await pumpCard(
      tester,
      testPoll(
        expiry: clock.now().toUtc().add(const Duration(minutes: 2, seconds: 5)),
      ),
    );
    expect(find.text(testL10n.pollMinutesLeft(2)), findsOneWidget);

    await tester.pump(const Duration(seconds: 10));
    expect(find.text(testL10n.pollMinutesLeft(1)), findsOneWidget);
    expect(find.byType(PollVoteButton), findsOneWidget);

    await tester.pump(const Duration(seconds: 60));
    await tester.pump(const Duration(seconds: 60));
    expect(find.text(testL10n.pollClosed), findsOneWidget);
    expect(find.byType(PollVoteButton), findsNothing);
    expect(results(), findsNWidgets(3));
  });

  testWidgets('a closed poll shows the winner and no actions', (
    WidgetTester tester,
  ) async {
    await pumpCard(
      tester,
      testPoll(
        finalized: true,
        counts: const <int, PollAnswerCount>{
          1: PollAnswerCount(count: 3),
          2: PollAnswerCount(count: 1),
        },
      ),
    );

    expect(find.text(testL10n.pollClosed), findsOneWidget);
    expect(find.text('75%'), findsOneWidget);
    expect(find.text(testL10n.pollSelectOneAnswer), findsNothing);
    expect(find.text(testL10n.pollRemoveVote), findsNothing);
    expect(
      tester
          .widgetList<PollAnswerRow>(results())
          .where((PollAnswerRow row) => row.winner)
          .map((PollAnswerRow row) => row.answer.text),
      <String>['Pizza'],
    );
  });

  testWidgets('a poll that is still sending cannot be voted on', (
    WidgetTester tester,
  ) async {
    await pumpCard(
      tester,
      testPoll(),
      deliveryState: MessageDeliveryState.sending,
    );
    await tester.tap(answerRow('Pizza'));
    await tester.pump();

    expect(selected(tester), isEmpty);
    expect(find.byType(PollVoteButton), findsNothing);
  });

  testWidgets('tapping a result opens the voters on touch', (
    WidgetTester tester,
  ) async {
    await pumpCard(
      tester,
      testPoll(
        finalized: true,
        counts: const <int, PollAnswerCount>{2: PollAnswerCount(count: 2)},
      ),
      touch: true,
      size: const Size(375, 812),
      width: 288,
    );
    await tester.tap(answerRow('Pizza'));
    await tester.pumpAndSettle();
    expect(find.byType(PollVoterList), findsNothing);

    await tester.tap(answerRow('Sushi'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<PollVoterList>(find.byType(PollVoterList)).answerId,
      2,
    );
  });

  for (final (
        String name,
        MessagePoll poll,
        PollChannelContext channel,
        String line,
        Matcher voters,
      )
      in <(String, MessagePoll, PollChannelContext, String, Matcher)>[
        (
          'a public poll',
          testPoll(finalized: true, counts: _kFiveForPizza),
          _kChannel,
          testL10n.pollPrivacyPublic,
          findsOneWidget,
        ),
        (
          'an anonymous poll moderators may see',
          testPoll(
            anonymous: true,
            moderatorsSeeVotes: true,
            finalized: true,
            counts: _kFiveForPizza,
          ),
          (
            groupDm: false,
            smallGroup: false,
            moderatorsSeeVotes: true,
            canSeeAnonymousVotes: true,
          ),
          testL10n.pollPrivacyModerators,
          findsOneWidget,
        ),
        (
          'an anonymous poll without the permission',
          testPoll(
            anonymous: true,
            moderatorsSeeVotes: true,
            finalized: true,
            counts: _kFiveForPizza,
          ),
          _kChannel,
          testL10n.pollPrivacyModerators,
          findsNothing,
        ),
        (
          'a fully anonymous poll',
          testPoll(anonymous: true, finalized: true, counts: _kFiveForPizza),
          (
            groupDm: false,
            smallGroup: false,
            moderatorsSeeVotes: true,
            canSeeAnonymousVotes: true,
          ),
          testL10n.pollPrivacyAnonymous,
          findsNothing,
        ),
        (
          'an anonymous poll in a group',
          testPoll(anonymous: true, finalized: true, counts: _kFiveForPizza),
          (
            groupDm: true,
            smallGroup: true,
            moderatorsSeeVotes: false,
            canSeeAnonymousVotes: false,
          ),
          testL10n.pollPrivacyAnonymousGroup,
          findsNothing,
        ),
      ]) {
    testWidgets('$name says who can see votes', (WidgetTester tester) async {
      await pumpCard(tester, poll, channel: channel);
      expect(find.text(line), findsOneWidget);

      await tester.tap(find.text(testL10n.pollVoteCount(5)).first);
      await tester.pumpAndSettle();
      expect(find.byType(PollVoterList), voters);
    });
  }

  testWidgets('warns that counts can give a vote away in a small group', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pumpCard(
      tester,
      testPoll(anonymous: true),
      channel: (
        groupDm: false,
        smallGroup: true,
        moderatorsSeeVotes: false,
        canSeeAnonymousVotes: false,
      ),
    );
    expect(find.bySemanticsLabel(testL10n.pollPrivacySmallGroup), findsOne);

    await pumpCard(
      tester,
      testPoll(anonymous: true, results: PollResultsVisibility.afterEnd),
      channel: (
        groupDm: false,
        smallGroup: true,
        moderatorsSeeVotes: false,
        canSeeAnonymousVotes: false,
      ),
    );
    expect(find.bySemanticsLabel(testL10n.pollPrivacySmallGroup), findsNothing);
    handle.dispose();
  });

  testWidgets('hidden results wait for the end, even after voting', (
    WidgetTester tester,
  ) async {
    await pumpCard(
      tester,
      testPoll(
        results: PollResultsVisibility.afterEnd,
        countsHidden: true,
        counts: const <int, PollAnswerCount>{
          MessagePoll.unknownAnswerId: PollAnswerCount(count: 7),
        },
      ),
    );
    expect(find.text(testL10n.pollResultsAfterEnd), findsOneWidget);
    expect(find.text(testL10n.pollShowResults), findsNothing);
    expect(find.text(testL10n.pollVoteCount(7)), findsOneWidget);

    await tester.tap(answerRow('Sushi'));
    await tester.pump();
    await tester.tap(find.byType(PollVoteButton));
    await tester.pump();
    expect(votes.votes, <List<int>>[
      <int>[2],
    ]);
    expect(results(), findsNothing);
    expect(selected(tester), <String>['Sushi']);
    expect(
      tester
          .widgetList<PollAnswerRow>(choices())
          .every((PollAnswerRow row) => row.onChoose == null),
      isTrue,
    );
    expect(find.text(testL10n.pollRemoveVote), findsOneWidget);
    expect(find.text(testL10n.pollResultsAfterEnd), findsOneWidget);
  });

  testWidgets('results after voting show once the counts arrive', (
    WidgetTester tester,
  ) async {
    await pumpCard(
      tester,
      testPoll(results: PollResultsVisibility.afterVoting, countsHidden: true),
    );
    expect(find.text(testL10n.pollResultsAfterVoting), findsOneWidget);
    expect(find.text(testL10n.pollShowResults), findsNothing);

    await pumpCard(
      tester,
      testPoll(
        results: PollResultsVisibility.afterVoting,
        counts: const <int, PollAnswerCount>{
          1: PollAnswerCount(count: 3),
          2: PollAnswerCount(count: 1, voted: true),
        },
      ),
      messageId: 'voted',
    );
    expect(find.text(testL10n.pollResultsAfterVoting), findsNothing);
    expect(results(), findsNWidgets(3));
    expect(find.text('75%'), findsOneWidget);
  });

  testWidgets('tapping the chosen answer again clears it', (
    WidgetTester tester,
  ) async {
    await pumpCard(tester, testPoll());
    await tester.tap(answerRow('Pizza'));
    await tester.pump();
    expect(selected(tester), <String>['Pizza']);

    await tester.tap(answerRow('Pizza'));
    await tester.pump();
    expect(selected(tester), isEmpty);
  });

  testWidgets('renders poll text as markdown with plain labels', (
    WidgetTester tester,
  ) async {
    await pumpCard(
      tester,
      testPoll(
        question: '**Lunch** at `noon`?',
        answers: const <PollAnswer>[
          PollAnswer(id: 1, text: '*Pizza* <:blob:123>'),
          PollAnswer(id: 2, text: '-# just a snack'),
        ],
      ),
    );
    final SemanticsHandle semantics = tester.ensureSemantics();

    String rendered(String text) => renderedTextContents(
      tester,
    ).firstWhere((String value) => value.contains(text));
    expect(rendered('Lunch'), 'Lunch at noon?');
    expect(rendered('Pizza'), isNot(contains('*')));
    expect(rendered('Pizza'), isNot(contains('blob')));
    expect(find.bySemanticsLabel('Pizza :blob:'), findsOneWidget);
    expect(rendered('just a snack'), 'just a snack');

    final flutter.RichText snack = tester.widget<flutter.RichText>(
      findRenderedTextContaining('just a snack').first,
    );
    final TextStyle snackStyle = snack.text.style!;
    expect(snackStyle.fontSize, closeTo(15 * 0.8125, 0.01));
    expect(snackStyle.fontWeight, FontWeight.w400);
    expect(find.bySemanticsLabel('just a snack'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('keeps heading and list markers in poll text like web', (
    WidgetTester tester,
  ) async {
    await pumpCard(
      tester,
      testPoll(
        question: '# Best pizza',
        answers: const <PollAnswer>[
          PollAnswer(id: 1, text: '- pineapple'),
          PollAnswer(id: 2, text: '> pepperoni'),
        ],
      ),
    );
    final SemanticsHandle semantics = tester.ensureSemantics();

    final List<String> rendered = renderedTextContents(tester);
    expect(rendered, contains('# Best pizza'));
    expect(rendered, contains('- pineapple'));
    expect(rendered, contains('> pepperoni'));
    expect(find.bySemanticsLabel('- pineapple'), findsOneWidget);
    semantics.dispose();
  });

  bool hidesSpoiler(WidgetTester tester, String text) {
    final flutter.RichText richText = tester.widget<flutter.RichText>(
      findRenderedTextContaining(text).first,
    );
    var hidden = false;
    richText.text.visitChildren((InlineSpan span) {
      if (span is TextSpan &&
          (span.text?.contains(text) ?? false) &&
          span.style?.color == const Color(0x00000000)) {
        hidden = true;
      }
      return !hidden;
    });
    return hidden;
  }

  for (final (String name, bool touch) in <(String, bool)>[
    ('mouse', false),
    ('touch', true),
  ]) {
    testWidgets('tapping a hidden spoiler in an answer reveals it with $name', (
      WidgetTester tester,
    ) async {
      await pumpCard(
        tester,
        testPoll(
          answers: const <PollAnswer>[
            PollAnswer(id: 1, text: 'Pizza ||secret||'),
            PollAnswer(id: 2, text: 'Sushi'),
          ],
        ),
        touch: touch,
      );
      expect(hidesSpoiler(tester, 'secret'), isTrue);

      final RenderParagraph paragraph = tester.renderObject<RenderParagraph>(
        findRenderedTextContaining('secret').first,
      );
      final int start = paragraph.text.toPlainText().indexOf('secret');
      final Offset spoiler = paragraph.localToGlobal(
        paragraph
            .getBoxesForSelection(
              TextSelection(baseOffset: start, extentOffset: start + 1),
            )
            .first
            .toRect()
            .center,
      );
      final PointerDeviceKind kind = touch
          ? PointerDeviceKind.touch
          : PointerDeviceKind.mouse;
      await tester.tapAt(spoiler, kind: kind);
      await tester.pumpAndSettle();
      expect(hidesSpoiler(tester, 'secret'), isFalse);
      expect(selected(tester), isEmpty);

      await tester.tapAt(spoiler, kind: kind);
      await tester.pump();
      expect(selected(tester), <String>['Pizza ||secret||']);
    });
  }

  testWidgets('screen readers can read spoilers in an answer', (
    WidgetTester tester,
  ) async {
    await pumpCard(
      tester,
      testPoll(
        answers: const <PollAnswer>[
          PollAnswer(id: 1, text: 'Pizza ||secret||'),
          PollAnswer(id: 2, text: 'Sushi'),
        ],
      ),
    );
    final SemanticsHandle semantics = tester.ensureSemantics();
    final String hidden = 'Pizza ${testL10n.chatAttachmentSpoiler}';
    final String revealed = 'Pizza ${testL10n.chatAttachmentSpoiler}: secret';
    final CustomSemanticsAction readSpoilers = CustomSemanticsAction(
      label: testL10n.messageA11yReadSpoilers,
    );

    final SemanticsNode node = tester.getSemantics(
      find.bySemanticsLabel(hidden),
    );
    expect(
      node.getSemanticsData().customSemanticsActionIds,
      contains(CustomSemanticsAction.getIdentifier(readSpoilers)),
    );
    node.owner!.performAction(
      node.id,
      SemanticsAction.customAction,
      CustomSemanticsAction.getIdentifier(readSpoilers),
    );
    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel(revealed), findsOneWidget);
    expect(hidesSpoiler(tester, 'secret'), isFalse);
    expect(selected(tester), isEmpty);
    semantics.dispose();
  });
}
