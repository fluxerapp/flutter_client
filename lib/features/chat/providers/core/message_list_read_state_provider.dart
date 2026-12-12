import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as drift_db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/keep_alive_for.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/channels/data/read_state_write_batcher.dart';
import 'package:fluxer_app/features/channels/providers/read_state_write_batcher_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'message_list_read_state_provider.g.dart';

@visibleForTesting
const Duration kMessageListReadStateRetention = Duration(seconds: 60);

typedef MessageListUnreadAckFields = ({
  bool manual,
  String? lastMessageId,
  int mentionCount,
});

@visibleForTesting
// Riverpod family type is not expressible without this ignore.
// ignore: specify_nonobvious_property_types
final messageListReadStateProvider = StreamProvider.autoDispose
    .family<MessageListUnreadAckFields, String>((ref, channelId) {
      final db = ref.watch(fluxerDatabaseProvider);
      return db.readStateDao.watchReadState(channelId).map((
        drift_db.ReadState? row,
      ) {
        return (
          manual: row?.manual ?? false,
          lastMessageId: row?.lastMessageId,
          mentionCount: row?.mentionCount ?? 0,
        );
      });
    });

@riverpod
class MessageListEffectiveReadState extends _$MessageListEffectiveReadState {
  @override
  AsyncValue<MessageListUnreadAckFields> build(String channelId) {
    keepAliveFor(ref, kMessageListReadStateRetention);
    final ReadStateWriteBatcher batcher = ref.watch(
      readStateWriteBatcherProvider,
    );
    final ProviderSubscription<AsyncValue<MessageListUnreadAckFields>> stored =
        ref.container.listen(
          messageListReadStateProvider(channelId),
          (_, AsyncValue<MessageListUnreadAckFields> next) =>
              state = _withPendingAck(batcher, next),
        );
    final VoidCallback stopOverlay = batcher.listenOverlay(
      channelId,
      () => _applyPendingAck(batcher, stored.read()),
    );
    ref.onDispose(() {
      stopOverlay();
      stored.close();
    });
    return _withPendingAck(batcher, stored.read());
  }

  void _applyPendingAck(
    ReadStateWriteBatcher batcher,
    AsyncValue<MessageListUnreadAckFields> stored,
  ) {
    final AsyncValue<MessageListUnreadAckFields> next = _withPendingAck(
      batcher,
      stored,
    );
    final MessageListUnreadAckFields? fields = next.value;
    if (fields == null) {
      return;
    }
    final bool movesBack =
        compareSnowflakeIds(fields.lastMessageId, state.value?.lastMessageId) <
        0;
    if (movesBack && !fields.manual) {
      return;
    }
    state = next;
  }

  AsyncValue<MessageListUnreadAckFields> _withPendingAck(
    ReadStateWriteBatcher batcher,
    AsyncValue<MessageListUnreadAckFields> stored,
  ) => stored.whenData((MessageListUnreadAckFields fields) {
    final drift_db.ReadState? effective = batcher.effectiveReadState(
      channelId,
      drift_db.ReadState(
        channelId: channelId,
        lastMessageId: fields.lastMessageId,
        mentionCount: fields.mentionCount,
        manual: fields.manual,
      ),
    );
    return effective == null
        ? fields
        : (
            manual: effective.manual,
            lastMessageId: effective.lastMessageId,
            mentionCount: effective.mentionCount,
          );
  });
}
