import 'dart:async';

import 'package:clock/clock.dart';
import 'package:fluxer_app/core/database/daos/message_segment_dao.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/channel_last_message_index.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';

const int kMessageWriteBatchMs = 50;
const int kMessageWriteBatchMaxSize = 50;
const int kMessageWriteMinIntervalMs = 150;
const int kMessageWriteMaxAttempts = 3;

typedef MessageWriteBatcherFlushCallback =
    void Function(Map<String, String> channelLastMessageIds);

class MessageWriteBatcher {
  MessageWriteBatcher({
    required this._database,
    this._channelLastMessageIndex,
    this._window = const Duration(milliseconds: kMessageWriteBatchMs),
    this._maxBatchSize = kMessageWriteBatchMaxSize,
    this._minIntervalBetweenFlushes = const Duration(
      milliseconds: kMessageWriteMinIntervalMs,
    ),
    this._onFlush,
  });

  final FluxerDatabase _database;
  final ChannelLastMessageIndex? _channelLastMessageIndex;
  final Duration _window;
  final int _maxBatchSize;
  final Duration _minIntervalBetweenFlushes;
  final MessageWriteBatcherFlushCallback? _onFlush;

  final List<_PendingMessageWrite> _pending = <_PendingMessageWrite>[];
  final Set<String> _inFlightKeys = <String>{};
  Timer? _timer;
  Future<bool>? _flushing;
  DateTime? _lastFlushAt;

  bool get hasPending => _pending.isNotEmpty;

  void enqueueMessage({
    required MessagesCompanion companion,
    required String channelId,
    required String messageId,
    DmLastMessageUpdate? dmUpdate,
    bool countsTowardThread = false,
    String? previousLastMessageId,
  }) {
    _pending.add(
      _PendingMessageWrite(
        companion: companion,
        channelId: channelId,
        messageId: messageId,
        dmUpdate: dmUpdate,
        countsTowardThread: countsTowardThread,
        previousLastMessageId: previousLastMessageId,
      ),
    );
    _scheduleFlush();
    if (_pending.length >= _maxBatchSize && _canFlushImmediately()) {
      unawaited(_flushOnce());
    }
  }

  Set<String> dropPending(String channelId, Iterable<String> messageIds) {
    final Set<String> ids = messageIds.toSet();
    final Set<String> threadCounted = <String>{};
    if (ids.isEmpty) {
      return threadCounted;
    }
    _pending.removeWhere((_PendingMessageWrite write) {
      final bool drop =
          write.channelId == channelId && ids.contains(write.messageId);
      if (drop && write.countsTowardThread) {
        threadCounted.add(write.messageId);
      }
      return drop;
    });
    return threadCounted;
  }

  bool mergePendingUpdate(MessagesCompanion update) {
    final int index = _pending.indexWhere(
      (_PendingMessageWrite write) =>
          write.channelId == update.channelId.value &&
          write.messageId == update.id.value,
    );
    if (index == -1) {
      return false;
    }
    final _PendingMessageWrite write = _pending[index];
    final MessagesCompanion queued = write.companion;
    final DmLastMessageUpdate? dmUpdate = write.dmUpdate;
    _pending[index] = write.withCompanion(
      dmUpdate: dmUpdate != null && update.content.present
          ? DmLastMessageUpdate(
              messageId: dmUpdate.messageId,
              content: update.content.value,
              authorId: dmUpdate.authorId,
              timestamp: dmUpdate.timestamp,
            )
          : dmUpdate,
      update.copyWith(
        reactionsJson: update.reactionsJson.present
            ? update.reactionsJson
            : queued.reactionsJson,
        threadJson: update.threadJson.present
            ? update.threadJson
            : queued.threadJson,
        pollJson: update.pollJson.present ? update.pollJson : queued.pollJson,
        replyToId: update.replyToId.present
            ? update.replyToId
            : queued.replyToId,
        messageReferenceJson: update.messageReferenceJson.present
            ? update.messageReferenceJson
            : queued.messageReferenceJson,
        callJson: update.callJson.present ? update.callJson : queued.callJson,
        editedTimestamp: update.editedTimestamp.present
            ? update.editedTimestamp
            : queued.editedTimestamp,
        clientNonce: update.clientNonce.present
            ? update.clientNonce
            : queued.clientNonce,
      ),
    );
    return true;
  }

