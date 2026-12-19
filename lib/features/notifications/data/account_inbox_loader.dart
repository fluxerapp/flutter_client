import 'package:fluxer_app/core/database/fluxer_database.dart' as drift_db;
import 'package:fluxer_app/core/desktop/notifications/message_notification_content.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/utils/messages/content_stripper.dart';
import 'package:fluxer_app/features/chat/utils/messages/name_resolvers.dart';
import 'package:fluxer_app/features/notifications/data/mention_header_loader.dart';
import 'package:fluxer_app/features/notifications/domain/account_inbox_activity.dart';
import 'package:fluxer_app/features/notifications/domain/mention_header.dart';
import 'package:fluxer_app/features/notifications/domain/unread_inbox_entry.dart';
import 'package:fluxer_app/features/notifications/providers/mention_filters_provider.dart';

const int _kChannelLimit = 8;
const int _kMentionLimit = 3;
const int _kPreviewMaxLength = 400;
const String _kHiddenSpoiler = '█████';

final RegExp _everyoneMention = RegExp('@(everyone|here)');

List<UnreadInboxEntry> newestAccountInboxEntries(
  List<UnreadInboxEntry> entries,
) {
  final List<UnreadInboxEntry> shown =
      entries.where((UnreadInboxEntry entry) => !entry.isThreadOnly).toList()
        ..sort((UnreadInboxEntry a, UnreadInboxEntry b) {
          final bool mentioned = a.mentionCount > 0;
          if (mentioned != b.mentionCount > 0) {
            return mentioned ? -1 : 1;
          }
          return compareSnowflakeIds(
            b.lastMessageId ?? '0',
            a.lastMessageId ?? '0',
          );
        });
  return shown.take(_kChannelLimit).toList();
}

Future<List<AccountInboxChannel>> loadAccountInboxChannels(
  drift_db.FluxerDatabase db,
  List<UnreadInboxEntry> entries,
) => Future.wait(
  newestAccountInboxEntries(entries).map((UnreadInboxEntry entry) async {
    final MentionHeader header = (await loadMentionHeaderForChannelId(
      db,
      entry.channelId,
    )).header;
    return AccountInboxChannel(
      channelId: entry.channelId,
      type: !header.isDm
          ? header.guildChannelVisualType
          : header.isGroupDm
          ? ChannelType.groupDm
          : ChannelType.dm,
      name: header.primary,
      mentionCount: entry.mentionCount,
      lastMessageId: entry.lastMessageId,
      guildId: entry.guildId,
      guildName: header.isDm ? null : header.secondaryLine,
    );
  }),
);

Future<List<AccountInboxMention>> loadAccountInboxMentions(
  drift_db.FluxerDatabase db,
  List<drift_db.NotificationMentionFeedData> feed, {
  required MentionFilters filters,
  required Set<String> blockedUserIds,
  required String? mediaBaseUrl,
  required Future<bool> Function(String channelId) isHidden,
}) async {
  final List<AccountInboxMention> mentions = <AccountInboxMention>[];
  for (final drift_db.NotificationMentionFeedData row in feed) {
    if (mentions.length == _kMentionLimit) {
      break;
    }
    final drift_db.Message? stored = await db.messageDao.getMessage(
      row.channelId,
      row.messageId,
    );
    if (stored == null ||
        blockedUserIds.contains(stored.authorId) ||
        !_matches(filters, stored.content) ||
        !await isBareChannelReachable(db, row.channelId)) {
      continue;
    }
    final Message message = Message.fromRow(stored);
    final MentionHeaderResult place = await loadMentionHeaderForChannelId(
      db,
      row.channelId,
    );
    mentions.add(
      await _mention(
        db,
        message,
        place,
        mediaBaseUrl: mediaBaseUrl,
        hidden: await isHidden(row.channelId),
      ),
    );
  }
  return mentions;
}

bool _matches(MentionFilters filters, String content) =>
    (filters.includeEveryone || !_everyoneMention.hasMatch(content)) &&
    (filters.includeRoles ||
        !MessageContentPatterns.roleMention.hasMatch(content));

Future<AccountInboxMention> _mention(
  drift_db.FluxerDatabase db,
  Message message,
  MentionHeaderResult place, {
  required String? mediaBaseUrl,
  required bool hidden,
}) async {
  final MentionHeader header = place.header;
  final String? guildId = header.isDm ? null : place.guildIdForPreview;
  return AccountInboxMention(
    messageId: message.id,
    channelId: message.channelId,
    authorId: message.authorId,
    authorName: await resolveMessageUserDisplayName(
      database: db,
      userId: message.authorId,
      guildId: guildId,
      fallbackDisplayName: message.authorName,
    ),
    authorAvatarUrl: FluxerMediaUrl.userAvatar(
      userId: message.authorId,
      hash: message.authorAvatar,
      mediaBaseUrl: mediaBaseUrl,
    ),
    preview: hidden ? '' : await _preview(db, message.content, guildId),
    channelName: header.isDm && !header.isGroupDm ? null : header.primary,
    guildId: guildId,
    guildName: header.isDm || header.secondaryLine.isEmpty
        ? null
        : header.secondaryLine,
    isHidden: hidden,
  );
}

Future<String> _preview(
  drift_db.FluxerDatabase db,
  String content,
  String? guildId,
) async {
  final String visible = content.trim().replaceAll(
    MessageContentPatterns.spoiler,
    _kHiddenSpoiler,
  );
  final String text = renderDesktopNotificationText(
    visible,
    userNames: await resolveMessageUserMentionNames(
      database: db,
      guildId: guildId,
      content: visible,
    ),
    roleNames: await resolveMessageRoleMentionNames(
      database: db,
      guildId: guildId,
      content: visible,
    ),
    channelNames: await resolveMessageChannelMentionNames(
      database: db,
      content: visible,
    ),
  );
  return String.fromCharCodes(text.runes.take(_kPreviewMaxLength));
}
