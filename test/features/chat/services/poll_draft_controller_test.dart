import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/data/message_repository.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/services/poll_draft_controller.dart';
import 'package:fluxer_dart/export.dart';

PollDraftController _draft({
  int answers = 10,
  int hours = 768,
  bool canBeAnonymous = true,
}) {
  final PollDraftController draft = PollDraftController(
    canBeAnonymous: canBeAnonymous,
    limits: (
      questionLength: 300,
      answers: answers,
      answerLength: 55,
      durationHours: hours,
    ),
  );
  addTearDown(draft.dispose);
  return draft;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('an empty draft reports what is missing and clears it on typing', () {
    final PollDraftController draft = _draft();

    expect(draft.buildRequest(), isNull);
    expect(draft.questionMissing, isTrue);
    expect(draft.answersMissing, isTrue);

    draft.question.text = 'Q';
    draft.answers.first.text.text = 'A';
    expect(draft.questionMissing, isFalse);
    expect(draft.answersMissing, isFalse);
  });

  test('builds the request body without blank answers', () {
    final PollDraftController draft = _draft()
      ..addAnswer()
      ..setAllowMultiselect(value: true)
      ..setDuration(72);
    draft.question.text = '  Lunch?  ';
    draft.answers[0].text.text = ' Pizza ';
    draft.answers[2].text.text = 'Sushi';
    draft
      ..setEmoji(draft.answers[0], const PollEmoji(name: '🍕'))
      ..setEmoji(
        draft.answers[2],
        const PollEmoji(id: '9', name: 'sushi', animated: true),
      );
    final PollCreateRequest request = draft.buildRequest()!;

    expect(buildMessageCreateBody(content: '', poll: request), <String, Object>{
      'poll': <String, Object>{
        'question': <String, Object>{'text': 'Lunch?'},
        'answers': <Object>[
          <String, Object>{
            'poll_media': <String, Object>{
              'text': 'Pizza',
              'emoji': <String, Object>{'name': '🍕'},
            },
          },
          <String, Object>{
            'poll_media': <String, Object>{
              'text': 'Sushi',
              'emoji': <String, Object>{
                'id': '9',
                'name': 'sushi',
                'animated': true,
              },
            },
          },
        ],
        'duration': 72,
        'allow_multiselect': true,
        'anonymous_voting': false,
        'results_visibility': 0,
        'layout_type': 1,
      },
    });

    final MessagePoll optimistic = MessagePoll.fromRequest(
      request,
      createdAt: DateTime.utc(2026),
    );
    expect(optimistic.answers.map((PollAnswer a) => a.id), <int>[1, 2]);
    expect(optimistic.answers.first.emoji?.name, '🍕');
    expect(optimistic.expiry, DateTime.utc(2026, 1, 4));
  });

  test('anonymous polls hide the results until the end by default', () {
    final PollDraftController draft = _draft();
    expect(draft.resultsVisibility, PollResultsVisibilityInput.always);

    draft.setAnonymousVoting(value: true);
    expect(draft.resultsVisibility, PollResultsVisibilityInput.afterEnd);

    draft
      ..setResultsVisibility(PollResultsVisibilityInput.afterVoting)
      ..setAnonymousVoting(value: false);
    expect(draft.resultsVisibility, PollResultsVisibilityInput.afterVoting);

    draft.question.text = 'Lunch?';
    draft.answers.first.text.text = 'Pizza';
    final PollCreateRequest request = draft.buildRequest()!;
    expect(request.anonymousVoting, isFalse);
    expect(request.resultsVisibility, PollResultsVisibilityInput.afterVoting);
    expect(
      MessagePoll.fromRequest(
        request,
        createdAt: DateTime.utc(2026),
      ).resultsVisibility,
      PollResultsVisibility.afterVoting,
    );
  });

  test('a channel that cannot hold anonymous polls never sends one', () {
    final PollDraftController draft = _draft(canBeAnonymous: false)
      ..setAnonymousVoting(value: true);
    draft.question.text = 'Lunch?';
    draft.answers.first.text.text = 'Pizza';

    expect(draft.anonymousVoting, isFalse);
    expect(draft.resultsVisibility, PollResultsVisibilityInput.always);
    expect(draft.buildRequest()!.anonymousVoting, isFalse);
  });

  test('the optimistic poll copies the channel moderator setting', () {
    final PollDraftController draft = _draft()..setAnonymousVoting(value: true);
    draft.question.text = 'Lunch?';
    draft.answers.first.text.text = 'Pizza';
    final PollCreateRequest request = draft.buildRequest()!;

    final MessagePoll poll = MessagePoll.fromRequest(
      request,
      createdAt: DateTime.utc(2026),
      moderatorsSeeVotes: true,
    );
    expect(poll.moderatorsSeeVotes, isTrue);
    expect(poll.resultsVisibility, PollResultsVisibility.afterEnd);
  });

  test('respects the instance limits', () {
    final PollDraftController draft = _draft(answers: 3, hours: 8);

    expect(draft.durationOptions, <int>[1, 4, 8]);
    expect(draft.durationHours, 8);
    expect(draft.addAnswer(), isNotNull);
    expect(draft.addAnswer(), isNull);
  });

  test('inserts question emojis at the cursor within the limit', () {
    final PollDraftController draft = _draft();
    draft.question.value = const TextEditingValue(
      text: 'Lunch?',
      selection: TextSelection.collapsed(offset: 5),
    );

    draft
      ..insertQuestionEmoji(const PollEmoji(name: '🍕'))
      ..insertQuestionEmoji(
        const PollEmoji(id: '123', name: 'blob', animated: true),
      );

    expect(draft.question.text, 'Lunch🍕<a:blob:123>?');
    expect(
      draft.question.selection,
      const TextSelection.collapsed(offset: 'Lunch🍕<a:blob:123>'.length),
    );

    draft.question.text = 'x' * 299;
    draft.insertQuestionEmoji(const PollEmoji(id: '1', name: 'wave'));
    expect(draft.question.text, 'x' * 299);
  });

  testWidgets('keeps at least one answer', (WidgetTester tester) async {
    final PollDraftController draft = _draft();
    draft
      ..removeAnswer(draft.answers.first)
      ..removeAnswer(draft.answers.first);
    await tester.pump();

    expect(draft.answers, hasLength(1));
    expect(draft.canRemoveAnswer, isFalse);
  });
}