  Future<void> settle(String channelId, Iterable<String> messageIds) async {
    final Set<String> ids = messageIds.toSet();
    final bool pending = _pending.any(
      (_PendingMessageWrite write) =>
          write.channelId == channelId && ids.contains(write.messageId),
    );
    if (pending) {
      await flush();
      return;
    }
    final Future<bool>? inFlight = _flushing;
    if (inFlight != null &&
        ids.any((String id) => _inFlightKeys.contains(_key(channelId, id)))) {
      await inFlight;
    }
  }

  static String _key(String channelId, String messageId) =>
      '$channelId:$messageId';

  bool _canFlushImmediately() {
    final DateTime? lastFlush = _lastFlushAt;
    if (lastFlush == null) {
      return true;
    }
    return clock.now().difference(lastFlush) >= _minIntervalBetweenFlushes;
  }

  Future<void> flush() async {
    while (true) {
      final Future<bool>? inFlight = _flushing;
      if (inFlight != null) {
        await inFlight;
        continue;
      }
      if (_pending.isEmpty) {
        _cancelTimer();
        return;
      }
      if (!await _flushOnce()) {
        return;
      }
    }
  }

  Future<void> flushAll() => flush();

  Future<void> dispose() => flush();

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void _scheduleFlush() {
    if (_timer != null) {
      return;
    }
    final DateTime now = clock.now();
    final DateTime? lastFlush = _lastFlushAt;
    Duration delay = _window;
    if (lastFlush != null) {
      final Duration sinceLastFlush = now.difference(lastFlush);
      if (sinceLastFlush < _minIntervalBetweenFlushes) {
        final Duration remaining = _minIntervalBetweenFlushes - sinceLastFlush;
        if (remaining > delay) {
          delay = remaining;
        }
      }
    }
    _timer = Timer(delay, () {
      _timer = null;
      unawaited(_flushOnce());
    });
  }

  Future<bool> _flushOnce() async {
    final Future<bool>? inFlight = _flushing;
    if (inFlight != null) {
      return await inFlight;
    }
    _cancelTimer();
    if (_pending.isEmpty) {
      return true;
    }
    final List<_PendingMessageWrite> batch = List<_PendingMessageWrite>.of(
      _pending,
    );
    _pending.clear();
    _inFlightKeys.addAll(
      batch.map(
        (_PendingMessageWrite write) => _key(write.channelId, write.messageId),
      ),
    );
    final Future<bool> future = _applyFlush(batch);
    _flushing = future;
    try {
      return await future;
    } finally {
      _flushing = null;
      _inFlightKeys.clear();
      if (_pending.isNotEmpty) {
        _scheduleFlush();
      }
    }
  }

  Future<void> _extendSegments(List<_PendingMessageWrite> batch) async {
    final Map<String, List<_PendingMessageWrite>> byChannel =
        <String, List<_PendingMessageWrite>>{};
    for (final _PendingMessageWrite write in batch) {
      byChannel
          .putIfAbsent(write.channelId, () => <_PendingMessageWrite>[])
          .add(write);
    }
    for (final MapEntry<String, List<_PendingMessageWrite>> entry
        in byChannel.entries) {
      final List<_PendingMessageWrite> writes = entry.value
        ..sort(
          (_PendingMessageWrite a, _PendingMessageWrite b) =>
              compareSnowflakeIds(a.messageId, b.messageId),
        );
      await extendMessageSegmentsWithLiveMessages(
        _database,
        channelId: entry.key,
        messages: <({String id, String? previousLastMessageId})>[
          for (final _PendingMessageWrite write in writes)
            (
              id: write.messageId,
              previousLastMessageId: write.previousLastMessageId,
            ),
        ],
      );
    }
  }

