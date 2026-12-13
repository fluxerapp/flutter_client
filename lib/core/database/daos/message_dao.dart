import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/drift_stream_utils.dart';

import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/database/tables/messages.dart';
import 'package:fluxer_app/features/chat/domain/message.dart'
    show MessageDeliveryState, messageTypePollResult;
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/domain/message_translation.dart';

part 'message_dao.g.dart';

typedef MessageKey = ({String channelId, String id});

const Duration _kRecentDeletionWindow = Duration(minutes: 2);

@DriftAccessor(tables: [Messages])
class MessageDao extends DatabaseAccessor<FluxerDatabase>
    with _$MessageDaoMixin {
  MessageDao(super.attachedDatabase);

  Future<List<Message>> getMessages(
    String channelId, {
    int limit = 50,
    String? beforeId,
  }) async {
    final query = select(messages)
      ..where((m) => m.channelId.equals(channelId))
      ..orderBy([
        (m) => OrderingTerm.desc(m.id.cast<int>()),
        (m) => OrderingTerm.desc(m.timestamp),
      ])
      ..limit(limit);

    if (beforeId != null) {
      final int? beforeSnowflake = int.tryParse(beforeId);
      if (beforeSnowflake == null) {
        return const <Message>[];
      }
      query.where((m) => m.id.cast<int>().isSmallerThanValue(beforeSnowflake));
    }

    final results = await query.get();
    return results.reversed.toList();
  }

  Future<void> upsertMessage(MessagesCompanion message) =>
      upsertMessages(<MessagesCompanion>[message]);

  Future<void> upsertMessages(
    List<MessagesCompanion> incoming, {
    Map<MessageKey, MessageTranslationSnapshot>? snapshots,
  }) async {
    _forgetExpiredDeletions();
    final List<MessagesCompanion> messageList = _recentlyDeleted.isEmpty
        ? incoming
        : <MessagesCompanion>[
            for (final MessagesCompanion message in incoming)
              if (!_recentlyDeleted.containsKey(_deletionKey(message))) message,
          ];
    if (messageList.isEmpty) {
      return;
    }
    final List<MessageKey> keys = <MessageKey>[
      for (final MessagesCompanion message in messageList)
        if (_keyOf(message) case final MessageKey key) key,
    ];
    final Map<MessageKey, MessageTranslationSnapshot> existing =
        snapshots ?? await getTranslationSnapshots(keys);
    final List<MessageKey> nonceLookupKeys = <MessageKey>[
      for (final MessagesCompanion message in messageList)
        if (_keyOf(message) case final MessageKey key
            when !message.clientNonce.present ||
                message.clientNonce.value == null)
          key,
    ];
    final Map<MessageKey, String> existingNonces = await _clientNonces(
      nonceLookupKeys,
    );
    final List<MessagesCompanion> companions = <MessagesCompanion>[
      for (final MessagesCompanion message in await _keepKnownPollResults(
        messageList,
      ))
        _keepExistingNonce(
          _clearStaleTranslation(message, existing[_keyOf(message)]?.content),
          existingNonces[_keyOf(message)],
        ),
    ];
    await batch((b) {
      for (final MessagesCompanion message in companions) {
        b.insert(
          messages,
          message,
          onConflict: DoUpdate(
            (_) => message,
            where: _keepsNewerEdit(message.editedTimestamp),
          ),
        );
      }
    });
  }

  Future<List<MessagesCompanion>> _keepKnownPollResults(
    List<MessagesCompanion> incoming,
  ) async {
    final Map<MessageKey, MessagePoll> partial = <MessageKey, MessagePoll>{};
    for (final MessagesCompanion message in incoming) {
      final MessagePoll? poll = message.pollJson.present
          ? MessagePoll.tryDecode(message.pollJson.value)
          : null;
      if (poll == null || !poll.needsStoredResults) {
        continue;
      }
      if (_keyOf(message) case final MessageKey key) {
        partial[key] = poll;
      }
    }
    if (partial.isEmpty) {
      return incoming;
    }
    final Map<MessageKey, MessagePoll> known = <MessageKey, MessagePoll>{};
    for (final MapEntry<MessageKey, MessagePoll>(:key, :value)
        in partial.entries) {
      final MessagePoll? stored = await getPoll(key.channelId, key.id);
      if (stored != null) {
        known[key] = stored.mergeUpdate(value);
      }
    }
    return <MessagesCompanion>[
      for (final MessagesCompanion message in incoming)
        if (known[_keyOf(message)] case final MessagePoll poll)
          message.copyWith(pollJson: Value(poll.encode()))
        else
          message,
    ];
  }

  Expression<bool> Function($MessagesTable old)? _keepsNewerEdit(
    Value<DateTime?> incoming,
  ) {
    if (!incoming.present) {
      return null;
    }
    final DateTime? edited = incoming.value;
    return ($MessagesTable old) => edited == null
        ? old.editedTimestamp.isNull()
        : (old.editedTimestamp.isNull() |
              old.editedTimestamp.isSmallerOrEqualValue(edited));
  }

  final Map<String, DateTime> _recentlyDeleted = <String, DateTime>{};

  String? _deletionKey(MessagesCompanion message) =>
      message.channelId.present && message.id.present
      ? '${message.channelId.value}:${message.id.value}'
      : null;

  void _rememberDeletions(String channelId, Iterable<String> ids) {
    final DateTime now = DateTime.now();
    for (final String id in ids) {
      _recentlyDeleted
        ..remove('$channelId:$id')
        ..['$channelId:$id'] = now;
    }
  }

  void _forgetExpiredDeletions() {
    if (_recentlyDeleted.isEmpty) {
      return;
    }
    final DateTime cutoff = DateTime.now().subtract(_kRecentDeletionWindow);
    while (_recentlyDeleted.isNotEmpty &&
        _recentlyDeleted.values.first.isBefore(cutoff)) {
      _recentlyDeleted.remove(_recentlyDeleted.keys.first);
    }
  }

  MessageKey? _keyOf(MessagesCompanion message) =>
      message.channelId.present && message.id.present
      ? (channelId: message.channelId.value, id: message.id.value)
      : null;

  static const int _keyChunkSize = 500;

  Future<List<TypedResult>> _selectByKeys(
    Iterable<MessageKey> keys,
    List<Expression<Object>> columns, {
    Expression<bool>? filter,
  }) async {
    final List<TypedResult> rows = <TypedResult>[];
    for (final List<MessageKey> chunk in _chunked(keys.toList())) {
      final Expression<bool> matches = _matchesKeys(chunk);
      final query = selectOnly(messages)
        ..addColumns(columns)
        ..where(filter == null ? matches : matches & filter);
      rows.addAll(await query.get());
    }
    return rows;
  }

  static Iterable<List<T>> _chunked<T>(List<T> items) sync* {
    for (int start = 0; start < items.length; start += _keyChunkSize) {
      final int end = start + _keyChunkSize;
      yield items.sublist(start, end < items.length ? end : items.length);
    }
  }

  Expression<bool> _matchesKeys(Iterable<MessageKey> keys) {
    final Map<String, List<String>> idsByChannel = <String, List<String>>{};
    for (final MessageKey key in keys) {
      (idsByChannel[key.channelId] ??= <String>[]).add(key.id);
    }
    List<Expression<bool>> level = <Expression<bool>>[
      for (final MapEntry<String, List<String>> entry in idsByChannel.entries)
        messages.channelId.equals(entry.key) & messages.id.isIn(entry.value),
    ];
    while (level.length > 1) {
      level = <Expression<bool>>[
        for (int i = 0; i < level.length; i += 2)
          if (i + 1 < level.length) level[i] | level[i + 1] else level[i],
      ];
    }
    return level.single;
  }

  Expression<bool> _matchesKey(String channelId, String id) =>
      messages.channelId.equals(channelId) & messages.id.equals(id);

  Future<void> saveTranslation({
    required String channelId,
    required String messageId,
    required MessageTranslation? translation,
  }) {
    return (update(
      messages,
    )..where((_) => _matchesKey(channelId, messageId))).write(
      translation == null
          ? const MessagesCompanion(
              translatedContent: Value(null),
              translationSourceLanguage: Value(null),
              translatedSourceContent: Value(null),
              translationTargetLanguage: Value(null),
              translationShowOriginal: Value(false),
            )
          : MessagesCompanion(
              translatedContent: Value(translation.translatedContent),
              translationSourceLanguage: Value(translation.sourceLanguageCode),
              translatedSourceContent: Value(translation.sourceContent),
              translationTargetLanguage: Value(translation.targetLanguageCode),
              translationShowOriginal: Value(translation.showOriginal),
            ),
    );
  }

  Future<Map<MessageKey, MessageTranslationSnapshot>> getTranslationSnapshots(
    List<MessageKey> keys,
  ) async {
    final List<TypedResult> rows = await _selectByKeys(keys, [
      messages.channelId,
      messages.id,
      messages.content,
      messages.translatedContent,
      messages.translationSourceLanguage,
      messages.translatedSourceContent,
      messages.translationTargetLanguage,
      messages.translationShowOriginal,
    ]);
    return <MessageKey, MessageTranslationSnapshot>{
      for (final TypedResult row in rows)
        (
          channelId: row.read(messages.channelId)!,
          id: row.read(messages.id)!,
        ): MessageTranslationSnapshot(
          content: row.read(messages.content)!,
          translation: MessageTranslation.tryParse(
            translatedContent: row.read(messages.translatedContent),
            sourceLanguage: row.read(messages.translationSourceLanguage),
            sourceContent: row.read(messages.translatedSourceContent),
            targetLanguage: row.read(messages.translationTargetLanguage),
            showOriginal: row.read(messages.translationShowOriginal) ?? false,
          ),
        ),
    };
  }

  MessagesCompanion _clearStaleTranslation(
    MessagesCompanion message,
    String? existingContent,
  ) {
    if (!message.content.present ||
        existingContent == null ||
        existingContent == message.content.value) {
      return message;
    }
    return message.copyWith(
      translatedContent: const Value(null),
      translationSourceLanguage: const Value(null),
      translatedSourceContent: const Value(null),
      translationTargetLanguage: const Value(null),
      translationShowOriginal: const Value(false),
    );
  }

  MessagesCompanion _keepExistingNonce(
    MessagesCompanion message,
    String? existingNonce,
  ) {
    if (existingNonce == null || existingNonce.isEmpty) {
      return message;
    }
    if (message.clientNonce.present && message.clientNonce.value != null) {
      return message;
    }
    return message.copyWith(clientNonce: Value(existingNonce));
  }

  Future<Map<MessageKey, String>> _clientNonces(List<MessageKey> keys) async {
    final List<TypedResult> rows = await _selectByKeys(keys, [
      messages.channelId,
      messages.id,
      messages.clientNonce,
    ], filter: messages.clientNonce.isNotNull());
    final Map<MessageKey, String> nonces = <MessageKey, String>{};
    for (final TypedResult row in rows) {
      final String? nonce = row.read(messages.clientNonce);
      if (nonce == null || nonce.isEmpty) {
        continue;
      }
      nonces[(
            channelId: row.read(messages.channelId)!,
            id: row.read(messages.id)!,
          )] =
          nonce;
    }
    return nonces;
  }

  Future<Message?> getMessage(String channelId, String id) => (select(
    messages,
  )..where((_) => _matchesKey(channelId, id))).getSingleOrNull();

  Future<List<Message>> getMessagesByKeys(Iterable<MessageKey> keys) async {
    final List<Message> rows = <Message>[];
    for (final List<MessageKey> chunk in _chunked(keys.toList())) {
      rows.addAll(
        await (select(messages)..where((_) => _matchesKeys(chunk))).get(),
      );
    }
    return rows;
  }

  Future<String?> getReactionsJson(String channelId, String id) {
    final query = selectOnly(messages)
      ..addColumns([messages.reactionsJson])
      ..where(_matchesKey(channelId, id));
    return query
        .map((TypedResult row) => row.read(messages.reactionsJson)!)
        .getSingleOrNull();
  }

  Future<Set<MessageKey>> getExistingMessageKeys(
    Iterable<MessageKey> keys,
  ) async {
    return <MessageKey>{
      for (final TypedResult row in await _selectByKeys(keys, [
        messages.channelId,
        messages.id,
      ]))
        (channelId: row.read(messages.channelId)!, id: row.read(messages.id)!),
    };
  }

  Stream<Message?> watchMessage(String channelId, String id) =>
      (select(messages)..where((_) => _matchesKey(channelId, id)))
          .watchSingleOrNull()
          .suppressDriftCancellation;

  Future<String?> getLastMessageId(String channelId) {
    final GeneratedColumn<String> idColumn = messages.id;
    return (selectOnly(messages)
          ..addColumns([idColumn])
          ..where(messages.channelId.equals(channelId))
          ..orderBy([
            OrderingTerm.desc(messages.id.cast<int>()),
            OrderingTerm.desc(messages.timestamp),
          ])
          ..limit(1))
        .map((TypedResult row) => row.read(idColumn)!)
        .getSingleOrNull();
  }

  Future<Message?> getLastMessage(String channelId) =>
      (select(messages)
            ..where((m) => m.channelId.equals(channelId))
            ..orderBy([
              (m) => OrderingTerm.desc(m.id.cast<int>()),
              (m) => OrderingTerm.desc(m.timestamp),
            ])
            ..limit(1))
          .getSingleOrNull();

  Future<String?> newestServerMessageId(String channelId) async {
    final Message? row =
        await (select(messages)
              ..where(
                (m) =>
                    m.channelId.equals(channelId) &
                    m.deliveryState.equals(MessageDeliveryState.sent.index),
              )
              ..orderBy([
                (m) => OrderingTerm.desc(m.id.cast<int>()),
                (m) => OrderingTerm.desc(m.timestamp),
              ])
              ..limit(1))
            .getSingleOrNull();
    return row?.id;
  }

  Future<int> countRecentMessagesAfter(
    String channelId, {
    required String afterId,
    bool mentionedOnly = false,
    String? excludeAuthorId,
    Set<String> excludedAuthorIds = const <String>{},
    int window = 1000,
  }) async {
    final int? after = int.tryParse(afterId);
    if (after == null) {
      return 0;
    }
    final List<Variable<Object>> variables = <Variable<Object>>[
      Variable<String>(channelId),
      Variable<int>(window),
      Variable<int>(after),
    ];
    final List<String> conditions = <String>['CAST(id AS INTEGER) > ?3'];
    if (mentionedOnly) {
      conditions.add('is_mentioned = 1');
    }
    if (excludeAuthorId != null) {
      variables.add(Variable<String>(excludeAuthorId));
      conditions.add(
        '(author_id != ?${variables.length} OR type = $messageTypePollResult)',
      );
    }
    if (excludedAuthorIds.isNotEmpty) {
      final List<String> placeholders = <String>[];
      for (final String authorId in excludedAuthorIds) {
        variables.add(Variable<String>(authorId));
        placeholders.add('?${variables.length}');
      }
      conditions.add('author_id NOT IN (${placeholders.join(', ')})');
    }
    final QueryRow row = await customSelect(
      'SELECT COUNT(*) AS c FROM ( '
      'SELECT id, author_id, is_mentioned, type FROM messages '
      'WHERE channel_id = ?1 '
      'ORDER BY CAST(id AS INTEGER) DESC, timestamp DESC LIMIT ?2 '
      ') WHERE ${conditions.join(' AND ')}',
      variables: variables,
      readsFrom: <TableInfo<Table, Object?>>{messages},
    ).getSingle();
    return row.read<int>('c');
  }

  Future<Map<String, String>> getLastMessageIds(List<String> channelIds) async {
    return <String, String>{
      for (final List<String> chunk in _chunked(channelIds))
        ...await _getLastMessageIdsChunk(chunk),
    };
  }

  Future<Map<String, String>> _getLastMessageIdsChunk(
    List<String> channelIds,
  ) async {
    final String values = List<String>.filled(
      channelIds.length,
      '(?)',
    ).join(', ');
    final List<QueryRow> rows = await customSelect(
      'WITH ids(channel_id) AS (VALUES $values) '
      'SELECT ids.channel_id AS channel_id, ( '
      'SELECT m.id FROM "messages" m WHERE m.channel_id = ids.channel_id '
      'ORDER BY CAST(m.id AS INTEGER) DESC, m.timestamp DESC LIMIT 1 '
      ') AS last_id FROM ids',
      variables: <Variable<Object>>[
        for (final String channelId in channelIds) Variable<String>(channelId),
      ],
      readsFrom: <TableInfo<Table, Object?>>{messages},
    ).get();
    return <String, String>{
      for (final QueryRow row in rows)
        if (row.readNullable<String>('last_id') case final String id)
          row.read<String>('channel_id'): id,
    };
  }

  Stream<int> watchServerMessageCountAfter(String channelId, String afterId) {
    final Expression<int> count = messages.id.count();
    final query = selectOnly(messages)
      ..addColumns([count])
      ..where(
        messages.channelId.equals(channelId) &
            messages.deliveryState.equals(MessageDeliveryState.sent.index) &
            messages.id.cast<int>().isBiggerThanValue(int.parse(afterId)),
      );
    return query
        .map((TypedResult row) => row.read(count) ?? 0)
        .watchSingle()
        .distinct()
        .suppressDriftCancellation;
  }

  Future<List<Message>> getMessagesAfter(
    String channelId,
    String afterId, {
    int limit = 30,
  }) async {
    final int? afterSnowflake = int.tryParse(afterId);
    if (afterSnowflake == null) {
      return const <Message>[];
    }
    return await (select(messages)
          ..where(
            (m) =>
                m.channelId.equals(channelId) &
                m.id.cast<int>().isBiggerThanValue(afterSnowflake),
          )
          ..orderBy([
            (m) => OrderingTerm.asc(m.id.cast<int>()),
            (m) => OrderingTerm.asc(m.timestamp),
          ])
          ..limit(limit))
        .get();
  }

  Future<List<Message>> getMessagesInSnowflakeRange(
    String channelId,
    String oldestId,
    String newestId,
  ) =>
      (select(messages)
            ..where(
              (m) =>
                  m.channelId.equals(channelId) &
                  m.id.cast<int>().isBiggerOrEqual(
                    Variable<String>(oldestId).cast<int>(),
                  ) &
                  m.id.cast<int>().isSmallerOrEqual(
                    Variable<String>(newestId).cast<int>(),
                  ),
            )
            ..orderBy([(m) => OrderingTerm.asc(m.id.cast<int>())]))
          .get();

  Future<Message?> getPreviousMessage(String channelId, String beforeId) async {
    final int? before = int.tryParse(beforeId);
    if (before == null) {
      return null;
    }
    return await (select(messages)
          ..where(
            (m) =>
                m.channelId.equals(channelId) &
                m.id.cast<int>().isSmallerThanValue(before),
          )
          ..orderBy([(m) => OrderingTerm.desc(m.id.cast<int>())])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<void> updateReactions(
    String channelId,
    String messageId,
    String json,
  ) => customUpdate(
    'UPDATE messages SET reactions_json = ?1 '
    'WHERE channel_id = ?2 AND id = ?3',
    variables: <Variable<Object>>[
      Variable<String>(json),
      Variable<String>(channelId),
      Variable<String>(messageId),
    ],
  );

  Future<MessagePoll?> getPoll(String channelId, String messageId) async {
    final query = selectOnly(messages)
      ..addColumns([messages.pollJson])
      ..where(_matchesKey(channelId, messageId));
    return MessagePoll.tryDecode(
      await query
          .map((TypedResult row) => row.read(messages.pollJson))
          .getSingleOrNull(),
    );
  }

  Future<MessagePoll?> updatePoll(
    String channelId,
    String messageId,
    MessagePoll Function(MessagePoll current) update,
  ) => transaction(() async {
    final MessagePoll? current = await getPoll(channelId, messageId);
    if (current == null) {
      return null;
    }
    final MessagePoll next = update(current);
    if (next != current) {
      await customUpdate(
        'UPDATE messages SET poll_json = ?1 '
        'WHERE channel_id = ?2 AND id = ?3',
        variables: <Variable<Object>>[
          Variable<String>(next.encode()),
          Variable<String>(channelId),
          Variable<String>(messageId),
        ],
      );
    }
    return next;
  });

  Future<void> updateThreadJson({
    required String messageId,
    required String channelId,
    required String? json,
  }) => customUpdate(
    'UPDATE messages SET thread_json = ?1 '
    'WHERE channel_id = ?2 AND id = ?3',
    variables: <Variable<Object>>[
      Variable<String>(json),
      Variable<String>(channelId),
      Variable<String>(messageId),
    ],
  );

  Future<void> deleteMessages(String channelId, List<String> ids) {
    if (ids.isEmpty) {
      return Future.value();
    }
    _rememberDeletions(channelId, ids);
    return (delete(
      messages,
    )..where((m) => m.channelId.equals(channelId) & m.id.isIn(ids))).go();
  }

  // Drops tail rows deleted on the server while offline: https://feedback.fluxer.com/p/1863
  Future<void> deleteServerMessagesBetween(
    String channelId, {
    required String afterId,
    required String upToId,
  }) {
    final int afterSnowflake = int.parse(afterId);
    final int upToSnowflake = int.parse(upToId);
    return (delete(messages)..where(
          (m) =>
              m.channelId.equals(channelId) &
              m.id.cast<int>().isBiggerThanValue(afterSnowflake) &
              m.id.cast<int>().isSmallerOrEqualValue(upToSnowflake) &
              m.deliveryState.equals(MessageDeliveryState.sent.index),
        ))
        .go();
  }

  Future<void> deleteMessagesForChannel(String channelId) =>
      transaction(() async {
        await (delete(
          messages,
        )..where((m) => m.channelId.equals(channelId))).go();
        await attachedDatabase.messageSegmentDao.deleteForChannels(<String>[
          channelId,
        ]);
      });

  Future<void> deleteSentMessagesForChannel(
    String channelId, {
    required String upToId,
    Set<String> preserveMessageIds = const <String>{},
  }) {
    final Set<String> preserve = preserveMessageIds
        .where((String id) => id.isNotEmpty)
        .toSet();
    return transaction(() async {
      await (delete(messages)..where(
            (m) =>
                m.channelId.equals(channelId) &
                m.deliveryState.equals(MessageDeliveryState.sent.index) &
                m.id.cast<int>().isSmallerOrEqual(
                  Variable<String>(upToId).cast<int>(),
                ) &
                (preserve.isEmpty
                    ? const Constant(true)
                    : m.id.isNotIn(preserve)),
          ))
          .go();
      await attachedDatabase.messageSegmentDao.deleteForChannels(<String>[
        channelId,
      ]);
    });
  }

  Future<void> deleteMessagesForChannels(List<String> channelIds) async {
    if (channelIds.isEmpty) {
      return;
    }
    await transaction(() async {
      await (delete(messages)..where((m) => m.channelId.isIn(channelIds))).go();
      await attachedDatabase.messageSegmentDao.deleteForChannels(channelIds);
    });
  }

  Future<void> deleteMessagesOutsideKnownChannels() async {
    await _deleteRowsOutsideKnownChannels();
    await attachedDatabase.messageSegmentDao.clipToStoredRows();
  }

  Future<void> _deleteRowsOutsideKnownChannels() {
    final $ChannelsTable channels = attachedDatabase.channels;
    final $DmChannelsTable dmChannels = attachedDatabase.dmChannels;
    return (delete(messages)..where(
          (m) =>
              m.channelId.isNotInQuery(
                selectOnly(channels)
                  ..addColumns(<Expression<Object>>[channels.id]),
              ) &
              m.channelId.isNotInQuery(
                selectOnly(dmChannels)
                  ..addColumns(<Expression<Object>>[dmChannels.id]),
              ),
        ))
        .go();
  }

  Future<int> keepNewestMessagesForChannel(
    String channelId,
    int limit, {
    Set<String> preserveMessageIds = const <String>{},
  }) async {
    if (limit <= 0) {
      return 0;
    }
    final QueryRow? cutoffRow = await customSelect(
      'SELECT CAST(id AS INTEGER) AS cutoff FROM messages '
      'WHERE channel_id = ?1 '
      'ORDER BY CAST(id AS INTEGER) DESC LIMIT 1 OFFSET ?2',
      variables: <Variable<Object>>[
        Variable<String>(channelId),
        Variable<int>(limit - 1),
      ],
      readsFrom: <TableInfo<Table, Object?>>{messages},
    ).getSingleOrNull();
    final int? cutoff = cutoffRow?.read<int>('cutoff');
    if (cutoff == null) {
      return 0;
    }
    final Set<String> preserve = preserveMessageIds
        .where((String id) => id.isNotEmpty)
        .toSet();
    return await transaction(() async {
      final int deleted =
          await (delete(messages)..where(
                (m) =>
                    m.channelId.equals(channelId) &
                    m.id.cast<int>().isSmallerThanValue(cutoff) &
                    (preserve.isEmpty
                        ? const Constant(true)
                        : m.id.isNotIn(preserve)),
              ))
              .go();
      if (deleted > 0) {
        await attachedDatabase.messageSegmentDao.clipBelow(channelId, cutoff);
      }
      return deleted;
    });
  }

  Future<int> trimOversizedChannels(int limit) async {
    final List<String> channelIds = await channelsWithMoreMessagesThan(limit);
    if (channelIds.isEmpty) {
      return 0;
    }
    final List<QueryRow> draftRows = await customSelect(
      'SELECT channel_id, reply_to_message_id FROM composer_drafts '
      'WHERE reply_to_message_id IS NOT NULL',
      readsFrom: <TableInfo<Table, Object?>>{attachedDatabase.composerDrafts},
    ).get();
    final Map<String, Set<String>> preserved = <String, Set<String>>{};
    for (final QueryRow row in draftRows) {
      preserved
          .putIfAbsent(row.read<String>('channel_id'), () => <String>{})
          .add(row.read<String>('reply_to_message_id'));
    }
    int deleted = 0;
    for (final String channelId in channelIds) {
      deleted += await keepNewestMessagesForChannel(
        channelId,
        limit,
        preserveMessageIds: preserved[channelId] ?? const <String>{},
      );
    }
    return deleted;
  }

  Future<List<String>> channelsWithMoreMessagesThan(int limit) async {
    final List<QueryRow> rows = await customSelect(
      'SELECT channel_id FROM messages GROUP BY channel_id HAVING COUNT(*) > ?',
      variables: <Variable<Object>>[Variable<int>(limit)],
      readsFrom: <TableInfo<Table, Object?>>{messages},
    ).get();
    return <String>[
      for (final QueryRow row in rows) row.read<String>('channel_id'),
    ];
  }

  Future<int> keepNewestMessagesPerChannel(int limit) async {
    int deleted = 0;
    for (final String channelId in await channelsWithMoreMessagesThan(limit)) {
      deleted += await keepNewestMessagesForChannel(channelId, limit);
    }
    return deleted;
  }

  Future<Map<String, Message>> getLastMessageForChannels(
    List<String> channelIds,
  ) async {
    return <String, Message>{
      for (final List<String> chunk in _chunked(channelIds))
        ...await _getLastMessageForChannelsChunk(chunk),
    };
  }

  Future<Map<String, Message>> _getLastMessageForChannelsChunk(
    List<String> channelIds,
  ) async {
    final String placeholders = List.filled(channelIds.length, '?').join(', ');
    final List<Variable<String>> channelVariables = channelIds
        .map(Variable<String>.new)
        .toList();
    final List<Message> latestMessages = await customSelect(
      '''
      SELECT m.channel_id, m.id, m.content, m.type, m.author_id,
             m.attachments_json, m.mentioned_user_ids_json, m.timestamp,
             m.embeds_json, m.poll_json
      FROM messages m
      INNER JOIN (
        SELECT channel_id, MAX(CAST(id AS INTEGER)) AS max_snowflake
        FROM messages
        WHERE channel_id IN ($placeholders)
        GROUP BY channel_id
      ) latest
        ON m.channel_id = latest.channel_id
       AND CAST(m.id AS INTEGER) = latest.max_snowflake
      WHERE m.channel_id IN ($placeholders)
      ''',
      variables: <Variable<Object>>[...channelVariables, ...channelVariables],
      readsFrom: <TableInfo<Table, Object?>>{messages},
    ).map(_messageFromDmListPreviewRow).get();
    return <String, Message>{
      for (final Message message in latestMessages) message.channelId: message,
    };
  }

  Future<void> clearAll() => transaction(() async {
    await delete(messages).go();
    await attachedDatabase.messageSegmentDao.clearAll();
  });
}

Message _messageFromDmListPreviewRow(QueryRow row) {
  return Message(
    id: row.read<String>('id'),
    channelId: row.read<String>('channel_id'),
    authorId: row.read<String>('author_id'),
    authorName: '',
    authorIsBot: false,
    authorIsSystem: false,
    authorPublicFlags: 0,
    content: row.read<String>('content'),
    timestamp: row.read<DateTime>('timestamp'),
    embedsJson: row.read<String>('embeds_json'),
    pollJson: row.read<String?>('poll_json'),
    attachmentsJson: row.read<String>('attachments_json'),
    stickersJson: '[]',
    reactionsJson: '[]',
    messageSnapshotsJson: '[]',
    pinned: false,
    isMentioned: false,
    mentionedUserIdsJson: row.read<String>('mentioned_user_ids_json'),
    mentionChannelsJson: '[]',
    type: row.read<int>('type'),
    flags: 0,
    deliveryState: MessageDeliveryState.sent.index,
    translationShowOriginal: false,
  );
}
