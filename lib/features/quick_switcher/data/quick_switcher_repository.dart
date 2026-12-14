import 'package:fluxer_app/core/database/fluxer_database.dart' hide Channel;
import 'package:fluxer_app/features/channels/data/read_state_write_batcher.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/quick_switcher/data/unread_loader.dart';
import 'package:fluxer_app/features/quick_switcher/domain/recent_author.dart';
import 'package:fluxer_app/features/quick_switcher/domain/unread_channel.dart';

class QuickSwitcherRepository {
  const QuickSwitcherRepository(this._database, this._readStateWriteBatcher);

  final FluxerDatabase _database;
  final ReadStateWriteBatcher _readStateWriteBatcher;

  Future<List<Channel>> getGuildChannels() async {
    final Set<String> joined = await _database.threadDao.getJoinedThreadIds();
    return <Channel>[
      for (final row in await _database.channelDao.getAllChannels(
        includeThreads: true,
      ))
        if (!isThreadChannelType(row.type) ||
            (row.threadArchived != true &&
                (joined.contains(row.id) ||
                    row.type != ChannelType.privateThread.wireValue)))
          Channel.fromRow(row),
    ];
  }

  Future<List<RecentAuthor>> getRecentAuthors(
    String channelId, {
    required String? currentUserId,
    int messageLimit = 200,
    int authorLimit = 100,
  }) async {
    final List<Message> messages = await _database.messageDao.getMessages(
      channelId,
      limit: messageLimit,
    );
    final Set<String> seen = <String>{};
    final List<RecentAuthor> authors = <RecentAuthor>[];
    for (final Message message in messages.reversed) {
      if (message.authorId == currentUserId ||
          message.authorIsBot ||
          message.authorIsSystem ||
          message.webhookId != null ||
          !seen.add(message.authorId)) {
        continue;
      }
      authors.add(
        RecentAuthor(
          userId: message.authorId,
          name: message.authorName,
          avatar: message.authorAvatar,
          avatarColor: message.authorAvatarColor,
        ),
      );
      if (authors.length >= authorLimit) {
        break;
      }
    }
    return authors;
  }

  Future<List<QuickSwitcherUnreadChannel>> getUnreadChannels({
    required String? currentUserId,
    required List<DmConversation> conversations,
    bool unreadBadgeCustomizationEnabled = false,
  }) {
    return loadQuickSwitcherUnreadChannels(
      db: _database,
      readStateWriteBatcher: _readStateWriteBatcher,
      currentUserId: currentUserId,
      conversations: conversations,
      unreadBadgeCustomizationEnabled: unreadBadgeCustomizationEnabled,
    );
  }
}
