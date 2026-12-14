import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/poll_fixtures.dart';

void main() {
  late FluxerDatabase db;
  late List<MessagePoll> changes;
  late List<List<int>> ownVotes;
  late List<int> answerless;
  late GatewayEventHandler handler;

  Future<void> seed(MessagePoll poll) =>
      db.messageDao.upsertMessage(testPollMessage(poll).toCompanion());

  Future<MessagePoll?> stored() async => MessagePoll.tryDecode(
    (await db.messageDao.getMessage(kPollChannelId, kPollMessageId))?.pollJson,
  );

  setUp(() {
    db = openTestDatabase();
    changes = <MessagePoll>[];
    ownVotes = <List<int>>[];
    answerless = <int>[];
    handler = GatewayEventHandler(
      database: db,
      currentUserId: 'me',
      onMessagePollChange: (_, _, MessagePoll poll) => changes.add(poll),
      onPollOwnVotes: (_, _, List<int> ids) => ownVotes.add(ids),
      onPollAnswerlessVotes: (_, _, {required int change}) =>
          answerless.add(change),
    );
  });

  test('stores and announces public votes', () async {
    await seed(testPoll());

    await handler.handle(
      const MessagePollVoteAddEvent(
        channelId: kPollChannelId,
        messageId: kPollMessageId,
        vote: GatewayPollVote(answerId: 1, userId: 'me'),
      ),
    );
    await handler.handle(
      const MessagePollVoteAddManyEvent(
        channelId: kPollChannelId,
        messageId: kPollMessageId,
        votes: <GatewayPollVote>[
          GatewayPollVote(answerId: 1, userId: 'a'),
          GatewayPollVote(answerId: 2, userId: 'b'),
        ],
      ),
    );
    await handler.handle(
      const MessagePollVoteRemoveEvent(
        channelId: kPollChannelId,
        messageId: kPollMessageId,
        vote: GatewayPollVote(answerId: 2, userId: 'b'),
      ),
    );
    await pumpEventQueue();

    final MessagePoll poll = (await stored())!;
    expect(poll.countFor(1).count, 2);
    expect(poll.countFor(2).count, 0);
    expect(poll.votedAnswerIds, <int>[1]);
    expect(changes, hasLength(3));
    expect(changes.last, poll);
  });

  test(
    'an anonymous vote raises the count without marking it as mine',
    () async {
      await seed(testPoll(anonymous: true));

      await handler.handle(
        const MessagePollVoteAddEvent(
          channelId: kPollChannelId,
          messageId: kPollMessageId,
          vote: GatewayPollVote(answerId: 3),
        ),
      );
      await pumpEventQueue();

      expect((await stored())!.countFor(3).count, 1);
      expect((await stored())!.votedAnswerIds, isEmpty);
    },
  );

  test('votes without an answer are handed over as a count', () async {
    final MessagePoll poll = testPoll(
      anonymous: true,
      counts: const <int, PollAnswerCount>{1: PollAnswerCount(count: 2)},
    );
    await seed(poll);

    await handler.handle(
      const MessagePollVoteAddEvent(
        channelId: kPollChannelId,
        messageId: kPollMessageId,
        vote: GatewayPollVote(),
      ),
    );
    await handler.handle(
      const MessagePollVoteRemoveManyEvent(
        channelId: kPollChannelId,
        messageId: kPollMessageId,
        votes: <GatewayPollVote>[GatewayPollVote(), GatewayPollVote()],
      ),
    );
    await pumpEventQueue();

    expect(await stored(), poll);
    expect(changes, isEmpty);
    expect(answerless, <int>[1, -2]);
  });

  test('own votes are handed over instead of written directly', () async {
    await seed(testPoll(anonymous: true));

    await handler.handle(
      const MessagePollOwnVotesUpdateEvent(
        channelId: kPollChannelId,
        messageId: kPollMessageId,
        answerIds: <int>[2],
      ),
    );
    await pumpEventQueue();

    expect(ownVotes, <List<int>>[
      <int>[2],
    ]);
    expect(changes, isEmpty);
  });

  test('votes on an unknown message are ignored', () async {
    await handler.handle(
      const MessagePollVoteAddEvent(
        channelId: kPollChannelId,
        messageId: '404',
        vote: GatewayPollVote(answerId: 1, userId: 'a'),
      ),
    );
    await pumpEventQueue();

    expect(changes, isEmpty);
  });

  test('the final message update keeps own votes', () async {
    await seed(
      testPoll(
        counts: const <int, PollAnswerCount>{
          1: PollAnswerCount(count: 1, voted: true),
        },
      ),
    );

    await handler.handle(
      MessageUpdateEvent(
        message: MessageResponseSchema.fromJson(<String, Object?>{
          'id': kPollMessageId,
          'channel_id': kPollChannelId,
          'author': <String, Object?>{
            'id': '300',
            'username': 'author',
            'discriminator': '0001',
            'flags': 0,
          },
          'type': 0,
          'flags': 0,
          'content': '',
          'timestamp': '2026-12-11T00:00:00.000Z',
          'pinned': false,
          'mention_everyone': false,
          'mentions': <Object?>[],
          'mention_roles': <Object?>[],
          'poll': <String, Object?>{
            'question': <String, Object?>{'text': 'Lunch?'},
            'answers': <Object?>[
              <String, Object?>{
                'answer_id': 1,
                'poll_media': <String, Object?>{'text': 'Pizza'},
              },
            ],
            'expiry': '2026-12-11T01:00:00.000Z',
            'allow_multiselect': false,
            'anonymous_voting': false,
            'layout_type': 1,
            'results': <String, Object?>{
              'is_finalized': true,
              'answer_counts': <Object?>[
                <String, Object?>{'id': 1, 'count': 4},
              ],
            },
          },
        }),
      ),
    );
    await pumpEventQueue();

    final MessagePoll poll = (await stored())!;
    expect(poll.isFinalized, isTrue);
    expect(poll.countFor(1).count, 4);
    expect(poll.votedAnswerIds, <int>[1]);
    expect(changes.single, poll);
  });
}
