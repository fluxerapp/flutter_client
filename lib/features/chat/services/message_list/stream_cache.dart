import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as drift_db;
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/chat/data/unread_summary.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_viewport.dart';
import 'package:fluxer_app/features/chat/services/message_list/context.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/moderation/providers/local_user_spam_override_provider.dart';
import 'package:fluxer_app/material_ui.dart';

// Riverpod does not export the concrete auto-dispose family type.
// ignore: specify_nonobvious_property_types
final _channelLastMessageIdProvider = StreamProvider.autoDispose
    .family<String?, String>((ref, channelId) {
      final db = ref.watch(fluxerDatabaseProvider);
      return db.channelDao
          .watchChannelById(channelId)
          .map((drift_db.Channel? row) => row?.lastMessageId);
    });

class MessageListStreamCache {
  MessageListStreamCache(this._ctx);

  final MessageListContext _ctx;

  WidgetRef get ref => _ctx.ref;

  ({List<ChannelStreamItem> items, ChannelStreamIndex index})? _cachedStream;

  Object? _cachedStreamKey;

  ChatUnreadSummary? _cachedUnreadSummary;

  Object? _unreadSummaryKey;

  ({List<ChannelStreamItem> items, ChannelStreamIndex index}) channelStreamFor({
    required List<Message> messages,
    required String? oldestUnreadMessageId,
  }) {
    final String? boundaryId = _ctx.anchorEdge == MessageListAnchorEdge.after
        ? _ctx.anchorId
        : null;
    final ChannelCollapseContext collapse = collapseContext();
    final Object key = (
      messages,
      oldestUnreadMessageId,
      boundaryId,
      collapse.currentUserId,
      collapse.blockedUserIds,
      ref.read(localUserSpamOverrideProvider).version,
    );
    final ({List<ChannelStreamItem> items, ChannelStreamIndex index})? cached =
        _cachedStream;
    if (cached != null && _cachedStreamKey == key) {
      return cached;
    }
    final ({List<ChannelStreamItem> items, ChannelStreamIndex index}) built =
        createIndexedChannelStream(
          messages: messages,
          oldestUnreadMessageId: oldestUnreadMessageId,
          groupSplitBoundaryId: boundaryId,
          context: collapse,
        );
    _cachedStreamKey = key;
    _cachedStream = built;
    return built;
  }

  ChannelCollapseContext collapseContext() {
    return ChannelCollapseContext(
      treatSpam: true,
      currentUserId: ref.read(currentUserIdProvider),
      blockedUserIds: ref.read(blockedUserIdsProvider),
      isUserMarkedAsSpammer: ref
          .read(localUserSpamOverrideProvider.notifier)
          .isUserMarkedAsSpammer,
    );
  }

  String? channelLastMessageIdFor(String channelId) {
    if (channelId.isEmpty) {
      return null;
    }
    final String? row = ref
        .read(_channelLastMessageIdProvider(channelId))
        .asData
        ?.value;
    if (row == null) {
      return null;
    }
    final String? indexed = ref
        .read(channelLastMessageIndexProvider(readAccountUserId(ref)))
        .lastMessageIdFor(channelId);
    return compareSnowflakeIds(indexed, row) > 0 ? indexed : row;
  }

  ChatUnreadSummary unreadSummaryFor({
    required List<Message> messages,
    required String? ackLastMessageId,
    required int mentionCount,
    required String? channelLastMessageId,
    required bool hasMoreNewerMessages,
    required bool hasMoreOlderMessages,
    required int cachedUnreadCount,
    required String? currentUserId,
  }) {
    final Object key = (
      messages,
      currentUserId,
      ackLastMessageId,
      mentionCount,
      channelLastMessageId,
      hasMoreNewerMessages,
      hasMoreOlderMessages,
      cachedUnreadCount,
    );
    final ChatUnreadSummary? cached = _cachedUnreadSummary;
    if (cached != null && _unreadSummaryKey == key) {
      return cached;
    }
    final ChatUnreadSummary summary = computeChatUnreadSummary(
      messages: messages
          .where((Message message) => !isLocalOnlyMessage(message))
          .map(
            (Message message) => ChatUnreadMessageRef(
              id: message.id,
              isOwn: countsAsOwnMessage(
                authorId: message.authorId,
                type: message.type,
                currentUserId: currentUserId,
              ),
            ),
          ),
      ackLastMessageId: ackLastMessageId,
      mentionCount: mentionCount,
      channelLastMessageId: channelLastMessageId,
      hasMoreNewerMessages: hasMoreNewerMessages,
      hasMoreOlderMessages: hasMoreOlderMessages,
      cachedUnreadCount: cachedUnreadCount,
    );
    _unreadSummaryKey = key;
    _cachedUnreadSummary = summary;
    return summary;
  }

  int? centerChildIndexForStream(
    Key key,
    List<ChannelStreamItem> stream,
    ChannelStreamIndex index,
    int startInclusive,
    int endExclusive, {
    required bool reverse,
  }) {
    if (key is! ValueKey<String>) {
      return null;
    }
    final String value = key.value;
    const String messagePrefix = 'msg-';
    const String groupPrefix = 'group-';
    final bool isMessageKey = value.startsWith(messagePrefix);
    final int? dataIndex = isMessageKey
        ? index.itemOfMessage(value.substring(messagePrefix.length))
        : value.startsWith(groupPrefix)
        ? index.itemOfGroup(value.substring(groupPrefix.length))
        : index.itemOfDivider(value);
    if (dataIndex == null ||
        dataIndex < startInclusive ||
        dataIndex >= endExclusive) {
      return null;
    }
    if (isMessageKey && stream[dataIndex].type != ChannelStreamType.message) {
      return null;
    }
    if (reverse) {
      return endExclusive - 1 - dataIndex;
    }
    return dataIndex - startInclusive;
  }
}
