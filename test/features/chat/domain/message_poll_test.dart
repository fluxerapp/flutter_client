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

  MessagePollResponse sdkPoll({
    required Map<String, Object?> results,
    int visibility = 2,
    bool moderators = false,
  }) => MessagePollResponse.fromJson(<String, Object?>{
    'question': <String, Object?>{'text': 'Lunch?'},
    'answers': <Object?>[
      <String, Object?>{
        'answer_id': 1,
        'poll_media': <String, Object?>{'text': 'Pizza'},
      },
      <String, Object?>{
        'answer_id': 2,
        'poll_media': <String, Object?>{'text': 'Sushi'},
      },
    ],
    'expiry': '2099-01-01T00:00:00.000Z',
    'allow_multiselect': false,
    'anonymous_voting': true,
    'moderators_see_votes': moderators,
    'results_visibility': visibility,
    'layout_type': 1,
    'results': results,
  });

  test('hidden counts keep only the total and your own answers', () {
    final MessagePoll poll = MessagePoll.fromSdk(
      sdkPoll(
        moderators: true,
        results: <String, Object?>{
          'is_finalized': false,
          'total_votes': 6,
          'me_answer_ids': <Object?>[2],
        },
      ),
    );

    expect(poll.moderatorsSeeVotes, isTrue);
    expect(poll.resultsVisibility, PollResultsVisibility.afterEnd);
    expect(poll.countsHidden, isTrue);
    expect(poll.totalVotes, 6);
    expect(poll.answeredVotes, 0);
    expect(poll.votedAnswerIds, <int>[2]);
    expect(poll.countsVisibleAt(DateTime.utc(2026)), isFalse);
    expect(MessagePoll.tryDecode(poll.encode()), poll);
  });

  test('a broadcast with hidden counts keeps your answers and seen counts', () {
    final MessagePoll mine = MessagePoll.fromSdk(
      sdkPoll(
        results: <String, Object?>{
          'is_finalized': false,
          'total_votes': 3,
          'me_answer_ids': <Object?>[1],
        },
      ),
    );
    final MessagePoll broadcast = MessagePoll.fromSdk(
      sdkPoll(
        results: <String, Object?>{'is_finalized': false, 'total_votes': 5},
      ),
    );
    expect(broadcast.ownVotesKnown, isFalse);
    expect(broadcast.needsStoredResults, isTrue);

    final MessagePoll merged = mine.mergeUpdate(broadcast);
    expect(merged.totalVotes, 5);
    expect(merged.votedAnswerIds, <int>[1]);
    expect(merged.countsHidden, isTrue);

    final MessagePoll seen = testPoll(
      results: PollResultsVisibility.afterVoting,
      counts: const <int, PollAnswerCount>{
        1: PollAnswerCount(count: 3, voted: true),
      },
    );
    expect(seen.mergeUpdate(broadcast).countFor(1).count, 3);
    expect(seen.mergeUpdate(broadcast).countsHidden, isFalse);
  });

  test('counts appear once the viewer may see them', () {
    final MessagePoll hidden = testPoll(
      results: PollResultsVisibility.afterVoting,
      countsHidden: true,
      counts: const <int, PollAnswerCount>{
        MessagePoll.unknownAnswerId: PollAnswerCount(count: 2),
        1: PollAnswerCount(count: 0, voted: true),
      },
    );
    final MessagePoll shown = hidden.mergeUpdate(
      MessagePoll.fromSdk(
        sdkPoll(
          visibility: 1,
          results: <String, Object?>{
            'is_finalized': false,
            'total_votes': 2,
            'answer_counts': <Object?>[
              <String, Object?>{'id': 1, 'count': 2, 'me_voted': true},
            ],
          },
        ),
      ),
    );

    expect(shown.countsHidden, isFalse);
    expect(shown.countFor(1).count, 2);
    expect(shown.countsVisibleAt(DateTime.utc(2026)), isTrue);
  });

  test('how your own vote comes back depends on the poll', () {
    expect(testPoll().ownVoteEcho, PollVoteEcho.voters);
    expect(testPoll(anonymous: true).ownVoteEcho, PollVoteEcho.answers);
    expect(
      testPoll(results: PollResultsVisibility.afterVoting).ownVoteEcho,
      PollVoteEcho.answerlessShown,
    );
    expect(
      testPoll(
        results: PollResultsVisibility.afterEnd,
        countsHidden: true,
      ).ownVoteEcho,
      PollVoteEcho.answerlessHidden,
    );

    final MessagePoll shown = testPoll(
      results: PollResultsVisibility.afterVoting,
    ).withCurrentUserVotes(<int>[2]);
    expect(shown.countFor(2), const PollAnswerCount(count: 1, voted: true));

    final MessagePoll hidden = testPoll(
      results: PollResultsVisibility.afterEnd,
      countsHidden: true,
    ).withCurrentUserVotes(<int>[2]);
    expect(hidden.countFor(2).count, 0);
    expect(hidden.votedAnswerIds, <int>[2]);
  });

  test('answerless votes only move the total', () {
    final MessagePoll poll = testPoll(
      counts: const <int, PollAnswerCount>{1: PollAnswerCount(count: 2)},
    ).withAnswerlessVotes(added: 3, removed: 1);

    expect(poll.totalVotes, 4);
    expect(poll.answeredVotes, 2);
    expect(poll.withAnswerlessVotes(added: 0, removed: 9).totalVotes, 2);
  });

  test('a missing results visibility counts as always', () {
    final Map<String, Object?> json = testPoll().toJson()
      ..remove('results_visibility');
    expect(
      MessagePoll.fromJson(json).resultsVisibility,
      PollResultsVisibility.always,
    );
  });
}
