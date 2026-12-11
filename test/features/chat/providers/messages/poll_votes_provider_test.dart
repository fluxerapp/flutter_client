import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/data/message_repository.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/messages/poll_votes_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_provider.dart';

import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/poll_fixtures.dart';

class _FakeRepository extends Fake implements MessageRepository {
  final List<List<int>> requests = <List<int>>[];
  final List<Completer<void>> responses = <Completer<void>>[];

  @override
  Future<void> setPollVotes({
    required String channelId,
    required String messageId,
    required List<int> answerIds,
  }) {
    requests.add(answerIds);
    final Completer<void> response = Completer<void>();
    responses.add(response);
    return response.future;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FluxerDatabase db;
  late _FakeRepository repository;
  late ProviderContainer container;
  late List<MessagePoll> emitted;

  Future<MessagePoll> stored() async => MessagePoll.tryDecode(
    (await db.messageDao.getMessage(kPollChannelId, kPollMessageId))!.pollJson,
  )!;

  Future<void> vote(MessagePoll poll, List<int> answerIds) => container
      .read(pollVotesProvider)
      .setVotes(
        channelId: kPollChannelId,
        messageId: kPollMessageId,
        poll: poll,
        answerIds: answerIds,
      );

  Future<void> seed(MessagePoll poll) =>
      db.messageDao.upsertMessage(testPollMessage(poll).toCompanion());

  setUp(() {
    db = openTestDatabase();
    repository = _FakeRepository();
    container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(db),
        messageRepositoryProvider.overrideWithValue(repository),
      ],
    );
    addTearDown(container.dispose);
    emitted = <MessagePoll>[];
    final StreamSubscription<MessageRealtimeEvent> subscription = container
        .read(messageRealtimeBusProvider)
        .stream
        .listen((MessageRealtimeEvent event) {
          if (event is MessagePollChanged) {
            emitted.add(event.poll);
          }
        });
    addTearDown(subscription.cancel);
  });

  test('shows the vote before the server answers', () async {
    await seed(testPoll());
    final Future<void> voting = vote(testPoll(), <int>[2]);
    await pumpEventQueue();

    expect(emitted.first.votedAnswerIds, <int>[2]);
    expect((await stored()).countFor(2).count, 1);
    expect(repository.requests, <List<int>>[
      <int>[2],
    ]);

    repository.responses.single.complete();
    await voting;
    expect((await stored()).votedAnswerIds, <int>[2]);
    expect((await stored()).countFor(2).count, 1);
  });

  test('a rejected vote goes back to the last accepted one', () async {
    final MessagePoll poll = testPoll(
      counts: const <int, PollAnswerCount>{
        1: PollAnswerCount(count: 3, voted: true),
      },
    );
    await seed(poll);
    final Future<void> voting = vote(poll, <int>[2]);
    await pumpEventQueue();
    repository.responses.single.completeError(
      DioException(requestOptions: RequestOptions()),
    );
    await voting;

    expect(await stored(), poll);
    await pumpEventQueue();
    expect(emitted.last, poll);
  });

  test('votes are sent one at a time and the last one wins', () async {
    await seed(testPoll());
    final Future<void> first = vote(testPoll(), <int>[1]);
    await pumpEventQueue();
    final Future<void> second = vote(await stored(), <int>[3]);
    await pumpEventQueue();
    expect(repository.requests, hasLength(1));

    repository.responses.first.completeError(
      DioException(requestOptions: RequestOptions()),
    );
    await first;
    await pumpEventQueue();
    expect((await stored()).votedAnswerIds, <int>[3]);

    repository.responses.last.complete();
    await second;
    expect((await stored()).votedAnswerIds, <int>[3]);
    expect((await stored()).totalVotes, 1);
  });

  test('a server echo waits until the own vote is settled', () async {
    final MessagePoll poll = testPoll(anonymous: true);
    await seed(poll);
    final Future<void> voting = vote(poll, <int>[1]);
    await pumpEventQueue();
    await container
        .read(pollVotesProvider)
        .handleOwnVotes(
          channelId: kPollChannelId,
          messageId: kPollMessageId,
          answerIds: <int>[2],
        );
    expect((await stored()).votedAnswerIds, <int>[1]);

    repository.responses.single.complete();
    await voting;
    expect((await stored()).votedAnswerIds, <int>[2]);
  });

  test('an accepted vote stays when it cannot be stored', () async {
    await seed(testPoll());
    await db.close();
    final Future<void> voting = vote(testPoll(), <int>[2]);
    await pumpEventQueue();
    repository.responses.single.complete();
    await voting;
    await pumpEventQueue();

    expect(emitted.last.votedAnswerIds, <int>[2]);
  });

  test('a waiting vote is dropped when the account changes', () async {
    container.read(currentUserIdProvider.notifier).set('me');
    await seed(testPoll());
    final Future<void> first = vote(testPoll(), <int>[1]);
    final Future<void> second = vote(testPoll(), <int>[2]);
    await pumpEventQueue();
    expect(repository.requests, hasLength(1));

    container.read(currentUserIdProvider.notifier).set('other');
    repository.responses.single.complete();
    await Future.wait(<Future<void>>[first, second]);
    expect(repository.requests, hasLength(1));
  });

  test('voting for the same answer again sends nothing', () async {
    final MessagePoll poll = testPoll(
      counts: const <int, PollAnswerCount>{
        1: PollAnswerCount(count: 1, voted: true),
      },
    );
    await seed(poll);
    await vote(poll, <int>[1]);

    expect(repository.requests, isEmpty);
  });
}
