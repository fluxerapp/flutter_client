import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_app/core/gateway/handlers/context.dart';
import 'package:fluxer_app/core/gateway/presence_store.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/profile/domain/custom_status_utils.dart';
import 'package:fluxer_app/shared/utils/sdk_converters.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_dart/gateway.dart';

List<db.FavoriteMemesTableCompanion> favoriteMemeCompanions(
  List<Map<String, dynamic>> memes,
) {
  final companions = <db.FavoriteMemesTableCompanion>[];
  for (final meme in memes) {
    final companion = _favoriteMemeCompanion(meme);
    if (companion != null) {
      companions.add(companion);
    }
  }
  return companions;
}

db.FavoriteMemesTableCompanion? _favoriteMemeCompanion(
  Map<String, dynamic> meme,
) {
  final id = _gatewaySnowflakeId(meme['id']);
  if (id == null) {
    return null;
  }
  final data = Map<String, dynamic>.from(meme)..['id'] = id;
  return db.FavoriteMemesTableCompanion(
    id: Value(id),
    data: Value(jsonEncode(data)),
  );
}

String? _gatewaySnowflakeId(Object? value) {
  if (value is String) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
  if (value is int) {
    return value.toString();
  }
  if (value is BigInt) {
    return value.toString();
  }
  return null;
}

class UserHandler {
  UserHandler(this._ctx);

  final HandlerContext _ctx;

  GatewayEventHandler get _gateway => _ctx.gateway;

  Future<void> handleUserSettingsUpdate(UserSettingsUpdateEvent event) async {
    final userId = _ctx.sessionUserId;
    if (userId == null) {
      return;
    }
    final existingRow = await _gateway.database.userSettingsDao.getSettings(
      userId,
    );
    final existing = existingRow == null
        ? null
        : _tryDecodeJsonObject(existingRow.data);
    final merged = <String, dynamic>{...?existing, ...event.data};
    await _gateway.database.userSettingsDao.upsertSettings(
      db.UserSettingsTableCompanion(
        userId: Value(userId),
        data: Value(jsonEncode(merged)),
      ),
    );
    presenceStoreFor(_gateway.database).set(
      userId,
      status: event.settings.status,
      customStatus: serializeCustomStatus(event.settings.customStatus),
      mobile: isFluxerNativeMobileOs,
    );
    UserSettingsResponse hydrated = event.settings;
    if (existing != null) {
      try {
        hydrated = UserSettingsResponse.fromJson(merged);
      } on Object {
        hydrated = event.settings;
      }
    }
    _ctx.emit(() => _gateway.onUserSettingsHydrate?.call(hydrated));
  }

  Future<void> handleUserGuildSettingsUpdate(
    UserGuildSettingsUpdateEvent event,
  ) async {
    final guildId = _userGuildSettingsStorageId(event.guildId);
    final existingRow = await _gateway.database.userGuildSettingsDao
        .getByGuildId(guildId);
    final merged = _mergeUserGuildSettingsData(
      guildId: guildId,
      existing: existingRow == null
          ? null
          : _tryDecodeJsonObject(existingRow.data),
      updates: event.data,
    );
    await _gateway.database.userGuildSettingsDao.upsert(
      db.UserGuildSettingsTableCompanion(
        guildId: Value(guildId),
        data: Value(jsonEncode(merged)),
      ),
    );
    _gateway.messageMentionContextCache?.invalidateGuild(guildId);
  }

  String _userGuildSettingsStorageId(String? eventGuildId) {
    return eventGuildId == null || eventGuildId.isEmpty ? '@me' : eventGuildId;
  }

  Map<String, dynamic>? _tryDecodeJsonObject(String data) {
    try {
      final decoded = jsonDecode(data);
      return decoded is Map ? decoded.cast<String, dynamic>() : null;
    } on Object {
      return null;
    }
  }

  Map<String, dynamic> _mergeUserGuildSettingsData({
    required String guildId,
    required Map<String, dynamic>? existing,
    required Map<String, dynamic> updates,
  }) {
    final updatesWithoutOverrides = Map<String, dynamic>.from(updates);
    final Object? channelOverridesUpdate =
        updates.containsKey('channel_overrides')
        ? updatesWithoutOverrides.remove('channel_overrides')
        : null;
    final merged = <String, dynamic>{
      ..._defaultUserGuildSettingsData(guildId),
      ...?existing,
      ...updatesWithoutOverrides,
    };
    if (updates.containsKey('channel_overrides')) {
      merged['channel_overrides'] = _normalizeChannelOverrides(
        channelOverridesUpdate,
      );
    }
    merged['guild_id'] = guildId == '@me' ? null : guildId;
    return merged;
  }

  Map<String, dynamic> _defaultUserGuildSettingsData(String guildId) {
    return UserGuildSettingsResponse(
      guildId: guildId == '@me' ? null : guildId,
      messageNotifications: guildId == '@me'
          ? UserNotificationSettings.allMessages
          : UserNotificationSettings.inherit,
      muted: false,
      muteConfig: null,
      mobilePush: true,
      suppressEveryone: false,
      suppressRoles: false,
      hideMutedChannels: false,
      channelOverrides: null,
      version: -1,
    ).toJson();
  }

  Map<String, dynamic>? _normalizeChannelOverrides(Object? raw) {
    if (raw is! Map || raw.isEmpty) {
      return null;
    }
    return <String, dynamic>{
      for (final MapEntry<String, dynamic> entry
          in raw.cast<String, dynamic>().entries)
        entry.key: entry.value is Map
            ? <String, dynamic>{
                ..._defaultChannelOverrideData(),
                ...(entry.value as Map).cast<String, dynamic>(),
              }
            : entry.value,
    };
  }

