import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/android/conversation/history.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;

  const String tag = 'channel:1';
  const Map<String, String> payload = <String, String>{
    'channel_id': '1',
    'target_user_id': 'user-9',
    'guild_id': '99',
  };

  PushConversationLine line(String id, {String body = 'hi'}) {
    return PushConversationLine(
      messageId: id,
      senderName: 'Alice',
      senderKey: 'alice',
      body: body,
      timestampMs: int.parse(id),
    );
  }

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('fluxer_push_hist_');
    AndroidPushConversationHistoryStore.testRoot = tempDir;
    await AndroidPushConversationHistoryStore.clearAll();
  });

  tearDown(() async {
    AndroidPushConversationHistoryStore.testRoot = null;
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('append and replace by message id', () async {
    final PushConversationState first =
        (await AndroidPushConversationHistoryStore.appendLine(
          conversationTag: tag,
          line: line('10', body: 'one'),
          payload: payload,
        )).state;
    expect(first.lines, hasLength(1));
    expect(first.lines.single.body, 'one');
    expect(first.payload['target_user_id'], 'user-9');

    final PushConversationState second =
        (await AndroidPushConversationHistoryStore.appendLine(
          conversationTag: tag,
          line: line('10', body: 'updated'),
          payload: payload,
        )).state;
    expect(second.lines, hasLength(1));
    expect(second.lines.single.body, 'updated');
  });

  group('sound cooldown', () {
    const int cooldownMs = 300000;

    Future<({PushConversationState state, bool alert})> append(
      String id,
      int nowMs,
    ) {
      return AndroidPushConversationHistoryStore.appendLine(
        conversationTag: tag,
        line: line(id),
        payload: payload,
        soundCooldownMs: cooldownMs,
        nowMs: nowMs,
      );
    }

    test('alerts once and stays quiet inside the window', () async {
      final first = await append('10', 1000);
      expect(first.alert, isTrue);
      expect(first.state.lastSoundAtMs, 1000);

      final second = await append('11', 2000);
      expect(second.alert, isFalse);
      expect(second.state.lastSoundAtMs, 1000);

      final third = await append('12', 1000 + cooldownMs);
      expect(third.alert, isTrue);
      expect(third.state.lastSoundAtMs, 1000 + cooldownMs);
    });

    test('persists the last sound across reads', () async {
      await append('10', 1000);
      final PushConversationState? stored =
          await AndroidPushConversationHistoryStore.readState(tag);
      expect(stored?.lastSoundAtMs, 1000);
    });

    test('always alerts when the cooldown is off', () async {
      for (var i = 10; i < 13; i++) {
        final result = await AndroidPushConversationHistoryStore.appendLine(
          conversationTag: tag,
          line: line(i.toString()),
          payload: payload,
          nowMs: i,
        );
        expect(result.alert, isTrue);
      }
    });

    test('a partial ack resets the cooldown', () async {
      await append('10', 1000);
      await append('11', 2000);
      final PushConversationState? trimmed =
          await AndroidPushConversationHistoryStore.trimAck(
            conversationTag: tag,
            upToMessageId: '10',
          );
      expect(trimmed?.lastSoundAtMs, isNull);
      expect((await append('12', 3000)).alert, isTrue);
    });

    test('an ack that covers nothing keeps the cooldown', () async {
      await append('10', 1000);
      await append('11', 2000);
      final PushConversationState? trimmed =
          await AndroidPushConversationHistoryStore.trimAck(
            conversationTag: tag,
            upToMessageId: '9',
          );
      expect(trimmed?.lastSoundAtMs, 1000);
      expect((await append('12', 3000)).alert, isFalse);
    });

    test('a full ack resets the cooldown', () async {
      await append('10', 1000);
      await AndroidPushConversationHistoryStore.trimAck(conversationTag: tag);
      expect((await append('11', 2000)).alert, isTrue);
    });

    test('a dismissed conversation alerts again', () async {
      await append('10', 1000);
      await AndroidPushConversationHistoryStore.retainConversations(<String>{});
      expect((await append('11', 2000)).alert, isTrue);
    });

    test('removing a line keeps the cooldown', () async {
      await append('10', 1000);
      await append('11', 2000);
      await AndroidPushConversationHistoryStore.removeLines(
        conversationTag: tag,
        messageIds: <String>{'11'},
      );
      expect((await append('12', 3000)).alert, isFalse);
    });
  });

  test('caps history at ten lines', () async {
    for (var i = 1; i <= 12; i++) {
      await AndroidPushConversationHistoryStore.appendLine(
        conversationTag: tag,
        line: line(i.toString()),
        payload: payload,
      );
    }
    final PushConversationState? state =
        await AndroidPushConversationHistoryStore.readState(tag);
    expect(state?.lines, hasLength(kPushConversationHistoryMaxLines));
    expect(state?.lines.first.messageId, '3');
    expect(state?.lines.last.messageId, '12');
  });

  test('reuses a sender avatar when a later download fails', () async {
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: tag,
      line: const PushConversationLine(
        messageId: '10',
        senderName: 'Alice',
        senderKey: 'alice',
        body: 'one',
        timestampMs: 10,
        avatarPath: '/cache/alice.png',
      ),
      payload: payload,
    );
    final PushConversationState state =
        (await AndroidPushConversationHistoryStore.appendLine(
          conversationTag: tag,
          line: line('11', body: 'two'),
          payload: payload,
        )).state;
    expect(state.lines.last.avatarPath, '/cache/alice.png');
  });

  test(
    'reuses a sender avatar when the failed download had the same url',
    () async {
      await AndroidPushConversationHistoryStore.appendLine(
        conversationTag: tag,
        line: const PushConversationLine(
          messageId: '10',
          senderName: 'Alice',
          senderKey: 'alice',
          body: 'one',
          timestampMs: 10,
          avatarUrl: 'https://media.example/avatars/1/old.png',
          avatarPath: '/cache/old.png',
        ),
        payload: payload,
      );
      final PushConversationState state =
          (await AndroidPushConversationHistoryStore.appendLine(
            conversationTag: tag,
            line: const PushConversationLine(
              messageId: '11',
              senderName: 'Alice',
              senderKey: 'alice',
              body: 'two',
              timestampMs: 11,
              avatarUrl: 'https://media.example/avatars/1/old.png',
            ),
            payload: payload,
          )).state;
      expect(state.lines.last.avatarPath, '/cache/old.png');
    },
  );

  test('does not reuse an old avatar after the sender changed it', () async {
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: tag,
      line: const PushConversationLine(
        messageId: '10',
        senderName: 'Alice',
        senderKey: 'alice',
        body: 'one',
        timestampMs: 10,
        avatarUrl: 'https://media.example/avatars/1/old.png',
        avatarPath: '/cache/old.png',
      ),
      payload: payload,
    );
    final PushConversationState state =
        (await AndroidPushConversationHistoryStore.appendLine(
          conversationTag: tag,
          line: const PushConversationLine(
            messageId: '11',
            senderName: 'Alice',
            senderKey: 'alice',
            body: 'two',
            timestampMs: 11,
            avatarUrl: 'https://media.example/avatars/1/new.png',
          ),
          payload: payload,
        )).state;
    expect(state.lines.last.avatarPath, isNull);
    expect(
      PushConversationLine.fromJson(state.lines.last.toJson())?.avatarUrl,
      'https://media.example/avatars/1/new.png',
    );
  });

  test('keeps each line author through storage and avatar reuse', () async {
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: tag,
      line: const PushConversationLine(
        messageId: '10',
        senderName: 'Alice',
        senderKey: 'alice',
        body: 'one',
        timestampMs: 10,
        authorId: 'author-a',
        avatarPath: '/cache/alice.png',
      ),
      payload: payload,
    );
    final PushConversationState state =
        (await AndroidPushConversationHistoryStore.appendLine(
          conversationTag: tag,
          line: const PushConversationLine(
            messageId: '11',
            senderName: 'Alice',
            senderKey: 'alice',
            body: 'two',
            timestampMs: 11,
            authorId: 'author-b',
          ),
          payload: payload,
        )).state;
    expect(state.lines.last.avatarPath, '/cache/alice.png');
    expect(
      state.lines.map((PushConversationLine entry) => entry.authorId),
      <String>['author-a', 'author-b'],
    );
    expect(
      PushConversationLine.fromJson(state.lines.first.toJson())?.authorId,
      'author-a',
    );
  });

  test('trimAck drops covered lines and keeps newer ones', () async {
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: tag,
      line: line('5'),
      payload: payload,
    );
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: tag,
      line: line('20'),
      payload: payload,
    );
    final PushConversationState? remaining =
        await AndroidPushConversationHistoryStore.trimAck(
          conversationTag: tag,
          upToMessageId: '10',
        );
    expect(remaining?.lines.map((PushConversationLine l) => l.messageId), [
      '20',
    ]);
    expect(remaining?.payload['target_user_id'], 'user-9');
  });

  test('trimAck with missing id clears the conversation', () async {
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: tag,
      line: line('5'),
      payload: payload,
    );
    final PushConversationState? remaining =
        await AndroidPushConversationHistoryStore.trimAck(conversationTag: tag);
    expect(remaining, isNull);
    expect(await AndroidPushConversationHistoryStore.readState(tag), isNull);
  });

  test('concurrent trims and appends do not bring acked lines back', () async {
    for (final String id in <String>['1', '2', '3', '4']) {
      await AndroidPushConversationHistoryStore.appendLine(
        conversationTag: tag,
        line: line(id),
        payload: payload,
      );
    }
    await Future.wait(<Future<Object?>>[
      AndroidPushConversationHistoryStore.trimAck(
        conversationTag: tag,
        upToMessageId: '2',
      ),
      AndroidPushConversationHistoryStore.appendLine(
        conversationTag: tag,
        line: line('5'),
        payload: payload,
      ),
      AndroidPushConversationHistoryStore.trimAck(
        conversationTag: tag,
        upToMessageId: '4',
      ),
    ]);
    final PushConversationState? state =
        await AndroidPushConversationHistoryStore.readState(tag);
    expect(state?.lines.map((PushConversationLine l) => l.messageId), ['5']);
  });

  test('keeps lines ordered by time when pushes arrive out of order', () async {
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: tag,
      line: line('20'),
      payload: payload,
    );
    final PushConversationState state =
        (await AndroidPushConversationHistoryStore.appendLine(
          conversationTag: tag,
          line: line('10'),
          payload: payload,
        )).state;
    expect(
      state.lines.map((PushConversationLine entry) => entry.messageId),
      <String>['10', '20'],
    );
  });

  test('retainConversations drops conversations no longer posted', () async {
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: tag,
      line: line('10'),
      payload: payload,
    );
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: 'channel:2',
      line: line('11'),
      payload: payload,
    );
    await AndroidPushConversationHistoryStore.retainConversations(<String>{
      'channel:2',
    });
    expect(await AndroidPushConversationHistoryStore.readState(tag), isNull);
    expect(
      await AndroidPushConversationHistoryStore.readState('channel:2'),
      isNotNull,
    );
  });

  test('writes leave no staging files behind', () async {
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: tag,
      line: line('10'),
      payload: payload,
    );
    final List<String> names = tempDir
        .listSync()
        .map((FileSystemEntity entry) => entry.uri.pathSegments.last)
        .toList();
    expect(names, <String>['push_conversation_history.json']);
  });

  test('keeps the raw title in stored state for republishing', () async {
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: tag,
      line: line('10'),
      payload: <String, String>{
        ...payload,
        'title': 'Alice (#general, My Server)',
      },
    );
    final PushConversationState? remaining =
        await AndroidPushConversationHistoryStore.readState(tag);
    expect(remaining?.payload['title'], 'Alice (#general, My Server)');
  });

  test('removeLines drops deleted messages and reports the change', () async {
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: tag,
      line: line('10'),
      payload: payload,
    );
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: tag,
      line: line('11'),
      payload: payload,
    );

    final untouched = await AndroidPushConversationHistoryStore.removeLines(
      conversationTag: tag,
      messageIds: <String>{'99'},
    );
    expect(untouched.changed, isFalse);

    final partial = await AndroidPushConversationHistoryStore.removeLines(
      conversationTag: tag,
      messageIds: <String>{'10'},
    );
    expect(partial.changed, isTrue);
    expect(
      partial.remaining?.lines.map((PushConversationLine l) => l.messageId),
      <String>['11'],
    );

    final emptied = await AndroidPushConversationHistoryStore.removeLines(
      conversationTag: tag,
      messageIds: <String>{'11'},
    );
    expect(emptied.changed, isTrue);
    expect(emptied.remaining, isNull);
    expect(await AndroidPushConversationHistoryStore.readState(tag), isNull);
  });
}
