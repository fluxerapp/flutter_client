import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/gateway/presence_store.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart'
    as app_channel;
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_section.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart';

String? encodePermissionOverwritesJson(List<ChannelOverwriteResponse>? list) {
  if (list == null || list.isEmpty) {
    return null;
  }
  return jsonEncode(<Map<String, Object?>>[
    for (final ChannelOverwriteResponse o in list)
      <String, Object?>{
        'id': o.id,
        'type': o.type.json ?? 0,
        'allow': o.allow,
        'deny': o.deny,
      },
  ]);
}

List<ChannelOverwriteResponse>? decodePermissionOverwritesJson(String? json) {
  if (json == null || json.isEmpty) {
    return null;
  }
  final decoded = jsonDecode(json);
  if (decoded is! List) {
    return null;
  }
  return decoded
      .whereType<Map<String, Object?>>()
      .map(ChannelOverwriteResponse.fromJson)
      .toList();
}

db.ServersCompanion guildFromSdk(
  GuildResponse sdk, {
  int? position,
  bool unavailable = false,
  int? memberCount,
  int? onlineCount,
}) {
  return db.ServersCompanion.insert(
    id: sdk.id,
    name: sdk.name,
    icon: Value(sdk.icon),
    banner: Value(sdk.banner),
    splash: Value(sdk.splash),
    embedSplash: Value(sdk.embedSplash),
    splashCardAlignment: Value(sdk.splashCardAlignment.json ?? 0),
    messageHistoryCutoff: Value(sdk.messageHistoryCutoff),
    ownerId: Value(sdk.ownerId),
    memberCount: memberCount == null
        ? const Value.absent()
        : Value(memberCount),
    onlineCount: onlineCount == null
        ? const Value.absent()
        : Value(onlineCount),
    featuresJson: Value(jsonEncode(sdk.features)),
    badgeIdsJson: Value(jsonEncode(sdk.badgeIds)),
    position: position == null ? const Value.absent() : Value(position),
    unavailable: Value(unavailable),
    disabledOperations: Value(sdk.disabledOperations),
    verificationLevel: Value(sdk.verificationLevel.json ?? 0),
    mfaLevel: Value(sdk.mfaLevel.json ?? 0),
    nsfw: Value(sdk.nsfw),
    contentWarningLevel: Value(sdk.contentWarningLevel.json ?? 0),
    contentWarningText: Value(sdk.contentWarningText),
    defaultMessageNotifications: Value(
      sdk.defaultMessageNotifications.json ?? 0,
    ),
    vanityUrlCode: Value(sdk.vanityUrlCode),
    selfAssignableRoleSectionsJson: Value(
      encodeSelfAssignableRoleSections(sdk.selfAssignableRoleSections),
    ),
  );
}

db.MembersCompanion memberCompanionFromSdk(
  GuildMemberResponse sdk, {
  required String guildId,
}) {
  return db.MembersCompanion.insert(
    userId: sdk.user.id,
    guildId: guildId,
    nick: Value(sdk.nick),
    serverAvatar: Value(sdk.avatar),
    roleIdsJson: Value(jsonEncode(sdk.roles)),
    joinedAt: Value(sdk.joinedAt),
    communicationDisabledUntil: Value(sdk.communicationDisabledUntil),
    mentionFlags: switch (readMentionReplyFlags(
      mentionReplyFlags: sdk.mentionReplyFlags,
      mentionFlags: sdk.mentionFlags,
    )) {
      null => const Value.absent(),
      final int flags => Value(flags),
    },
    profileFlags: sdk.profileFlags == null
        ? const Value.absent()
        : Value(sdk.profileFlags),
  );
}

