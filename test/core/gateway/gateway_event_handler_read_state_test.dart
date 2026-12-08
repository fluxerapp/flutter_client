import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/channel_last_message_index.dart';
import 'package:fluxer_app/core/gateway/gateway_event_handler.dart';
import 'package:fluxer_app/features/channels/data/ack_batcher.dart';
import 'package:fluxer_app/features/channels/data/read_state_repository.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/channels/data/read_state_write_batcher.dart';
import 'package:fluxer_app/features/chat/data/chat_unread_summary.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/open_test_database.dart';

class _ReadStateAckAdapter implements HttpClientAdapter {
  final List<Map<String, Object?>> ackedReadStates = <Map<String, Object?>>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    expect(options.method, 'POST');
    expect(options.uri.path, '/v1/read-states/ack');
    final BytesBuilder builder = BytesBuilder();
    if (requestStream != null) {
      await for (final Uint8List chunk in requestStream) {
        builder.add(chunk);
      }
    }
    final Map<String, Object?> body =
        jsonDecode(utf8.decode(builder.takeBytes())) as Map<String, Object?>;
    for (final Object? entry in body['read_states']! as List<Object?>) {
      ackedReadStates.add(Map<String, Object?>.from(entry! as Map));
    }
    return ResponseBody.fromString(
      '{"read_states":[]}',
      200,
      statusMessage: 'OK',
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

AckBatcher _ackBatcher(_ReadStateAckAdapter adapter) {
  final AckBatcher batcher = AckBatcher(
    client: FluxerClient(
      Dio(BaseOptions(baseUrl: 'https://api.fluxer.app/v1'))
        ..httpClientAdapter = adapter,
    ),
  );
  addTearDown(batcher.dispose);
  return batcher;
}

GatewayEventHandler _handlerWithReadState(FluxerDatabase db) {
  return GatewayEventHandler(
    database: db,
    currentUserId: 'me',
    readStateRepository: ReadStateRepository(FluxerClient(Dio()), db),
  );
}

String _snowflakeForUtc(DateTime utc) {
  final int internal = (utc.millisecondsSinceEpoch - kSnowflakeEpochMs) << 22;
  return internal.toString();
}

UserPartialResponse _user(String id) => UserPartialResponse(
  id: id,
  username: 'user-$id',
  discriminator: '0001',
  globalName: null,
  avatar: null,
  avatarColor: null,
  flags: 0,
);

UserPrivateResponse _privateUser(String id) => UserPrivateResponse(
  hasVerifiedPhone: false,
  username: 'user-$id',
  discriminator: '0001',
  globalName: null,
  avatar: null,
  avatarColor: null,
  privacyAgreedAt: null,
  termsAgreedAt: null,
  pendingBulkMessageDeletion: null,
  flags: 0,
  unreadGiftInventoryCount: 0,
  isStaff: false,
  acls: const [],
  traits: const [],
  email: null,
  hasUnreadGiftInventory: false,
  hasEverPurchased: false,
  id: id,
  bio: null,
  pronouns: null,
  accentColor: null,
  banner: null,
  hasDismissedPremiumOnboarding: false,
  bannerColor: null,
  mfaEnabled: false,
  nsfwAllowed: true,
  verified: true,
  premiumType: null,
  premiumSince: null,
  premiumUntil: null,
  premiumWillCancel: false,
  premiumBillingCycle: null,
  premiumLifetimeSequence: null,
  premiumGraceEndsAt: null,
  premiumDiscriminator: false,
  requiredActions: const [],
  premiumBadgeMasked: false,
  premiumBadgeTimestampHidden: false,
  premiumBadgeSequenceHidden: false,
  premiumPurchaseDisabled: false,
  premiumEnabledOverride: false,
  passwordLastChangedAt: null,
  lastVoiceActivitySharingChangeAt: null,
  premiumBadgeHidden: false,
  premiumPerksDisabled: false,
  hiddenProfileBadges: const <String>[],
);

MessagesCompanion _cachedMessage({
  required String id,
  required String channelId,
  required String authorId,
  bool isMentioned = false,
}) => MessagesCompanion.insert(
  id: id,
  channelId: channelId,
  authorId: authorId,
  content: 'message $id',
  timestamp: dateTimeFromUserSnowflakeOrNull(id)!,
  isMentioned: Value(isMentioned),
);

MessageResponseSchema _message({
  required String id,
  required String channelId,
  required String authorId,
  bool mentionEveryone = false,
  List<String> mentionRoles = const [],
}) => MessageResponseSchema(
  id: id,
  channelId: channelId,
  author: _user(authorId),
  type: MessageType.valueDefault,
  flags: 0,
  content: 'hello',
  timestamp: dateTimeFromUserSnowflakeOrNull(id)!,
  pinned: false,
  mentionEveryone: mentionEveryone,
  tts: false,
  mentions: const [],
  mentionRoles: mentionRoles,
);

ReadyEvent _readyEvent({
  String userId = 'me',
  List<GatewayReadState> readStates = const [],
}) => ReadyEvent(
  sessionId: 'session-1',
  user: _privateUser(userId),
  privateChannels: const [],
  relationships: const [],
  readStates: readStates,
  presences: const [],
  userGuildSettings: const [],
);

void main() {
  test('ready keeps read states for channels it has not cached', () async {
    final db = openTestDatabase();
    final List<String> requests = <String>[];
    final handler = GatewayEventHandler(
      database: db,
      currentUserId: 'me',
      readStateRepository: ReadStateRepository(
        FluxerClient(
          Dio(BaseOptions(baseUrl: 'https://api.fluxer.app/v1'))
            ..interceptors.add(
              InterceptorsWrapper(
                onRequest: (RequestOptions options, handler) {
                  requests.add('${options.method} ${options.uri.path}');
                  handler.reject(DioException(requestOptions: options));
                },
              ),
            ),
        ),
        db,
      ),
    );

    await handler.handle(_readyEvent());
    await db.readStateDao.upsertReadStates(<ReadStatesCompanion>[
      const ReadStatesCompanion(
        channelId: Value('uncached-channel'),
        lastMessageId: Value('10'),
      ),
      const ReadStatesCompanion(
        channelId: Value('uncached-thread'),
        lastMessageId: Value('20'),
        flags: Value(readStateFlagIsThread),
      ),
    ]);
    await handler.handle(_readyEvent());
    await pumpEventQueue();

    expect(requests, isEmpty);
    expect(
      (await db.readStateDao.getReadState('uncached-channel'))?.lastMessageId,
      '10',
    );
    expect(
      (await db.readStateDao.getReadState('uncached-thread'))?.lastMessageId,
      '20',
    );
  });

  test('closing a DM keeps its read state', () async {
    final db = openTestDatabase();
    final handler = GatewayEventHandler(database: db, currentUserId: 'me');
    await db.readStateDao.upsertReadStates(<ReadStatesCompanion>[
      const ReadStatesCompanion(
        channelId: Value('dm-1'),
        lastMessageId: Value('10'),
      ),
      const ReadStatesCompanion(
        channelId: Value('channel-1'),
        lastMessageId: Value('20'),
      ),
    ]);

    await handler.handle(const ChannelDeleteEvent(channelId: 'dm-1'));
    await handler.handle(
      const ChannelDeleteEvent(channelId: 'channel-1', guildId: 'guild-1'),
    );
    await pumpEventQueue();

    expect((await db.readStateDao.getReadState('dm-1'))?.lastMessageId, '10');
    expect(await db.readStateDao.getReadState('channel-1'), isNull);
  });

  test('ready stores private settings under @me', () async {
    final db = openTestDatabase();
    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(
      ReadyEvent(
        sessionId: 'session-1',
        user: _privateUser('me'),
        privateChannels: const [],
        relationships: const [],
        readStates: const [],
        presences: const [],
        userGuildSettings: const [
          UserGuildSettingsResponse(
            guildId: null,
            messageNotifications: UserNotificationSettings.allMessages,
            muted: false,
            muteConfig: null,
            mobilePush: true,
            suppressEveryone: false,
            suppressRoles: false,
            hideMutedChannels: false,
            channelOverrides: {
              'dm-1': ChannelOverrides(
                collapsed: false,
                messageNotifications: UserNotificationSettingsInput.inherit,
                muted: true,
              ),
            },
            version: 1,
          ),
        ],
      ),
    );

    final settings = await db.userGuildSettingsDao.getByGuildId('@me');
    expect(settings, isNotNull);
    final decoded = UserGuildSettingsResponse.fromJson(
      jsonDecode(settings!.data) as Map<String, dynamic>,
    );
    expect(decoded.channelOverrides?['dm-1']?.muted, isTrue);
  });

  test('user guild settings update replaces the override set', () async {
    final db = openTestDatabase();
    await db.userGuildSettingsDao.upsert(
      UserGuildSettingsTableCompanion.insert(
        guildId: 'guild-1',
        data: jsonEncode(
          const UserGuildSettingsResponse(
            guildId: 'guild-1',
            messageNotifications: UserNotificationSettings.onlyMentions,
            muted: false,
            muteConfig: null,
            mobilePush: true,
            suppressEveryone: true,
            suppressRoles: false,
            hideMutedChannels: false,
            channelOverrides: {
              'channel-1': ChannelOverrides(
                collapsed: false,
                messageNotifications: UserNotificationSettingsInput.inherit,
                muted: false,
                unreadBadges: UserNotificationSettingsInput.onlyMentions,
              ),
            },
            unreadBadges: UserNotificationSettings.allMessages,
            version: 1,
          ).toJson(),
        ),
      ),
    );
    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(
      const UserGuildSettingsUpdateEvent(
        guildId: 'guild-1',
        data: <String, dynamic>{
          'guild_id': 'guild-1',
          'muted': true,
          'channel_overrides': <String, dynamic>{
            'channel-2': <String, dynamic>{'muted': true},
          },
          'version': 2,
        },
      ),
    );
    await pumpEventQueue();

    final row = await db.userGuildSettingsDao.getByGuildId('guild-1');
    final decoded = UserGuildSettingsResponse.fromJson(
      jsonDecode(row!.data) as Map<String, dynamic>,
    );
    expect(decoded.muted, isTrue);
    expect(decoded.messageNotifications, UserNotificationSettings.onlyMentions);
    expect(decoded.suppressEveryone, isTrue);
    expect(decoded.unreadBadges, UserNotificationSettings.allMessages);
    expect(decoded.channelOverrides?.containsKey('channel-1'), isFalse);
    expect(decoded.channelOverrides?['channel-2']?.muted, isTrue);
    expect(
      decoded.channelOverrides?['channel-2']?.messageNotifications,
      UserNotificationSettingsInput.inherit,
    );
    expect(decoded.version, 2);
  });

  test(
    'user guild settings update clears overrides when channel_overrides is null',
    () async {
      final db = openTestDatabase();
      await db.userGuildSettingsDao.upsert(
        UserGuildSettingsTableCompanion.insert(
          guildId: 'guild-1',
          data: jsonEncode(
            const UserGuildSettingsResponse(
              guildId: 'guild-1',
              messageNotifications: UserNotificationSettings.onlyMentions,
              muted: false,
              muteConfig: null,
              mobilePush: true,
              suppressEveryone: true,
              suppressRoles: false,
              hideMutedChannels: false,
              channelOverrides: {
                'channel-1': ChannelOverrides(
                  collapsed: false,
                  messageNotifications: UserNotificationSettingsInput.inherit,
                  muted: true,
                ),
              },
              version: 1,
            ).toJson(),
          ),
        ),
      );
      final handler = GatewayEventHandler(database: db, currentUserId: 'me');

      await handler.handle(
        const UserGuildSettingsUpdateEvent(
          guildId: 'guild-1',
          data: <String, dynamic>{
            'guild_id': 'guild-1',
            'muted': true,
            'channel_overrides': null,
            'version': 2,
          },
        ),
      );
      await pumpEventQueue();

      final row = await db.userGuildSettingsDao.getByGuildId('guild-1');
      final decoded = UserGuildSettingsResponse.fromJson(
        jsonDecode(row!.data) as Map<String, dynamic>,
      );
      expect(decoded.muted, isTrue);
      expect(decoded.channelOverrides, isNull);
      expect(decoded.version, 2);
    },
  );

  test('own created messages locally ack the channel', () async {
    final db = openTestDatabase();
    final messageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
      ),
    );

    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(
      MessageCreateEvent(
        message: _message(
          id: messageId,
          channelId: 'channel-1',
          authorId: 'me',
        ),
      ),
    );

    final readState = await db.readStateDao.getReadState('channel-1');
    expect(readState?.lastMessageId, messageId);
    expect(readState?.mentionCount, 0);
    expect(readState?.manual, isFalse);
  });

