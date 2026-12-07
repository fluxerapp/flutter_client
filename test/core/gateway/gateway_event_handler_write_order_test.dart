import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/gateway_event_handler.dart';
import 'package:fluxer_app/features/chat/data/message_write_batcher.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/open_test_database.dart';

Map<String, Object?> _messageJson({
  required String id,
  required String content,
  String? editedAt,
  Map<String, Object?>? reference,
}) => <String, Object?>{
  'id': id,
  'channel_id': 'c1',
  'author': <String, Object?>{
    'id': 'author-1',
    'username': 'author',
    'discriminator': '0001',
    'global_name': null,
    'avatar': null,
    'avatar_color': null,
    'flags': 0,
  },
  'type': reference == null ? 0 : 19,
  'flags': 0,
  'content': content,
  'timestamp': DateTime.utc(2026, 10).toIso8601String(),
  'edited_timestamp': editedAt,
  'pinned': false,
  'mention_everyone': false,
  'tts': false,
  'mentions': <Object?>[],
  'mention_roles': <Object?>[],
  'embeds': <Object?>[],
  'attachments': <Object?>[],
  'stickers': <Object?>[],
  'message_reference': ?reference,
};

void main() {
  late FluxerDatabase database;
  late MessageWriteBatcher batcher;
  late GatewayEventHandler handler;

  setUp(() async {
    database = openTestDatabase();
    batcher = MessageWriteBatcher(
      database: database,
      window: const Duration(hours: 1),
    );
    await database.channelDao.upsertChannel(
      ChannelsCompanion.insert(id: 'c1', guildId: 'g1', name: 'general'),
    );
    handler = GatewayEventHandler(
      database: database,
      currentUserId: 'me',
      messageWriteBatcher: batcher,
    );
  });

  tearDown(() async {
    await batcher.dispose();
  });

  test(
    'a delete before the batched create flushes never resurrects it',
    () async {
      await handler.handle(
        MessageCreateEvent(
          message: MessageResponseSchema.fromJson(
            _messageJson(id: '1000', content: 'oops'),
          ),
        ),
      );
      await handler.handle(
        const MessageDeleteEvent(channelId: 'c1', messageId: '1000'),
      );
      await batcher.flush();

      expect(await database.messageDao.getMessage('c1', '1000'), isNull);
      final Channel? row = await database.channelDao.getChannelById('c1');
      expect(row?.lastMessageId, isNot('1000'));
    },
  );

  test('an edit right after a batched create is not reverted', () async {
    await handler.handle(
      MessageCreateEvent(
        message: MessageResponseSchema.fromJson(
          _messageJson(id: '1000', content: 'loading'),
        ),
      ),
    );
    await handler.handle(
      MessageUpdateEvent(
        message: MessageResponseSchema.fromJson(
          _messageJson(
            id: '1000',
            content: 'done',
            editedAt: DateTime.utc(2026, 10, 2).toIso8601String(),
          ),
        ),
      ),
    );
    await batcher.flush();

    final Message? stored = await database.messageDao.getMessage('c1', '1000');
    expect(stored?.content, 'done');
  });

  test('an edit without a reference keeps the stored reply', () async {
    await handler.handle(
      MessageCreateEvent(
        message: MessageResponseSchema.fromJson(
          _messageJson(
            id: '1000',
            content: 'reply',
            reference: <String, Object?>{
              'type': 0,
              'channel_id': 'c1',
              'message_id': '900',
            },
          ),
        ),
      ),
    );
    await batcher.flush();
    await handler.handle(
      MessageUpdateEvent(
        message: MessageResponseSchema.fromJson(
          _messageJson(id: '1000', content: 'edited'),
        ),
      ),
    );

    final Message? stored = await database.messageDao.getMessage('c1', '1000');
    expect(stored?.content, 'edited');
    expect(stored?.replyToId, '900');
    expect(stored?.messageReferenceJson, isNotNull);
  });
}