db.ChannelsCompanion channelFromSdk(ChannelResponse sdk, String guildId) {
  final ThreadMetadataResponse? meta = sdk.threadMetadata;
  final List<String>? appliedTags = sdk.appliedTags;
  final List<ForumTagResponse>? availableTags = sdk.availableTags;
  final DefaultReactionEmojiResponse? defaultReactionEmoji =
      sdk.defaultReactionEmoji;
  return db.ChannelsCompanion.insert(
    id: sdk.id,
    guildId: guildId,
    name: sdk.name ?? '',
    url: Value(sdk.url),
    type: Value(app_channel.persistedChannelTypeWire(sdk.type.json)),
    topic: Value(sdk.topic),
    parentId: Value(sdk.parentId),
    position: Value(sdk.position ?? 0),
    lastMessageId: Value(sdk.lastMessageId),
    lastPinTimestamp: Value(sdk.lastPinTimestamp?.toIso8601String()),
    rateLimitPerUser: Value(sdk.rateLimitPerUser ?? 0),
    nsfw: Value(sdk.nsfw ?? false),
    nsfwOverride: Value(sdk.nsfwOverride),
    contentWarningLevel: Value(sdk.contentWarningLevel?.json ?? 0),
    contentWarningText: Value(sdk.contentWarningText),
    permissionOverwritesJson: Value(
      encodePermissionOverwritesJson(sdk.permissionOverwrites),
    ),
    userLimit: Value(sdk.userLimit),
    bitrate: Value(sdk.bitrate),
    rtcRegion: Value(sdk.rtcRegion),
    rtcP2p: Value(sdk.rtcP2p ?? false),
    moderatorsSeeAnonymousVotes: Value(
      sdk.moderatorsSeeAnonymousVotes ?? false,
    ),
    voiceConnectionLimit: Value(sdk.voiceConnectionLimit),
    ownerId: Value(sdk.ownerId),
    flags: Value(sdk.flags),
    threadArchived: Value(meta?.archived),
    threadLocked: Value(meta?.locked),
    threadInvitable: Value(meta?.invitable),
    threadAutoArchiveDuration: Value(meta?.autoArchiveDuration),
    threadArchiveTimestamp: Value(meta?.archiveTimestamp.toIso8601String()),
    threadCreateTimestamp: Value(meta?.createTimestamp.toIso8601String()),
    messageCount: Value(sdk.messageCount),
    totalMessageSent: Value(sdk.totalMessageSent),
    memberCount: Value(sdk.memberCount),
    appliedTagsJson: Value(
      appliedTags == null ? null : jsonEncode(appliedTags),
    ),
    defaultAutoArchiveDuration: Value(sdk.defaultAutoArchiveDuration),
    defaultThreadRateLimitPerUser: Value(sdk.defaultThreadRateLimitPerUser),
    availableTagsJson: Value(
      availableTags == null
          ? null
          : jsonEncode(<Map<String, Object?>>[
              for (final ForumTagResponse tag in availableTags) tag.toJson(),
            ]),
    ),
    defaultReactionEmojiJson: Value(
      defaultReactionEmoji == null
          ? null
          : jsonEncode(defaultReactionEmoji.toJson()),
    ),
    defaultSortOrder: Value(sdk.defaultSortOrder),
    defaultForumLayout: Value(sdk.defaultForumLayout),
    defaultTagSetting: Value(sdk.defaultTagSetting?.json),
  );
}

db.ThreadMembersCompanion threadMemberFromSdk(
  ThreadMemberResponse sdk, {
  required String threadId,
  required String guildId,
}) {
  final ThreadMemberResponseMuteConfig? muteConfig = sdk.muteConfig;
  return db.ThreadMembersCompanion.insert(
    threadId: threadId,
    guildId: guildId,
    joinTimestamp: Value(sdk.joinTimestamp.toIso8601String()),
    flags: Value(sdk.flags),
    muted: Value(sdk.muted ?? false),
    muteConfigJson: Value(
      muteConfig == null ? null : jsonEncode(muteConfig.toJson()),
    ),
  );
}

ChannelResponse channelResponseFromRow(db.Channel row) {
  final lastPinTimestamp = row.lastPinTimestamp;
  return ChannelResponse(
    id: row.id,
    type: ChannelType.fromJson(row.type),
    guildId: row.guildId,
    name: row.name,
    topic: row.topic,
    url: row.url,
    position: row.position,
    parentId: row.parentId,
    lastMessageId: row.lastMessageId,
    lastPinTimestamp: lastPinTimestamp == null
        ? null
        : DateTime.tryParse(lastPinTimestamp),
    permissionOverwrites: decodePermissionOverwritesJson(
      row.permissionOverwritesJson,
    ),
    nsfw: row.nsfw,
    nsfwOverride: row.nsfwOverride,
    contentWarningLevel: ContentWarningLevel.fromJson(row.contentWarningLevel),
    contentWarningText: row.contentWarningText,
    rateLimitPerUser: row.rateLimitPerUser,
    userLimit: row.userLimit,
    bitrate: row.bitrate,
    rtcRegion: row.rtcRegion,
    rtcP2p: row.rtcP2p,
    moderatorsSeeAnonymousVotes: row.moderatorsSeeAnonymousVotes,
    voiceConnectionLimit: row.voiceConnectionLimit,
  );
}