  Map<String, dynamic> _defaultChannelOverrideData() {
    return const ChannelOverrides(
      collapsed: false,
      messageNotifications: UserNotificationSettingsInput.inherit,
      muted: false,
    ).toJson();
  }

  Future<void> handleUserNoteUpdate(UserNoteUpdateEvent event) async {
    if (event.note == null || event.note!.isEmpty) {
      await _gateway.database.userNotesDao.deleteNote(event.userId);
    } else {
      await _gateway.database.userNotesDao.upsertNote(
        db.UserNotesTableCompanion(
          targetUserId: Value(event.userId),
          content: Value(event.note!),
        ),
      );
    }
  }

  void handleUserConnectionsUpdate(UserConnectionsUpdateEvent event) {
    final callback = _gateway.onConnectionsUpdate;
    if (callback == null) {
      return;
    }
    final rawList = event.data['connections'];
    if (rawList is! List) {
      return;
    }
    final connections = <ConnectionResponse>[];
    for (final raw in rawList) {
      if (raw is Map) {
        connections.add(
          ConnectionResponse.fromJson(raw.cast<String, Object?>()),
        );
      }
    }
    callback(connections);
  }

  Future<void> handleUserPinnedDmsUpdate(UserPinnedDmsUpdateEvent event) async {
    final companions = <db.PinnedDmsTableCompanion>[];
    for (var i = 0; i < event.pinnedDmChannelIds.length; i++) {
      companions.add(
        db.PinnedDmsTableCompanion(
          channelId: Value(event.pinnedDmChannelIds[i]),
          position: Value(i),
        ),
      );
    }
    await _gateway.database.pinnedDmsDao.replaceAll(companions);
  }

  Future<void> handleFavoriteMemeDelete(FavoriteMemeDeleteEvent event) async {
    final id = event.id.trim();
    if (id.isEmpty) {
      return;
    }
    await _gateway.database.favoriteMemesDao.deleteMeme(id);
  }

  Future<void> upsertFavoriteMeme(Map<String, dynamic> data) async {
    final companion = _favoriteMemeCompanion(data);
    if (companion == null) {
      return;
    }
    await _gateway.database.favoriteMemesDao.upsert(companion);
  }

  Future<void> handleUserUpdate(UserUpdateEvent event) async {
    await _gateway.database.userDao.upsertUserIfChanged(
      db.UsersCompanion.insert(
        id: event.user.id,
        username: event.user.username,
        discriminator: Value(event.user.discriminator),
        globalName: Value(event.user.globalName),
        avatar: Value(event.user.avatar),
        avatarColor: Value(event.user.avatarColor),
        mentionFlags: Value(
          readMentionReplyFlags(
            mentionReplyFlags: event.user.mentionReplyFlags,
            mentionFlags: event.user.mentionFlags,
          ),
        ),
        bot: Value(event.user.bot ?? false),
        system: Value(event.user.system ?? false),
        memberSince: Value(dateTimeFromUserSnowflakeOrNull(event.user.id)),
        bio: Value(event.user.bio),
        pronouns: Value(event.user.pronouns),
        accentColor: Value(event.user.accentColor),
        banner: Value(event.user.banner),
        premiumBadgeHidden: Value(event.user.premiumBadgeHidden),
        premiumBadgeMasked: Value(event.user.premiumBadgeMasked),
        premiumBadgeTimestampHidden: Value(
          event.user.premiumBadgeTimestampHidden,
        ),
        premiumBadgeSequenceHidden: Value(
          event.user.premiumBadgeSequenceHidden,
        ),
        operatorPassBadgeHidden: Value(event.user.operatorPassBadgeHidden),
        operatorPassBadgeTimestampHidden: Value(
          event.user.operatorPassBadgeTimestampHidden,
        ),
        operatorPassBadgeCountHidden: Value(
          event.user.operatorPassBadgeCountHidden,
        ),
        hiddenProfileBadgesJson: Value(
          jsonEncode(event.user.hiddenProfileBadges),
        ),
      ),
    );
    await _gateway.database.authSessionDao.updateUserData(
      userId: event.user.id,
      username: event.user.username,
      globalName: event.user.globalName,
      discriminator: event.user.discriminator,
      avatar: event.user.avatar,
      email: event.user.email,
    );
    _ctx.emit(() => _gateway.onCurrentUserUpdate?.call(event.user));
  }

  Future<void> handleRelationshipUpsert(
    RelationshipResponse relationship,
  ) async {
    await _gateway.database.userDao.upsertUsersIfChanged(<db.UsersCompanion>[
      userFromPartialSdk(relationship.user),
    ]);
    await _gateway.database.relationshipDao.upsertRelationships([
      db.RelationshipsCompanion.insert(
        userId: relationship.user.id,
        type: relationship.type.json ?? 1,
        nickname: Value(relationship.nickname),
        since: Value(relationship.since),
      ),
    ]);
    await _gateway.readStateWriteBatcher?.flushAll();
    _ctx.emit(() => _gateway.onRelationshipsChanged?.call());
  }

  Future<void> handleRelationshipRemove(RelationshipRemoveEvent event) async {
    await _gateway.database.relationshipDao.deleteRelationship(event.userId);
    await _gateway.readStateWriteBatcher?.flushAll();
    _ctx.emit(() => _gateway.onRelationshipsChanged?.call());
  }
}