  Future<bool> _applyFlush(List<_PendingMessageWrite> batch) async {
    _lastFlushAt = clock.now();
    final Map<String, String> lastMessageIds = <String, String>{};
    final Map<String, DmLastMessageUpdate> dmUpdates =
        <String, DmLastMessageUpdate>{};
    final Map<String, int> threadDeltas = <String, int>{};
    for (final _PendingMessageWrite write in batch) {
      final String? previous = lastMessageIds[write.channelId];
      if (previous == null ||
          compareSnowflakeIds(write.messageId, previous) >= 0) {
        lastMessageIds[write.channelId] = write.messageId;
        final DmLastMessageUpdate? dmUpdate = write.dmUpdate;
        if (dmUpdate != null) {
          dmUpdates[write.channelId] = dmUpdate;
        }
      }
      if (write.countsTowardThread) {
        threadDeltas[write.channelId] =
            (threadDeltas[write.channelId] ?? 0) + 1;
      }
    }
    try {
      await _database.transaction(() async {
        await _database.messageDao.upsertMessages(<MessagesCompanion>[
          for (final _PendingMessageWrite write in batch) write.companion,
        ]);
        await _extendSegments(batch);
        for (final MapEntry<String, int> entry in threadDeltas.entries) {
          await _database.threadDao.bumpMessageCounters(
            entry.key,
            delta: entry.value,
          );
        }
        for (final MapEntry<String, String> entry in lastMessageIds.entries) {
          await _database.channelDao.advanceLastMessageIdSilently(
            entry.key,
            entry.value,
          );
        }
        for (final MapEntry<String, DmLastMessageUpdate> entry
            in dmUpdates.entries) {
          final DmLastMessageUpdate update = entry.value;
          await _database.dmChannelDao.updateLastMessage(
            entry.key,
            update.messageId,
            update.content,
            update.authorId,
            update.timestamp,
          );
        }
      });
      _channelLastMessageIndex?.applyBatch(lastMessageIds);
      _onFlush?.call(lastMessageIds);
      return true;
    } on Object catch (e, st) {
      talker.error('[MessageWriteBatcher] flush failed', e, st);
      if (batch.length > 1) {
        bool allWritten = true;
        for (final _PendingMessageWrite write in batch) {
          allWritten =
              await _applyFlush(<_PendingMessageWrite>[write]) && allWritten;
        }
        return allWritten;
      }
      final List<_PendingMessageWrite> retry = <_PendingMessageWrite>[
        for (final _PendingMessageWrite write in batch)
          if (write.attempts + 1 < kMessageWriteMaxAttempts) write.retried(),
      ];
      if (retry.length < batch.length) {
        talker.warning(
          '[MessageWriteBatcher] dropping ${batch.length - retry.length} '
          'writes after $kMessageWriteMaxAttempts attempts',
        );
      }
      _pending.insertAll(0, retry);
      return false;
    }
  }
}

Future<void> extendMessageSegmentsWithLiveMessages(
  FluxerDatabase database, {
  required String channelId,
  required List<({String id, String? previousLastMessageId})> messages,
}) async {
  if (messages.isEmpty) {
    return;
  }
  final MessageSegmentRange? segment = await database.messageSegmentDao
      .newestSegment(channelId);
  if (segment == null) {
    return;
  }
  int extendedTo = segment.newest;
  for (final ({String id, String? previousLastMessageId}) message in messages) {
    final int? id = int.tryParse(message.id);
    final int? previous = int.tryParse(message.previousLastMessageId ?? '');
    if (id == null || previous == null || previous > extendedTo) {
      break;
    }
    if (id > extendedTo) {
      extendedTo = id;
    }
  }
  if (extendedTo > segment.newest) {
    await database.messageSegmentDao.addRange(
      channelId,
      segment.oldest,
      extendedTo,
    );
  }
}

class _PendingMessageWrite {
  const _PendingMessageWrite({
    required this.companion,
    required this.channelId,
    required this.messageId,
    required this.dmUpdate,
    required this.countsTowardThread,
    this.previousLastMessageId,
    this.attempts = 0,
  });

  final MessagesCompanion companion;
  final String channelId;
  final String messageId;
  final DmLastMessageUpdate? dmUpdate;
  final bool countsTowardThread;
  final String? previousLastMessageId;
  final int attempts;

  _PendingMessageWrite withCompanion(
    MessagesCompanion next, {
    DmLastMessageUpdate? dmUpdate,
  }) => _PendingMessageWrite(
    companion: next,
    channelId: channelId,
    messageId: messageId,
    dmUpdate: dmUpdate ?? this.dmUpdate,
    countsTowardThread: countsTowardThread,
    previousLastMessageId: previousLastMessageId,
    attempts: attempts,
  );

  _PendingMessageWrite retried() => _PendingMessageWrite(
    companion: companion,
    channelId: channelId,
    messageId: messageId,
    dmUpdate: dmUpdate,
    countsTowardThread: countsTowardThread,
    previousLastMessageId: previousLastMessageId,
    attempts: attempts + 1,
  );
}

class DmLastMessageUpdate {
  const DmLastMessageUpdate({
    required this.messageId,
    required this.content,
    required this.authorId,
    required this.timestamp,
  });

  final String messageId;
  final String content;
  final String authorId;
  final DateTime timestamp;
}