db.RolesCompanion roleFromSdk(GuildRoleResponse sdk, String guildId) {
  return db.RolesCompanion.insert(
    id: sdk.id,
    guildId: guildId,
    name: sdk.name,
    color: Value(sdk.color),
    position: Value(sdk.position),
    hoist: Value(sdk.hoist),
    mentionable: Value(sdk.mentionable),
    permissions: Value(sdk.permissions),
    hoistPosition: sdk.hoistPosition == null
        ? const Value.absent()
        : Value(sdk.hoistPosition),
    icon: Value(sdk.icon),
    unicodeEmoji: Value(sdk.unicodeEmoji),
  );
}

int? readMentionReplyFlags({
  required MentionReplyPreferences? mentionReplyFlags,
  required LegacyMentionReplyPreferences? mentionFlags,
}) => mentionReplyFlags?.json ?? mentionFlags?.json;

db.UsersCompanion userFromPartialSdk(UserPartialResponse sdk) {
  final bot = sdk.bot;
  final system = sdk.system;
  return db.UsersCompanion.insert(
    id: sdk.id,
    username: sdk.username,
    discriminator: Value(sdk.discriminator),
    globalName: Value(sdk.globalName),
    avatar: Value(sdk.avatar),
    avatarColor: Value(sdk.avatarColor),
    bot: bot == null ? const Value.absent() : Value(bot),
    system: system == null ? const Value.absent() : Value(system),
    memberSince: Value(dateTimeFromUserSnowflakeOrNull(sdk.id)),
    mentionFlags: Value(
      readMentionReplyFlags(
        mentionReplyFlags: sdk.mentionReplyFlags,
        mentionFlags: sdk.mentionFlags,
      ),
    ),
  );
}

Future<void> upsertMessageUsersFromSdk(
  db.FluxerDatabase database,
  MessageResponseSchema message,
) => upsertUsersCompanions(database, <db.UsersCompanion>[
  userFromPartialSdk(message.author),
  ...message.mentions.map(userFromPartialSdk),
  ...?message.users?.map(userFromPartialSdk),
]);

Future<void> upsertMentionUsersFromSdk(
  db.FluxerDatabase database,
  Iterable<UserPartialResponse>? mentions,
) async {
  if (mentions == null) {
    return;
  }
  await upsertUsersCompanions(database, mentions.map(userFromPartialSdk));
}

Future<void> upsertUsersCompanions(
  db.FluxerDatabase database,
  Iterable<db.UsersCompanion> users,
) async {
  await database.userDao.upsertUsersIfChanged(users);
}

Future<void> upsertGuildMembersFromSdk(
  db.FluxerDatabase database,
  String guildId,
  Iterable<GuildMemberResponse> members, {
  List<TransientPresenceRecord> presenceUpdates =
      const <TransientPresenceRecord>[],
}) async {
  final List<GuildMemberResponse> memberList = members.toList(growable: false);
  if (guildId.isEmpty || (memberList.isEmpty && presenceUpdates.isEmpty)) {
    return;
  }
  final List<db.UsersCompanion> userCompanions = <db.UsersCompanion>[
    for (final GuildMemberResponse sdk in memberList)
      userFromPartialSdk(sdk.user),
  ];
  final List<db.MembersCompanion> memberCompanions = <db.MembersCompanion>[
    for (final GuildMemberResponse sdk in memberList)
      memberCompanionFromSdk(sdk, guildId: guildId),
  ];
  presenceStoreFor(database).applyTransient(presenceUpdates);
  await database.transaction(() async {
    await upsertUsersCompanions(database, userCompanions);
    if (memberCompanions.isNotEmpty) {
      await database.memberDao.upsertGuildMembersIfChanged(
        guildId,
        memberCompanions,
      );
    }
  });
}

Future<void> upsertSupplementalUsersFromSdk(
  db.FluxerDatabase database,
  Iterable<UserPartialResponse>? users,
) async {
  await upsertMentionUsersFromSdk(database, users);
}

List<String> supplementalUserIdsFromSdk(Iterable<UserPartialResponse>? users) {
  if (users == null) {
    return const <String>[];
  }
  return users
      .map((UserPartialResponse user) => user.id)
      .toList(growable: false);
}

Future<void> upsertMentionUsersFromJson(
  db.FluxerDatabase database,
  List<dynamic>? mentions,
) async {
  if (mentions == null || mentions.isEmpty) {
    return;
  }
  final List<db.UsersCompanion> users = <db.UsersCompanion>[];
  for (final dynamic item in mentions) {
    if (item is! Map<String, dynamic>) {
      continue;
    }
    users.add(
      userFromPartialSdk(
        UserPartialResponse.fromJson(item.cast<String, Object?>()),
      ),
    );
  }
  if (users.isEmpty) {
    return;
  }
  await upsertUsersCompanions(database, users);
}
