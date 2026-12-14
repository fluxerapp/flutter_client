import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/poll_privacy.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/create_poll_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/poll_form/add_answer_button.dart';
import 'package:fluxer_app/features/chat/providers/channel/poll_access_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

import '../../../../helpers/input_modality_override.dart';
import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/pump_fluxer_app.dart';
import '../../../../helpers/test_l10n.dart';

class _FakeChat extends ChatViewModel {
  static final List<(String, PollCreateRequest)> sent =
      <(String, PollCreateRequest)>[];

  @override
  ChatViewState build() => const ChatViewState(
    channelId: '200',
    messages: <Message>[],
    replyingTo: null,
    replyMentioning: false,
    editingMessage: null,
    messageText: '',
    scrollToBottomSignal: 0,
    isLoading: false,
    isSyncingMessages: false,
    isLoadingMore: false,
    isLoadingNewer: false,
    hasMoreMessages: false,
    hasMoreNewerMessages: false,
    errorMessage: null,
  );

  @override
  Future<void> sendPoll({
    required String channelId,
    required PollCreateRequest poll,
  }) async => sent.add((channelId, poll));
}

void main() {
  setUp(_FakeChat.sent.clear);

  Future<void> open(
    WidgetTester tester, {
    required bool touch,
    required Size size,
    bool canBeAnonymous = true,
    PollChannelContext channel = (
      groupDm: false,
      smallGroup: false,
      moderatorsSeeVotes: false,
      canSeeAnonymousVotes: false,
    ),
    double keyboard = 0,
    double safeArea = 0,
  }) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = size
      ..viewPadding = FakeViewPadding(bottom: safeArea)
      ..padding = FakeViewPadding(bottom: safeArea);
    addTearDown(tester.view.reset);
    late BuildContext hostContext;
    late WidgetRef hostRef;
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          inputModalityOverride(touch: touch),
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          chatViewModelProvider.overrideWith(_FakeChat.new),
          canPollBeAnonymousProvider.overrideWith((ref, id) => canBeAnonymous),
          pollChannelContextProvider.overrideWith((ref, id) => channel),
        ],
        child: MediaQuery(
          data: MediaQueryData(size: size, disableAnimations: true),
          child: Consumer(
            builder: (BuildContext context, WidgetRef ref, _) {
              hostContext = context;
              hostRef = ref;
              return const Scaffold();
            },
          ),
        ),
      ),
    );
    unawaited(showCreatePollSheet(hostContext, hostRef, channelId: '200'));
    await tester.pumpAndSettle();
    if (keyboard > 0) {
      tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
      await tester.pumpAndSettle();
    }
  }

  for (final (String name, bool touch, Size size) in <(String, bool, Size)>[
    ('desktop', false, const Size(1100, 900)),
    ('phone', true, const Size(375, 812)),
    ('tablet', true, const Size(1180, 820)),
  ]) {
    testWidgets('validates, then posts and closes on $name', (
      WidgetTester tester,
    ) async {
      await open(tester, touch: touch, size: size);

      await tester.tap(find.text(testL10n.pollCreatePost));
      await tester.pumpAndSettle();
      expect(find.text(testL10n.pollCreateQuestionRequired), findsOneWidget);
      expect(find.text(testL10n.pollCreateAnswerRequired), findsOneWidget);
      expect(_FakeChat.sent, isEmpty);

      await tester.enterText(find.byType(EditableText).at(0), 'Lunch?');
      await tester.enterText(find.byType(EditableText).at(1), 'Pizza');
      await tester.pumpAndSettle();
      expect(find.text(testL10n.pollCreateQuestionRequired), findsNothing);
      expect(find.text(testL10n.pollCreateAnswerRequired), findsNothing);

      await tester.tap(find.text(testL10n.pollCreatePost));
      await tester.pumpAndSettle();
      expect(find.text(testL10n.pollCreateTitle), findsNothing);
      final (String channelId, PollCreateRequest poll) = _FakeChat.sent.single;
      expect(channelId, '200');
      expect(poll.question.text, 'Lunch?');
      expect(poll.answers.single.pollMedia.text, 'Pizza');
      expect(poll.duration, 24);
    });
  }

  for (final (String name, double keyboard, double bottom)
      in <(String, double, double)>[
        ('above the home indicator', 0, 34),
        ('above the keyboard', 320, 336),
      ]) {
    testWidgets('the post button sits $name on a phone', (
      WidgetTester tester,
    ) async {
      await open(
        tester,
        touch: true,
        size: const Size(375, 812),
        keyboard: keyboard,
        safeArea: 34,
      );

      expect(
        tester
            .getBottomLeft(
              find.widgetWithText(FluxerButton, testL10n.pollCreatePost),
            )
            .dy,
        812 - bottom,
      );
    });
  }

  testWidgets('add answer lines up with the answers on a phone', (
    WidgetTester tester,
  ) async {
    await open(tester, touch: true, size: const Size(375, 812));
    final Rect field = tester.getRect(find.byType(FluxerInput).last);
    final Rect button = tester.getRect(find.byType(PollAddAnswerButton));
    expect(button.left, field.left);
    expect(button.right, field.right);
    expect(button.height, greaterThanOrEqualTo(44));

    await tester.tap(find.text(testL10n.pollCreateAddAnswer));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.pollCreateAnswerHint(3)), findsOneWidget);
    expect(
      tester
          .widget<EditableText>(find.byType(EditableText).last)
          .focusNode
          .hasFocus,
      isTrue,
    );
  });

  testWidgets('adds and removes answers', (WidgetTester tester) async {
    await open(tester, touch: false, size: const Size(1100, 900));

    await tester.tap(find.text(testL10n.pollCreateAddAnswer));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.pollCreateAnswerHint(3)), findsOneWidget);

    for (int i = 0; i < 2; i++) {
      await tester.tap(
        find.bySemanticsLabel(testL10n.pollCreateRemoveAnswer(1)),
      );
      await tester.pumpAndSettle();
    }
    expect(find.text(testL10n.pollCreateAnswerHint(1)), findsOneWidget);
    expect(find.text(testL10n.pollCreateAnswerHint(2)), findsNothing);
    expect(
      find.bySemanticsLabel(testL10n.pollCreateRemoveAnswer(1)),
      findsNothing,
    );
  });

  testWidgets('scrolls the form above pinned buttons in a short window', (
    WidgetTester tester,
  ) async {
    await open(tester, touch: false, size: const Size(1100, 640));
    for (int i = 0; i < 5; i++) {
      await tester.ensureVisible(find.text(testL10n.pollCreateAddAnswer));
      await tester.pumpAndSettle();
      await tester.tap(find.text(testL10n.pollCreateAddAnswer));
      await tester.pumpAndSettle();
    }

    final Rect dialog = tester.getRect(find.byType(Dialog));
    expect(dialog.bottom, lessThanOrEqualTo(640));
    for (final String label in <String>[
      testL10n.pollCreatePost,
      testL10n.cancel,
    ]) {
      final Rect button = tester.getRect(
        find.widgetWithText(FluxerButton, label),
      );
      expect(button.bottom, lessThanOrEqualTo(dialog.bottom));
    }
    final Finder scroll = find.descendant(
      of: find.byType(Dialog),
      matching: find.byType(Scrollable),
    );
    final ScrollPosition position = tester
        .state<ScrollableState>(scroll.first)
        .position;
    expect(position.maxScrollExtent, greaterThan(0));

    await tester.drag(scroll.first, const Offset(0, -2000));
    await tester.pumpAndSettle();
    expect(
      find.text(testL10n.pollCreateSettingsFixed).hitTestable(),
      findsOneWidget,
    );

    await tester.tap(find.text(testL10n.pollCreatePost));
    await tester.pumpAndSettle();
    expect(position.pixels, 0);
    expect(
      find.text(testL10n.pollCreateQuestionRequired).hitTestable(),
      findsOneWidget,
    );
  });

  testWidgets('a direct message only offers public votes', (
    WidgetTester tester,
  ) async {
    await open(
      tester,
      touch: false,
      size: const Size(1100, 900),
      canBeAnonymous: false,
    );

    expect(find.text(testL10n.pollCreateVotesLabel), findsNothing);
    expect(find.text(testL10n.pollCreateVotesAnonymous), findsNothing);
    expect(find.text(testL10n.pollPrivacyPublic), findsOneWidget);
    expect(find.text(testL10n.pollCreateResultsSummaryAlways), findsOneWidget);
  });

  for (final (String name, bool moderators, String line)
      in <(String, bool, String)>[
        ('anonymous to everyone', false, testL10n.pollPrivacyAnonymous),
        ('visible to moderators', true, testL10n.pollPrivacyModerators),
      ]) {
    testWidgets('an anonymous poll here is $name', (WidgetTester tester) async {
      await open(
        tester,
        touch: false,
        size: const Size(1100, 900),
        channel: (
          groupDm: false,
          smallGroup: false,
          moderatorsSeeVotes: moderators,
          canSeeAnonymousVotes: false,
        ),
      );
      expect(find.text(testL10n.pollPrivacyPublic), findsOneWidget);

      await tester.tap(find.text(testL10n.pollCreateVotesAnonymous));
      await tester.pumpAndSettle();
      expect(find.text(line), findsOneWidget);
      expect(
        find.text(testL10n.pollCreateResultsSummaryAfterEnd),
        findsOneWidget,
      );
    });
  }

  testWidgets('more options set when results show and multiple answers', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await open(tester, touch: false, size: const Size(1100, 900));
    expect(
      find.bySemanticsLabel(testL10n.pollCreateAllowMultiple),
      findsNothing,
    );

    await tester.tap(find.text(testL10n.pollCreateMoreOptions));
    await tester.pumpAndSettle();
    await tester.ensureVisible(
      find.text(testL10n.pollCreateResultsAfterVoting),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(testL10n.pollCreateResultsAfterVoting));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(testL10n.pollCreateAllowMultiple));
    await tester.pumpAndSettle();
    await tester.tap(find.text(testL10n.pollCreateAllowMultiple));
    await tester.pumpAndSettle();
    expect(
      find.text(
        testL10n.pollCreateSummaryWithMultiple(
          testL10n.pollCreateResultsSummaryAfterVoting,
        ),
      ),
      findsOneWidget,
    );

    await tester.enterText(find.byType(EditableText).at(0), 'Lunch?');
    await tester.enterText(find.byType(EditableText).at(1), 'Pizza');
    await tester.tap(find.text(testL10n.pollCreatePost));
    await tester.pumpAndSettle();
    final PollCreateRequest poll = _FakeChat.sent.single.$2;
    expect(poll.allowMultiselect, isTrue);
    expect(poll.anonymousVoting, isFalse);
    expect(poll.resultsVisibility, PollResultsVisibilityInput.afterVoting);
    handle.dispose();
  });

  for (final (String name, bool touch, Size size) in <(String, bool, Size)>[
    ('desktop', false, const Size(1100, 900)),
    ('phone', true, const Size(375, 812)),
  ]) {
    testWidgets('offers an emoji button for the question on $name', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await open(tester, touch: touch, size: size);

      final Finder button = find.bySemanticsLabel(
        testL10n.pollCreateAddEmojiToQuestion,
      );
      expect(button, findsOneWidget);
      expect(
        tester.getSemantics(button),
        isSemantics(
          label: testL10n.pollCreateAddEmojiToQuestion,
          isButton: true,
          hasTapAction: true,
        ),
      );
      expect(
        tester.getSize(button).height,
        greaterThanOrEqualTo(touch ? 44 : 32),
      );
      semantics.dispose();
    });
  }
}