  test('own created messages persist the batched ack', () async {
    final db = openTestDatabase();
    final String readId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
    final String ownId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
      ),
    );
    await db.readStateDao.upsertReadState(
      ReadStatesCompanion(
        channelId: const Value('channel-1'),
        lastMessageId: Value(readId),
      ),
    );
    final ReadStateWriteBatcher writeBatcher = ReadStateWriteBatcher(
      database: db,
    );
    addTearDown(writeBatcher.clearAll);
    final handler = GatewayEventHandler(
      database: db,
      currentUserId: 'me',
      readStateWriteBatcher: writeBatcher,
    );

    await handler.handle(
      MessageCreateEvent(
        message: _message(id: ownId, channelId: 'channel-1', authorId: 'me'),
      ),
    );

    final ReadState? readState = await db.readStateDao.getReadState(
      'channel-1',
    );
    expect(readState?.lastMessageId, ownId);
    expect(readState?.mentionCount, 0);
    expect(writeBatcher.hasOverlay('channel-1'), isFalse);
  });

  test('an auto-acked incoming message is acked on the server', () async {
    final db = openTestDatabase();
    final messageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
      ),
    );
    final adapter = _ReadStateAckAdapter();
    final AckBatcher batcher = _ackBatcher(adapter);
    final handler = GatewayEventHandler(
      database: db,
      currentUserId: 'me',
      ackBatcher: batcher,
      isAutoAckActive: (String channelId) => channelId == 'channel-1',
    );

    await handler.handle(
      MessageCreateEvent(
        message: _message(
          id: messageId,
          channelId: 'channel-1',
          authorId: 'other',
        ),
      ),
    );
    await batcher.flushPending(force: true);

    final readState = await db.readStateDao.getReadState('channel-1');
    expect(readState?.lastMessageId, messageId);
    expect(adapter.ackedReadStates, [
      <String, Object?>{'channel_id': 'channel-1', 'message_id': messageId},
    ]);
  });

  test(
    'no auto-ack when the loaded window is behind the server tail',
    () async {
      final db = openTestDatabase();
      final loadedTailId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 10));
      final unseenId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
      final messageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'general',
          lastMessageId: Value(unseenId),
        ),
      );
      await db.readStateDao.upsertReadState(
        ReadStatesCompanion(
          channelId: const Value('channel-1'),
          lastMessageId: Value(loadedTailId),
        ),
      );
      final adapter = _ReadStateAckAdapter();
      final AckBatcher batcher = _ackBatcher(adapter);
      final handler = GatewayEventHandler(
        database: db,
        currentUserId: 'me',
        ackBatcher: batcher,
        isAutoAckActive: (String channelId) => channelId == 'channel-1',
        loadedTailBehindServer:
            ({
              required String channelId,
              required String messageId,
              required String? previousChannelLastMessageId,
            }) => previousChannelLastMessageId == unseenId,
      );

      await handler.handle(
        MessageCreateEvent(
          message: _message(
            id: messageId,
            channelId: 'channel-1',
            authorId: 'other',
          ),
        ),
      );
      await batcher.flushPending(force: true);

      expect(adapter.ackedReadStates, isEmpty);
      expect(
        (await db.readStateDao.getReadState('channel-1'))?.lastMessageId,
        loadedTailId,
      );
    },
  );

  test(
    'a blocked author message in a read channel is acked on the server',
    () async {
      final db = openTestDatabase();
      final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
      final messageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'general',
          lastMessageId: Value(ackId),
        ),
      );
      await db.readStateDao.upsertReadState(
        ReadStatesCompanion(
          channelId: const Value('channel-1'),
          lastMessageId: Value(ackId),
        ),
      );
      await db.relationshipDao.upsertRelationships([
        RelationshipsCompanion.insert(userId: 'other', type: 2),
      ]);
      final adapter = _ReadStateAckAdapter();
      final AckBatcher batcher = _ackBatcher(adapter);
      final handler = GatewayEventHandler(
        database: db,
        currentUserId: 'me',
        ackBatcher: batcher,
      );

      await handler.handle(
        MessageCreateEvent(
          message: _message(
            id: messageId,
            channelId: 'channel-1',
            authorId: 'other',
          ),
        ),
      );
      await batcher.flushPending(force: true);

      expect(adapter.ackedReadStates, [
        <String, Object?>{'channel_id': 'channel-1', 'message_id': messageId},
      ]);
    },
  );

  test('own and unread incoming messages queue no server ack', () async {
    final db = openTestDatabase();
    final ownId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    final otherId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 13));
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
      ),
    );
    final adapter = _ReadStateAckAdapter();
    final AckBatcher batcher = _ackBatcher(adapter);
    final handler = GatewayEventHandler(
      database: db,
      currentUserId: 'me',
      ackBatcher: batcher,
    );

    await handler.handle(
      MessageCreateEvent(
        message: _message(id: ownId, channelId: 'channel-1', authorId: 'me'),
      ),
    );
    await handler.handle(
      MessageCreateEvent(
        message: _message(
          id: otherId,
          channelId: 'channel-1',
          authorId: 'other',
        ),
      ),
    );
    await batcher.flushPending(force: true);

    expect(adapter.ackedReadStates, isEmpty);
  });

  test(
    'own created messages arm slowmode after READY even without constructor user id',
    () async {
      final db = openTestDatabase();
      final messageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'general',
        ),
      );

      String? armedChannelId;
      DateTime? armedSentAt;
      final handler = GatewayEventHandler(
        database: db,
        onOwnMessageCreated: (String channelId, DateTime sentAt) {
          armedChannelId = channelId;
          armedSentAt = sentAt;
        },
      );

      await handler.handle(_readyEvent());
      await handler.handle(
        MessageCreateEvent(
          message: _message(
            id: messageId,
            channelId: 'channel-1',
            authorId: 'me',
          ),
        ),
      );

      expect(armedChannelId, 'channel-1');
      expect(armedSentAt, dateTimeFromUserSnowflakeOrNull(messageId));
    },
  );

  test('other users created messages do not arm slowmode', () async {
    final db = openTestDatabase();
    final messageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
      ),
    );

    var armed = false;
    final handler = GatewayEventHandler(
      database: db,
      currentUserId: 'me',
      onOwnMessageCreated: (String channelId, DateTime sentAt) {
        armed = true;
      },
    );

    await handler.handle(
      MessageCreateEvent(
        message: _message(
          id: messageId,
          channelId: 'channel-1',
          authorId: 'other',
        ),
      ),
    );

    expect(armed, isFalse);
  });

  test('message ack stores manual state from gateway event', () async {
    final db = openTestDatabase();
    final messageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(
      MessageAckEvent(
        channelId: 'channel-1',
        messageId: messageId,
        mentionCount: 2,
        manual: true,
      ),
    );

    var readState = await db.readStateDao.getReadState('channel-1');
    expect(readState?.lastMessageId, messageId);
    expect(readState?.mentionCount, 2);
    expect(readState?.manual, isTrue);

    await handler.handle(
      MessageAckEvent(
        channelId: 'channel-1',
        messageId: messageId,
        mentionCount: 0,
        manual: false,
      ),
    );

    readState = await db.readStateDao.getReadState('channel-1');
    expect(readState?.mentionCount, 0);
    expect(readState?.manual, isFalse);
  });

  test('server ack with a stale version is ignored', () async {
    final db = openTestDatabase();
    final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.readStateDao.upsertReadState(
      ReadStatesCompanion(
        channelId: const Value('channel-1'),
        lastMessageId: Value(ackId),
        mentionCount: const Value(0),
        manual: const Value(false),
        version: const Value('5'),
      ),
    );
    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(
      MessageAckEvent(
        channelId: 'channel-1',
        messageId: ackId,
        mentionCount: 9,
        version: '3',
      ),
    );

    var readState = await db.readStateDao.getReadState('channel-1');
    expect(readState?.mentionCount, 0);
    expect(readState?.version, '5');

    await handler.handle(
      MessageAckEvent(
        channelId: 'channel-1',
        messageId: ackId,
        mentionCount: 9,
        version: '7',
      ),
    );

    readState = await db.readStateDao.getReadState('channel-1');
    expect(readState?.mentionCount, 9);
    expect(readState?.version, '7');
  });

  test('message ack ignores older non-manual ack', () async {
    final db = openTestDatabase();
    final oldId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
    final currentId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.readStateDao.upsertReadState(
      ReadStatesCompanion(
        channelId: const Value('channel-1'),
        lastMessageId: Value(currentId),
        mentionCount: const Value(0),
        manual: const Value(false),
      ),
    );
    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(
      MessageAckEvent(
        channelId: 'channel-1',
        messageId: oldId,
        mentionCount: 3,
        manual: false,
      ),
    );

    final readState = await db.readStateDao.getReadState('channel-1');
    expect(readState?.lastMessageId, currentId);
    expect(readState?.mentionCount, 0);
  });

  test('message ack for same message updates mention count only', () async {
    final db = openTestDatabase();
    final currentId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.readStateDao.upsertReadState(
      ReadStatesCompanion(
        channelId: const Value('channel-1'),
        lastMessageId: Value(currentId),
        mentionCount: const Value(4),
        manual: const Value(false),
      ),
    );
    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(
      MessageAckEvent(
        channelId: 'channel-1',
        messageId: currentId,
        mentionCount: 1,
        manual: false,
      ),
    );

    final readState = await db.readStateDao.getReadState('channel-1');
    expect(readState?.lastMessageId, currentId);
    expect(readState?.mentionCount, 1);
  });

  test('role mentions increment guild channel mention count', () async {
    final db = openTestDatabase();
    final messageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
      ),
    );
    await db.memberDao.upsertMember(
      MembersCompanion.insert(
        userId: 'me',
        guildId: 'guild-1',
        roleIdsJson: const Value('["role-1"]'),
      ),
    );

    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(
      MessageCreateEvent(
        message: _message(
          id: messageId,
          channelId: 'channel-1',
          authorId: 'other',
          mentionRoles: const ['role-1'],
        ),
      ),
    );

    final readState = await db.readStateDao.getReadState('channel-1');
    final message = await db.messageDao.getMessage('channel-1', messageId);
    final mentionRows = await db.notificationDao.getMentionFeedOrdered();
    expect(readState?.mentionCount, 1);
    expect(message?.isMentioned, isTrue);
    expect(mentionRows.map((row) => row.messageId), [messageId]);
  });

  test('suppressed role mentions do not increment mention count', () async {
    final db = openTestDatabase();
    final messageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
      ),
    );
    await db.memberDao.upsertMember(
      MembersCompanion.insert(
        userId: 'me',
        guildId: 'guild-1',
        roleIdsJson: const Value('["role-1"]'),
      ),
    );
    await db.userGuildSettingsDao.upsert(
      UserGuildSettingsTableCompanion.insert(
        guildId: 'guild-1',
        data: jsonEncode(
          const UserGuildSettingsResponse(
            guildId: 'guild-1',
            messageNotifications: UserNotificationSettings.inherit,
            muted: false,
            muteConfig: null,
            mobilePush: true,
            suppressEveryone: false,
            suppressRoles: true,
            hideMutedChannels: false,
            channelOverrides: null,
            version: 1,
          ).toJson(),
        ),
      ),
    );

    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(
      MessageCreateEvent(
        message: _message(
          id: messageId,
          channelId: 'channel-1',
          authorId: 'other',
          mentionRoles: const ['role-1'],
        ),
      ),
    );

    final readState = await db.readStateDao.getReadState('channel-1');
    final message = await db.messageDao.getMessage('channel-1', messageId);
    final mentionRows = await db.notificationDao.getMentionFeedOrdered();
    expect(readState, isNotNull);
    expect(readState?.mentionCount, 0);
    expect(
      compareSnowflakeIds(readState!.lastMessageId, messageId),
      lessThan(0),
    );
    expect(message?.isMentioned, isFalse);
    expect(mentionRows, isEmpty);
  });

  test(
    'a relationship event keeps the server mention count of an unloaded channel',
    () async {
      final db = openTestDatabase();
      final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
      final lastMessageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'general',
          lastMessageId: Value(lastMessageId),
        ),
      );
      await db.readStateDao.upsertReadState(
        ReadStatesCompanion(
          channelId: const Value('channel-1'),
          lastMessageId: Value(ackId),
          mentionCount: const Value(3),
        ),
      );
      var relationshipChanges = 0;
      final handler = GatewayEventHandler(
        database: db,
        currentUserId: 'me',
        readStateRepository: ReadStateRepository(FluxerClient(Dio()), db),
        onRelationshipsChanged: () => relationshipChanges++,
      );

      await handler.handle(
        RelationshipAddEvent(
          relationship: RelationshipResponse(
            id: 'stranger',
            type: RelationshipTypes.incomingRequest,
            user: _user('stranger'),
            nickname: null,
            shareVoiceActivity: false,
            friendSharesVoiceActivity: false,
          ),
        ),
      );
      await pumpEventQueue();
      await handler.handle(const RelationshipRemoveEvent(userId: 'stranger'));
      await pumpEventQueue();

      final readState = await db.readStateDao.getReadState('channel-1');
      expect(readState?.mentionCount, 3);
      expect(relationshipChanges, 2);
    },
  );

  test('channel pins update stores latest channel pin timestamp', () async {
    final db = openTestDatabase();
    const latestPin = '2026-05-06T12:00:00.000Z';
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
      ),
    );
    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(
      const ChannelPinsUpdateEvent(
        channelId: 'channel-1',
        lastPinTimestamp: latestPin,
      ),
    );

    final channel = await db.channelDao.getChannelById('channel-1');
    final readState = await db.readStateDao.getReadState('channel-1');
    expect(channel?.lastPinTimestamp, latestPin);
    expect(readState?.lastPinTimestamp, isNot(latestPin));
  });

  test('an older pins ack does not mark a newer pin as seen', () async {
    final db = openTestDatabase();
    const ackedPin = '2026-05-06T11:00:00.000Z';
    const latestPin = '2026-05-06T12:00:00.000Z';
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
        lastPinTimestamp: const Value(latestPin),
      ),
    );
    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(
      const ChannelPinsAckEvent(channelId: 'channel-1', timestamp: ackedPin),
    );

    final readState = await db.readStateDao.getReadState('channel-1');
    expect(readState?.lastPinTimestamp, ackedPin);
  });

  test('channel pins ack stores acknowledged pin timestamp', () async {
    final db = openTestDatabase();
    const latestPin = '2026-05-06T12:00:00.000Z';
    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(
      const ChannelPinsAckEvent(channelId: 'channel-1', timestamp: latestPin),
    );

    final readState = await db.readStateDao.getReadState('channel-1');
    expect(readState?.lastPinTimestamp, latestPin);
  });

  test('message delete keeps the server mention count', () async {
    final db = openTestDatabase();
    final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
    final mentionId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
        lastMessageId: Value(mentionId),
      ),
    );
    await db.messageDao.upsertMessages([
      _cachedMessage(id: ackId, channelId: 'channel-1', authorId: 'other'),
      _cachedMessage(
        id: mentionId,
        channelId: 'channel-1',
        authorId: 'other',
        isMentioned: true,
      ),
    ]);
    await db.notificationDao.prependMentionRow(
      messageId: mentionId,
      channelId: 'channel-1',
    );
    await db.readStateDao.upsertReadState(
      ReadStatesCompanion(
        channelId: const Value('channel-1'),
        lastMessageId: Value(ackId),
        mentionCount: const Value(1),
      ),
    );
    final handler = _handlerWithReadState(db);

    await handler.handle(
      MessageDeleteEvent(channelId: 'channel-1', messageId: mentionId),
    );
    await pumpEventQueue();

    final readState = await db.readStateDao.getReadState('channel-1');
    final channel = await db.channelDao.getChannelById('channel-1');
    final mentionRows = await db.notificationDao.getMentionFeedOrdered();
    expect(await db.messageDao.getMessage('channel-1', mentionId), isNull);
    expect(channel?.lastMessageId, mentionId);
    expect(readState?.lastMessageId, ackId);
    expect(readState?.mentionCount, 1);
    expect(mentionRows, isEmpty);
  });

  test(
    'a tail delete leaves a channel alone when its mentions are not cached',
    () async {
      final db = openTestDatabase();
      final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 10));
      final liveId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'general',
          lastMessageId: Value(liveId),
        ),
      );
      await db.messageDao.upsertMessages([
        _cachedMessage(id: ackId, channelId: 'channel-1', authorId: 'other'),
        _cachedMessage(id: liveId, channelId: 'channel-1', authorId: 'other'),
      ]);
      await db.readStateDao.upsertReadState(
        ReadStatesCompanion(
          channelId: const Value('channel-1'),
          lastMessageId: Value(ackId),
          mentionCount: const Value(2),
        ),
      );
      final handler = _handlerWithReadState(db);

      await handler.handle(
        MessageDeleteEvent(channelId: 'channel-1', messageId: liveId),
      );
      await pumpEventQueue();

      final readState = await db.readStateDao.getReadState('channel-1');
      final channel = await db.channelDao.getChannelById('channel-1');
      expect(readState?.mentionCount, 2);
      expect(readState?.lastMessageId, ackId);
      expect(channel?.lastMessageId, liveId);
    },
  );

  test(
    'deleting an older message keeps mentions that are not cached',
    () async {
      final db = openTestDatabase();
      final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 10));
      final cachedId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
      final pointerId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'general',
          lastMessageId: Value(pointerId),
        ),
      );
      await db.messageDao.upsertMessages([
        _cachedMessage(id: ackId, channelId: 'channel-1', authorId: 'other'),
        _cachedMessage(id: cachedId, channelId: 'channel-1', authorId: 'other'),
      ]);
      await db.readStateDao.upsertReadState(
        ReadStatesCompanion(
          channelId: const Value('channel-1'),
          lastMessageId: Value(ackId),
          mentionCount: const Value(3),
        ),
      );
      final handler = _handlerWithReadState(db);

      await handler.handle(
        MessageDeleteEvent(channelId: 'channel-1', messageId: cachedId),
      );
      await pumpEventQueue();

      final readState = await db.readStateDao.getReadState('channel-1');
      expect(readState?.mentionCount, 3);
    },
  );

  test('a bulk delete keeps the server mention count', () async {
    final db = openTestDatabase();
    final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 10));
    final mentionId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
    final plainId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11, 30));
    final pointerId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
        lastMessageId: Value(pointerId),
      ),
    );
    await db.messageDao.upsertMessages([
      _cachedMessage(id: ackId, channelId: 'channel-1', authorId: 'other'),
      _cachedMessage(
        id: mentionId,
        channelId: 'channel-1',
        authorId: 'other',
        isMentioned: true,
      ),
      _cachedMessage(id: plainId, channelId: 'channel-1', authorId: 'other'),
    ]);
    await db.readStateDao.upsertReadState(
      ReadStatesCompanion(
        channelId: const Value('channel-1'),
        lastMessageId: Value(ackId),
        mentionCount: const Value(3),
      ),
    );
    final handler = _handlerWithReadState(db);

    await handler.handle(
      MessageDeleteBulkEvent(channelId: 'channel-1', ids: [mentionId, plainId]),
    );
    await pumpEventQueue();

    final readState = await db.readStateDao.getReadState('channel-1');
    expect(readState?.mentionCount, 3);
  });

  test('bulk message delete walks tail back and keeps mentions', () async {
    final db = openTestDatabase();
    final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
    final remainingId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11, 30));
    final deletedId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
        lastMessageId: Value(deletedId),
      ),
    );
    await db.messageDao.upsertMessages([
      _cachedMessage(id: ackId, channelId: 'channel-1', authorId: 'other'),
      _cachedMessage(
        id: remainingId,
        channelId: 'channel-1',
        authorId: 'other',
      ),
      _cachedMessage(
        id: deletedId,
        channelId: 'channel-1',
        authorId: 'other',
        isMentioned: true,
      ),
    ]);
    await db.readStateDao.upsertReadState(
      ReadStatesCompanion(
        channelId: const Value('channel-1'),
        lastMessageId: Value(ackId),
        mentionCount: const Value(1),
      ),
    );
    final handler = _handlerWithReadState(db);

    await handler.handle(
      MessageDeleteBulkEvent(channelId: 'channel-1', ids: [deletedId]),
    );
    await pumpEventQueue();

    final channel = await db.channelDao.getChannelById('channel-1');
    final readState = await db.readStateDao.getReadState('channel-1');
    expect(channel?.lastMessageId, remainingId);
    expect(readState?.mentionCount, 1);
  });

  test(
    'dm message delete walks tail back and refreshes unread count',
    () async {
      final db = openTestDatabase();
      final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 10));
      final remainingId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
      final deletedId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
      await db.dmChannelDao.upsertDmChannels([
        DmChannelsCompanion.insert(
          id: 'dm-1',
          recipientId: 'other',
          recipientIds: const Value('["other"]'),
          lastMessageId: Value(deletedId),
          lastMessageTime: Value(dateTimeFromUserSnowflakeOrNull(deletedId)!),
          unreadCount: const Value(2),
        ),
      ]);
      await db.messageDao.upsertMessages([
        _cachedMessage(id: ackId, channelId: 'dm-1', authorId: 'other'),
        _cachedMessage(id: remainingId, channelId: 'dm-1', authorId: 'other'),
        _cachedMessage(id: deletedId, channelId: 'dm-1', authorId: 'other'),
      ]);
      await db.readStateDao.upsertReadState(
        ReadStatesCompanion(
          channelId: const Value('dm-1'),
          lastMessageId: Value(ackId),
          mentionCount: const Value(2),
        ),
      );
      final handler = _handlerWithReadState(db);

      await handler.handle(
        MessageDeleteEvent(channelId: 'dm-1', messageId: deletedId),
      );
      await pumpEventQueue();

      final readState = await db.readStateDao.getReadState('dm-1');
      final dm = await db.dmChannelDao.getDmChannelById('dm-1');
      expect(dm?.lastMessageId, remainingId);
      expect(readState?.mentionCount, 2);
      expect(dm?.unreadCount, 2);
    },
  );

  test('guild plain unread clears when only message is deleted', () async {
    final db = openTestDatabase();
    final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
    final messageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
      ),
    );
    final handler = _handlerWithReadState(db);

    await handler.handle(
      MessageCreateEvent(
        message: _message(
          id: messageId,
          channelId: 'channel-1',
          authorId: 'other',
        ),
      ),
    );

    final channelAfterCreate = await db.channelDao.getChannelById('channel-1');
    expect(channelAfterCreate?.lastMessageId, messageId);
    expect(
      hasUnreadByReadState(
        channelLastMessageId: messageId,
        ackLastMessageId: ackId,
        fallbackAckMs: 0,
        mentionCount: 0,
      ),
      isTrue,
    );

    await handler.handle(
      MessageDeleteEvent(channelId: 'channel-1', messageId: messageId),
    );
    await pumpEventQueue();

    final channelAfterDelete = await db.channelDao.getChannelById('channel-1');
    expect(channelAfterDelete?.lastMessageId, isNull);
    expect(
      hasUnreadByReadState(
        channelLastMessageId: channelAfterDelete?.lastMessageId,
        ackLastMessageId: ackId,
        fallbackAckMs: 0,
        mentionCount: 0,
      ),
      isFalse,
    );
  });

  test('dm tail delete walks back and keeps the mention count', () async {
    final db = openTestDatabase();
    final olderId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 10));
    final newerId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.dmChannelDao.upsertDmChannels([
      DmChannelsCompanion.insert(
        id: 'dm-1',
        recipientId: 'other',
        recipientIds: const Value('["other"]'),
        lastMessageId: Value(olderId),
        lastMessageTime: Value(dateTimeFromUserSnowflakeOrNull(olderId)!),
      ),
    ]);
    await db.messageDao.upsertMessages([
      _cachedMessage(id: olderId, channelId: 'dm-1', authorId: 'other'),
    ]);
    await db.readStateDao.upsertReadState(
      ReadStatesCompanion(
        channelId: const Value('dm-1'),
        lastMessageId: Value(olderId),
      ),
    );
    final handler = _handlerWithReadState(db);

    await handler.handle(
      MessageCreateEvent(
        message: _message(id: newerId, channelId: 'dm-1', authorId: 'other'),
      ),
    );
    await handler.handle(
      MessageDeleteEvent(channelId: 'dm-1', messageId: newerId),
    );
    await pumpEventQueue();

    final dm = await db.dmChannelDao.getDmChannelById('dm-1');
    final readState = await db.readStateDao.getReadState('dm-1');
    expect(dm?.lastMessageId, olderId);
    expect(
      dm?.lastMessageTime.isAtSameMomentAs(
        dateTimeFromUserSnowflakeOrNull(olderId)!,
      ),
      isTrue,
    );
    expect(dm?.unreadCount, 1);
    expect(readState?.lastMessageId, olderId);
    expect(readState?.mentionCount, 1);
  });

  test(
    'muted incoming DM updates unread presence without mention badge',
    () async {
      final db = openTestDatabase();
      final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
      final messageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
      await db.dmChannelDao.upsertDmChannels([
        DmChannelsCompanion.insert(
          id: 'dm-1',
          recipientId: 'other',
          recipientIds: const Value('["other"]'),
          lastMessageTime: Value(DateTime.utc(2026, 5, 6, 10)),
        ),
      ]);
      await db.readStateDao.upsertReadState(
        ReadStatesCompanion(
          channelId: const Value('dm-1'),
          lastMessageId: Value(ackId),
          mentionCount: const Value(0),
        ),
      );
      await db.userGuildSettingsDao.upsert(
        UserGuildSettingsTableCompanion.insert(
          guildId: '@me',
          data: jsonEncode(
            const UserGuildSettingsResponse(
              guildId: null,
              messageNotifications: UserNotificationSettings.allMessages,
              muted: false,
              muteConfig: null,
              mobilePush: true,
              suppressEveryone: false,
              suppressRoles: false,
              hideMutedChannels: false,
              channelOverrides: {
                'dm-1': ChannelOverrides(
                  collapsed: false,
                  messageNotifications: UserNotificationSettingsInput.inherit,
                  muted: true,
                ),
              },
              version: 1,
            ).toJson(),
          ),
        ),
      );

      final handler = GatewayEventHandler(database: db, currentUserId: 'me');

      await handler.handle(
        MessageCreateEvent(
          message: _message(
            id: messageId,
            channelId: 'dm-1',
            authorId: 'other',
          ),
        ),
      );

      final dm = await db.dmChannelDao.getDmChannelById('dm-1');
      final readState = await db.readStateDao.getReadState('dm-1');
      expect(dm?.lastMessageId, messageId);
      expect(readState?.lastMessageId, ackId);
      expect(readState?.mentionCount, 0);
    },
  );

  test('incoming DM messages increment DM unread count', () async {
    final db = openTestDatabase();
    final messageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.dmChannelDao.upsertDmChannels([
      DmChannelsCompanion.insert(
        id: 'dm-1',
        recipientId: 'other',
        recipientIds: const Value('["other"]'),
        lastMessageTime: Value(DateTime.utc(2026, 5, 6, 10)),
      ),
    ]);

    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(
      MessageCreateEvent(
        message: _message(id: messageId, channelId: 'dm-1', authorId: 'other'),
      ),
    );

    final dm = await db.dmChannelDao.getDmChannelById('dm-1');
    final readState = await db.readStateDao.getReadState('dm-1');
    expect(dm?.unreadCount, 1);
    expect(readState?.mentionCount, 1);
  });
  test(
    'auto-acked channel suppresses incoming mention at the source',
    () async {
      final db = openTestDatabase();
      final messageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'general',
        ),
      );
      await db.memberDao.upsertMember(
        MembersCompanion.insert(
          userId: 'me',
          guildId: 'guild-1',
          roleIdsJson: const Value('["role-1"]'),
        ),
      );
      final handler = GatewayEventHandler(
        database: db,
        currentUserId: 'me',
        isAutoAckActive: (channelId) => channelId == 'channel-1',
      );

      await handler.handle(
        MessageCreateEvent(
          message: _message(
            id: messageId,
            channelId: 'channel-1',
            authorId: 'other',
            mentionRoles: const ['role-1'],
          ),
        ),
      );

      final readState = await db.readStateDao.getReadState('channel-1');
      expect(readState?.lastMessageId, messageId);
      expect(readState?.mentionCount, 0);
    },
  );

  test('plain message marks never-acked guild channel unread', () async {
    final db = openTestDatabase();
    final messageId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
      ),
    );
    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(
      MessageCreateEvent(
        message: _message(
          id: messageId,
          channelId: 'channel-1',
          authorId: 'other',
        ),
      ),
    );

    final readState = await db.readStateDao.getReadState('channel-1');
    final channel = await db.channelDao.getChannelById('channel-1');
    expect(readState, isNotNull);
    expect(readState?.mentionCount, 0);
    expect(channel?.lastMessageId, messageId);
    expect(
      compareSnowflakeIds(readState!.lastMessageId, messageId),
      lessThan(0),
    );
  });

  test('incremental ready preserves a local manual unread', () async {
    final db = openTestDatabase();
    final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
    final stickyId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(_readyEvent());
    await db.readStateDao.upsertReadState(
      ReadStatesCompanion(
        channelId: const Value('channel-1'),
        lastMessageId: Value(ackId),
        mentionCount: const Value(0),
        manual: const Value(true),
        stickyUnreadMessageId: Value(stickyId),
      ),
    );

    await handler.handle(
      _readyEvent(
        readStates: [GatewayReadState(id: 'channel-1', lastMessageId: ackId)],
      ),
    );

    final readState = await db.readStateDao.getReadState('channel-1');
    expect(readState?.manual, isTrue);
    expect(readState?.stickyUnreadMessageId, stickyId);
  });

  test(
    'incremental ready clears manual unread when server ack advances',
    () async {
      final db = openTestDatabase();
      final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
      final stickyId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
      final advancedAck = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 13));
      final handler = GatewayEventHandler(database: db, currentUserId: 'me');

      await handler.handle(_readyEvent());
      await db.readStateDao.upsertReadState(
        ReadStatesCompanion(
          channelId: const Value('channel-1'),
          lastMessageId: Value(ackId),
          mentionCount: const Value(0),
          manual: const Value(true),
          stickyUnreadMessageId: Value(stickyId),
        ),
      );

      await handler.handle(
        _readyEvent(
          readStates: [
            GatewayReadState(id: 'channel-1', lastMessageId: advancedAck),
          ],
        ),
      );

      final readState = await db.readStateDao.getReadState('channel-1');
      expect(readState?.lastMessageId, advancedAck);
      expect(readState?.manual, isFalse);
      expect(readState?.stickyUnreadMessageId, isNull);
    },
  );

  test('READY bulk read states mix keep and clear manual sticky', () async {
    final db = openTestDatabase();
    final keepAck = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
    final stickyKeep = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    final clearAck = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
    final stickyClear = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    final advancedAck = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 13));
    final plainAck = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 10));
    final handler = GatewayEventHandler(database: db, currentUserId: 'me');

    await handler.handle(_readyEvent());
    await db.readStateDao.upsertReadStates([
      ReadStatesCompanion(
        channelId: const Value('keep'),
        lastMessageId: Value(keepAck),
        mentionCount: const Value(0),
        manual: const Value(true),
        stickyUnreadMessageId: Value(stickyKeep),
      ),
      ReadStatesCompanion(
        channelId: const Value('clear'),
        lastMessageId: Value(clearAck),
        mentionCount: const Value(0),
        manual: const Value(true),
        stickyUnreadMessageId: Value(stickyClear),
      ),
    ]);

    await handler.handle(
      _readyEvent(
        readStates: [
          GatewayReadState(id: 'keep', lastMessageId: keepAck),
          GatewayReadState(id: 'clear', lastMessageId: advancedAck),
          GatewayReadState(
            id: 'plain',
            lastMessageId: plainAck,
            mentionCount: 2,
          ),
        ],
      ),
    );

    final keep = await db.readStateDao.getReadState('keep');
    final clear = await db.readStateDao.getReadState('clear');
    final plain = await db.readStateDao.getReadState('plain');
    expect(keep?.manual, isTrue);
    expect(keep?.stickyUnreadMessageId, stickyKeep);
    expect(clear?.manual, isFalse);
    expect(clear?.stickyUnreadMessageId, isNull);
    expect(clear?.lastMessageId, advancedAck);
    expect(plain?.lastMessageId, plainAck);
    expect(plain?.mentionCount, 2);
    expect(plain?.manual, isFalse);
  });

  test(
    'READY duplicate channel ids fold forward and keep cleared manual',
    () async {
      final db = openTestDatabase();
      final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
      final stickyId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
      final advancedAck = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 13));
      final handler = GatewayEventHandler(database: db, currentUserId: 'me');

      await handler.handle(_readyEvent());
      await db.readStateDao.upsertReadState(
        ReadStatesCompanion(
          channelId: const Value('channel-1'),
          lastMessageId: Value(ackId),
          mentionCount: const Value(0),
          manual: const Value(true),
          stickyUnreadMessageId: Value(stickyId),
        ),
      );

      await handler.handle(
        _readyEvent(
          readStates: [
            GatewayReadState(id: 'channel-1', lastMessageId: advancedAck),
            GatewayReadState(id: 'channel-1', lastMessageId: ackId),
          ],
        ),
      );

      final readState = await db.readStateDao.getReadState('channel-1');
      expect(readState?.lastMessageId, ackId);
      expect(readState?.manual, isFalse);
      expect(readState?.stickyUnreadMessageId, isNull);
    },
  );

  test(
    'server ack does not double-count a mention still pending in the batcher',
    () async {
      final db = openTestDatabase();
      final batcher = ReadStateWriteBatcher(
        database: db,
        window: const Duration(hours: 1),
        mentionWindow: const Duration(hours: 1),
      );
      addTearDown(batcher.clearAll);

      final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
      final mentionId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'general',
        ),
      );
      await db.memberDao.upsertMember(
        MembersCompanion.insert(
          userId: 'me',
          guildId: 'guild-1',
          roleIdsJson: const Value('["role-1"]'),
        ),
      );
      await db.readStateDao.upsertReadState(
        ReadStatesCompanion(
          channelId: const Value('channel-1'),
          lastMessageId: Value(ackId),
          mentionCount: const Value(0),
        ),
      );

      final handler = GatewayEventHandler(
        database: db,
        currentUserId: 'me',
        readStateWriteBatcher: batcher,
      );

      await handler.handle(
        MessageCreateEvent(
          message: _message(
            id: mentionId,
            channelId: 'channel-1',
            authorId: 'other',
            mentionRoles: const ['role-1'],
          ),
        ),
      );
      expect(batcher.hasPending('channel-1'), isTrue);

      await handler.handle(
        MessageAckEvent(
          channelId: 'channel-1',
          messageId: ackId,
          mentionCount: 1,
          manual: false,
        ),
      );

      expect(batcher.hasPending('channel-1'), isFalse);
      await batcher.flushAll();
      final readState = await db.readStateDao.getReadState('channel-1');
      expect(readState?.mentionCount, 1);
      expect(readState?.lastMessageId, ackId);
    },
  );

  group('tail delete and the last-message index (#713)', () {
    final ackId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 10));
    final remainingId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
    final deletedId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
    late FluxerDatabase db;
    late ChannelLastMessageIndex index;
    late GatewayEventHandler handler;

    Future<void> seedChannel(List<String> cachedIds) async {
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'general',
          lastMessageId: Value(deletedId),
        ),
      );
      await db.messageDao.upsertMessages([
        for (final id in cachedIds)
          _cachedMessage(id: id, channelId: 'channel-1', authorId: 'other'),
      ]);
      await db.readStateDao.upsertReadState(
        ReadStatesCompanion(
          channelId: const Value('channel-1'),
          lastMessageId: Value(ackId),
        ),
      );
      index.applyBatch(<String, String>{'channel-1': deletedId});
    }

    setUp(() {
      db = openTestDatabase();
      index = ChannelLastMessageIndex();
      addTearDown(index.dispose);
      handler = GatewayEventHandler(
        database: db,
        currentUserId: 'me',
        readStateRepository: ReadStateRepository(FluxerClient(Dio()), db),
        channelLastMessageIndex: index,
      );
    });

    test('deleting the tail with other unread remaining does not mark the '
        'unread summary estimated', () async {
      await seedChannel([ackId, remainingId, deletedId]);

      await handler.handle(
        MessageDeleteEvent(channelId: 'channel-1', messageId: deletedId),
      );

      final String? row = (await db.channelDao.getChannelById(
        'channel-1',
      ))?.lastMessageId;
      expect(row, remainingId);
      expect(index.lastMessageIdFor('channel-1'), remainingId);
      final ChatUnreadSummary summary = computeChatUnreadSummary(
        messages: [
          for (final id in [ackId, remainingId]) ChatUnreadMessageRef(id: id),
        ],
        ackLastMessageId: ackId,
        mentionCount: 0,
        channelLastMessageId: index.lastMessageIdFor('channel-1'),
        hasMoreNewerMessages: false,
        hasMoreOlderMessages: false,
        cachedUnreadCount: 0,
      );
      expect(summary.displayUnreadCount, 1);
      expect(summary.isEstimated, isFalse);
    });

    test('a bulk tail delete rewinds the index to the row', () async {
      await seedChannel([ackId, remainingId, deletedId]);

      await handler.handle(
        MessageDeleteBulkEvent(channelId: 'channel-1', ids: [deletedId]),
      );

      expect(index.lastMessageIdFor('channel-1'), remainingId);
    });

    test(
      'a delete that empties the channel rewinds the pointer to null',
      () async {
        await seedChannel([deletedId]);

        await handler.handle(
          MessageDeleteEvent(channelId: 'channel-1', messageId: deletedId),
        );

        expect(
          (await db.channelDao.getChannelById('channel-1'))?.lastMessageId,
          isNull,
        );
        expect(index.lastMessageIdFor('channel-1'), isNull);
      },
    );

    test('a delete keeps an index pointer that was not deleted', () async {
      await seedChannel([ackId, remainingId, deletedId]);
      final newerId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 13));
      index.applyBatch(<String, String>{'channel-1': newerId});

      await handler.handle(
        MessageDeleteEvent(channelId: 'channel-1', messageId: deletedId),
      );

      expect(index.lastMessageIdFor('channel-1'), newerId);
    });
  });

  test(
    'a DM settings update with a null guild id is stored under @me',
    () async {
      final db = openTestDatabase();
      final handler = GatewayEventHandler(database: db, currentUserId: 'me');

      await handler.handle(
        const UserGuildSettingsUpdateEvent(
          guildId: null,
          data: <String, dynamic>{
            'guild_id': null,
            'muted': false,
            'channel_overrides': <String, dynamic>{
              'dm-9': <String, dynamic>{'muted': true},
            },
            'version': 3,
          },
        ),
      );
      await pumpEventQueue();

      final row = await db.userGuildSettingsDao.getByGuildId('@me');
      final decoded = UserGuildSettingsResponse.fromJson(
        jsonDecode(row!.data) as Map<String, dynamic>,
      );
      expect(decoded.channelOverrides?['dm-9']?.muted, isTrue);
    },
  );

  test(
    'created messages use the ack cursor and own messages cancel http',
    () async {
      final _ReadStateSqlCounter counter = _ReadStateSqlCounter();
      final FluxerDatabase db = FluxerDatabase.forTesting(
        NativeDatabase.memory().interceptWith(counter),
      );
      addTearDown(db.close);
      final String olderId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 11));
      final String firstId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));
      final String secondId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 13));
      final String ownId = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 14));
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'general',
        ),
      );
      await db.readStateDao.upsertReadState(
        ReadStatesCompanion(
          channelId: const Value('channel-1'),
          lastMessageId: Value(olderId),
          mentionCount: const Value(0),
        ),
      );
      final ReadStateWriteBatcher writeBatcher = ReadStateWriteBatcher(
        database: db,
      );
      addTearDown(writeBatcher.clearAll);
      final adapter = _ReadStateAckAdapter();
      final AckBatcher http = _ackBatcher(adapter)
        ..queue(
          channelId: 'channel-1',
          messageId: olderId,
          immediate: false,
          hadMentions: false,
        );
      final handler = GatewayEventHandler(
        database: db,
        currentUserId: 'me',
        ackBatcher: http,
        readStateWriteBatcher: writeBatcher,
        isAutoAckActive: (_) => true,
        isAtLiveTail: (_) => true,
      );

      await handler.handle(
        MessageCreateEvent(
          message: _message(
            id: firstId,
            channelId: 'channel-1',
            authorId: 'other',
          ),
        ),
      );
      counter
        ..selects = 0
        ..writes = 0;
      await handler.handle(
        MessageCreateEvent(
          message: _message(
            id: secondId,
            channelId: 'channel-1',
            authorId: 'other',
          ),
        ),
      );
      expect(counter.selects, 0);
      expect(counter.writes, 0);
      expect(
        (await db.readStateDao.getReadState('channel-1'))?.lastMessageId,
        olderId,
      );
      expect(
        (await writeBatcher.ensureCursor('channel-1')).lastMessageId,
        secondId,
      );

      await handler.handle(
        MessageCreateEvent(
          message: _message(id: ownId, channelId: 'channel-1', authorId: 'me'),
        ),
      );
      await http.flushPending(force: true);
      expect(adapter.ackedReadStates, isEmpty);
      expect(
        (await writeBatcher.ensureCursor('channel-1')).lastMessageId,
        ownId,
      );
      expect(
        (await db.readStateDao.getReadState('channel-1'))?.lastMessageId,
        ownId,
      );
    },
  );
}

class _ReadStateSqlCounter extends QueryInterceptor {
  int selects = 0;
  int writes = 0;

  void _count(String statement, {required bool write}) {
    if (!statement.contains('read_states')) {
      return;
    }
    if (write) {
      writes += 1;
    } else {
      selects += 1;
    }
  }

  @override
  Future<List<Map<String, Object?>>> runSelect(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) {
    _count(statement, write: false);
    return super.runSelect(executor, statement, args);
  }

  @override
  Future<int> runInsert(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) {
    _count(statement, write: true);
    return super.runInsert(executor, statement, args);
  }

  @override
  Future<int> runUpdate(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) {
    _count(statement, write: true);
    return super.runUpdate(executor, statement, args);
  }

  @override
  Future<void> runBatched(
    QueryExecutor executor,
    BatchedStatements statements,
  ) {
    for (final String statement in statements.statements) {
      _count(statement, write: true);
    }
    return super.runBatched(executor, statements);
  }
}
