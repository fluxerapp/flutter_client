import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/domain/poll_result.dart';
import 'package:fluxer_dart/export.dart';

import '../../../helpers/poll_fixtures.dart';

PollVoteDelta _delta(int id, {bool add = true, bool self = false}) =>
    PollVoteDelta(answerId: id, isAdd: add, isCurrentUser: self);

void main() {
  test('survives storage with emoji, counts and own votes', () {
    final MessagePoll poll = MessagePoll(
      question: 'Q',
      answers: const <PollAnswer>[
        PollAnswer(
          id: 1,
          text: 'A',
          emoji: PollEmoji(id: '9', name: 'blob', animated: true),
        ),
        PollAnswer(
          id: 2,
          text: 'B',
          emoji: PollEmoji(name: '🍕'),
        ),
      ],
      expiry: DateTime.utc(2030),
      allowMultiselect: true,
      anonymousVoting: true,
      counts: const <int, PollAnswerCount>{
        2: PollAnswerCount(count: 4, voted: true),
      },
    );

    expect(MessagePoll.tryDecode(poll.encode()), poll);
    expect(MessagePoll.tryDecode('{broken'), isNull);
    expect(MessagePoll.tryDecode(null), isNull);
  });

  test('own votes are idempotent while other votes always count', () {
    final MessagePoll voted = testPoll().applyVotes(<PollVoteDelta>[
      _delta(1, self: true),
      _delta(1, self: true),
      _delta(1),
      _delta(1),
    ]);

    expect(voted.countFor(1).count, 3);
    expect(voted.votedAnswerIds, <int>[1]);

    final MessagePoll removed = voted.applyVotes(<PollVoteDelta>[
      _delta(1, add: false, self: true),
      _delta(1, add: false, self: true),
    ]);
    expect(removed.countFor(1).count, 2);
    expect(removed.votedAnswerIds, isEmpty);
  });

  test('counts never go below zero', () {
    final MessagePoll poll = testPoll().applyVotes(<PollVoteDelta>[
      _delta(2, add: false),
    ]);

    expect(poll.totalVotes, 0);
    expect(poll.counts, isEmpty);
  });

  test('switching a public vote moves the count', () {
    final MessagePoll poll = testPoll(
      counts: const <int, PollAnswerCount>{
        1: PollAnswerCount(count: 2, voted: true),
      },
    ).withCurrentUserVotes(<int>[3]);

    expect(poll.countFor(1).count, 1);
    expect(poll.countFor(3).count, 1);
    expect(poll.votedAnswerIds, <int>[3]);
  });

  test('an anonymous vote waits for the server to raise the count', () {
    final MessagePoll mine = testPoll(
      anonymous: true,
    ).withCurrentUserVotes(<int>[2]);
    expect(mine.countFor(2).count, 0);
    expect(mine.votedAnswerIds, <int>[2]);

    final MessagePoll counted = mine.applyVotes(<PollVoteDelta>[_delta(2)]);
    expect(counted.countFor(2).count, 1);
    expect(counted.votedAnswerIds, <int>[2]);
  });

  test('a broadcast update keeps own votes and never reopens a poll', () {
    final MessagePoll current = testPoll(
      finalized: true,
      counts: const <int, PollAnswerCount>{
        1: PollAnswerCount(count: 1, voted: true),
      },
    );
    final MessagePoll merged = current.mergeUpdate(
      MessagePoll.fromSdk(
        MessagePollResponse.fromJson(<String, Object?>{
          'question': <String, Object?>{'text': 'Lunch?'},
          'answers': <Object?>[
            <String, Object?>{
              'answer_id': 1,
              'poll_media': <String, Object?>{'text': 'Pizza'},
            },
          ],
          'expiry': '2026-12-11T10:00:00.000Z',
          'allow_multiselect': false,
          'anonymous_voting': false,
          'layout_type': 1,
          'results': <String, Object?>{
            'is_finalized': false,
            'answer_counts': <Object?>[
              <String, Object?>{'id': 1, 'count': 7},
            ],
          },
        }),
      ),
    );

    expect(merged.isFinalized, isTrue);
    expect(merged.countFor(1).count, 7);
    expect(merged.votedAnswerIds, <int>[1]);
  });

  test('an update without results keeps the known counts', () {
    final MessagePoll current = testPoll(
      counts: const <int, PollAnswerCount>{2: PollAnswerCount(count: 5)},
    );
    final MessagePoll merged = current.mergeUpdate(
      MessagePoll(
        question: current.question,
        answers: current.answers,
        expiry: DateTime.utc(2026),
        hasResults: false,
      ),
    );

    expect(merged.countFor(2).count, 5);
    expect(merged.expiry, DateTime.utc(2026));
  });

  test('reads the winner and the tie from a result embed', () {
    Embed embed(Map<String, String> fields) => Embed.fromJson(<String, dynamic>{
      'type': 'poll_result',
      'fields': <Map<String, dynamic>>[
        for (final MapEntry<String, String> field in fields.entries)
          <String, dynamic>{'name': field.key, 'value': field.value},
      ],
    });

    final PollResult won = PollResult.fromEmbeds(<Embed>[
      Embed.fromJson(
        embed(<String, String>{
          'poll_question_text': 'Lunch?',
          'victor_answer_votes': '3',
          'total_votes': '4',
          'victor_answer_id': '2',
          'victor_answer_text': 'Sushi',
          'victor_answer_emoji_name': '🍣',
        }).toJson(),
      ),
    ])!;
    expect(won.question, 'Lunch?');
    expect(won.winner?.text, 'Sushi');
    expect(won.winner?.emoji?.id, isNull);
    expect(won.winnerPercent, 75);

    final PollResult tied = PollResult.fromEmbeds(<Embed>[
      embed(<String, String>{'victor_answer_votes': '2', 'total_votes': '4'}),
    ])!;
    expect(tied.winner, isNull);
    expect(tied.winnerPercent, 50);
    expect(PollResult.fromEmbeds(const <Embed>[]), isNull);
  });

  test('a poll message cannot be edited', () {
    expect(testPollMessage(testPoll()).hasEditableContent, isFalse);
  });
}
