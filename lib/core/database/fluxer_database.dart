import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:fluxer_app/core/database/daos/account_meta_dao.dart';
import 'package:fluxer_app/core/database/daos/channel_dao.dart';
import 'package:fluxer_app/core/database/daos/composer_draft_dao.dart';
import 'package:fluxer_app/core/database/daos/dm_channel_dao.dart';
import 'package:fluxer_app/core/database/daos/dm_folder_settings_dao.dart';
import 'package:fluxer_app/core/database/daos/favorite_channels_dao.dart';
import 'package:fluxer_app/core/database/daos/favorite_items_dao.dart';
import 'package:fluxer_app/core/database/daos/guild_dao.dart';
import 'package:fluxer_app/core/database/daos/guild_emoji_dao.dart';
import 'package:fluxer_app/core/database/daos/guild_last_channel_dao.dart';
import 'package:fluxer_app/core/database/daos/guild_sticker_dao.dart';
import 'package:fluxer_app/core/database/daos/local_message_sends_dao.dart';
import 'package:fluxer_app/core/database/daos/local_spam_overrides_dao.dart';
import 'package:fluxer_app/core/database/daos/member_dao.dart';
import 'package:fluxer_app/core/database/daos/message_dao.dart';
import 'package:fluxer_app/core/database/daos/message_segment_dao.dart';
import 'package:fluxer_app/core/database/daos/notification_dao.dart';
import 'package:fluxer_app/core/database/daos/pinned_dms_dao.dart';
import 'package:fluxer_app/core/database/daos/read_state_dao.dart';
import 'package:fluxer_app/core/database/daos/relationship_dao.dart';
import 'package:fluxer_app/core/database/daos/role_dao.dart';
import 'package:fluxer_app/core/database/daos/rtc_regions_dao.dart';
import 'package:fluxer_app/core/database/daos/saved_message_dao.dart';
import 'package:fluxer_app/core/database/daos/thread_dao.dart';
import 'package:fluxer_app/core/database/daos/user_dao.dart';
import 'package:fluxer_app/core/database/daos/user_guild_settings_dao.dart';
import 'package:fluxer_app/core/database/daos/user_notes_dao.dart';
import 'package:fluxer_app/core/database/daos/user_preferences_dao.dart';
import 'package:fluxer_app/core/database/daos/user_settings_dao.dart';
import 'package:fluxer_app/core/database/sqlite_connection.dart';
import 'package:fluxer_app/core/database/tables/account_meta.dart';
import 'package:fluxer_app/core/database/tables/channels.dart';
import 'package:fluxer_app/core/database/tables/composer_drafts.dart';
import 'package:fluxer_app/core/database/tables/dm_channels.dart';
import 'package:fluxer_app/core/database/tables/dm_folder_settings.dart';
import 'package:fluxer_app/core/database/tables/favorite_categories.dart';
import 'package:fluxer_app/core/database/tables/favorite_channels.dart';
import 'package:fluxer_app/core/database/tables/favorite_items.dart';
import 'package:fluxer_app/core/database/tables/favorite_settings.dart';
import 'package:fluxer_app/core/database/tables/guild_emojis.dart';
import 'package:fluxer_app/core/database/tables/guild_last_channels.dart';
import 'package:fluxer_app/core/database/tables/guild_stickers.dart';
import 'package:fluxer_app/core/database/tables/local_message_sends.dart';
import 'package:fluxer_app/core/database/tables/local_spam_overrides.dart';
import 'package:fluxer_app/core/database/tables/member_cache_access.dart';
import 'package:fluxer_app/core/database/tables/members.dart';
import 'package:fluxer_app/core/database/tables/message_segments.dart';
import 'package:fluxer_app/core/database/tables/messages.dart';
import 'package:fluxer_app/core/database/tables/notification_mention_feed.dart';
import 'package:fluxer_app/core/database/tables/notification_unread_collapsed.dart';
import 'package:fluxer_app/core/database/tables/pinned_dms.dart';
import 'package:fluxer_app/core/database/tables/read_states.dart';
import 'package:fluxer_app/core/database/tables/relationships.dart';
import 'package:fluxer_app/core/database/tables/roles.dart';
import 'package:fluxer_app/core/database/tables/rtc_regions.dart';
import 'package:fluxer_app/core/database/tables/saved_messages.dart';
import 'package:fluxer_app/core/database/tables/servers.dart';
import 'package:fluxer_app/core/database/tables/thread_members.dart';
import 'package:fluxer_app/core/database/tables/user_guild_settings.dart';
import 'package:fluxer_app/core/database/tables/user_notes.dart';
import 'package:fluxer_app/core/database/tables/user_preferences.dart';
import 'package:fluxer_app/core/database/tables/user_settings.dart';
import 'package:fluxer_app/core/database/tables/users.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preference_field.dart';
import 'package:fluxer_app/core/synced_preferences/usage_frecency.dart';

part 'fluxer_database.g.dart';

const int kLastSharedSchemaVersion = 121;

const int kFluxerSchemaVersion = 123;

const List<String> _kDeviceTableNames = <String>[
  'auth_sessions',
  'mobile_push_registrations',
  'recent_instances',
  'local_settings',
];

typedef StagedPreferencesTaker =
    Future<void> Function(
      Future<void> Function(Map<String, Object?> values) adopt,
    );

class AccountDatabaseOwnerMismatch implements Exception {
  const AccountDatabaseOwnerMismatch();

  @override
  String toString() => 'The account database belongs to another account.';
}

@DriftDatabase(
  tables: [
    AccountMeta,
    Users,
    Servers,
    Channels,
    Messages,
    Roles,
    Members,
    MemberCacheAccess,
    Relationships,
    DmChannels,
    ReadStates,
    UserPreferencesTable,
    GuildLastChannels,
    UserSettingsTable,
    UserGuildSettingsTable,
    UserNotesTable,
    PinnedDmsTable,
    FavoriteItemsTable,
    FavoriteItemsVersionTable,
    RtcRegionsTable,
    GuildEmojis,
    GuildStickers,
    SavedMessages,
    DmFolderSettingsTable,
    NotificationUnreadCollapsed,
    NotificationMentionFeed,
    FavoriteChannels,
    FavoriteCategories,
    FavoriteSettings,
    LocalSpamOverrides,
    ComposerDrafts,
    ThreadMembers,
    LocalMessageSends,
    MessageSegments,
  ],
  daos: [
    AccountMetaDao,
    UserDao,
    GuildDao,
    ChannelDao,
    MessageDao,
    RoleDao,
    MemberDao,
    RelationshipDao,
    DmChannelDao,
    ReadStateDao,
    UserPreferencesDao,
    GuildLastChannelDao,
    ComposerDraftDao,
    UserSettingsDao,
    UserGuildSettingsDao,
    UserNotesDao,
    PinnedDmsDao,
    FavoriteItemsDao,
    RtcRegionsDao,
    GuildEmojiDao,
    GuildStickerDao,
    SavedMessageDao,
    DmFolderSettingsDao,
    NotificationDao,
    FavoriteChannelsDao,
    LocalSpamOverridesDao,
    ThreadDao,
    LocalMessageSendsDao,
    MessageSegmentDao,
  ],
)
class FluxerDatabase extends _$FluxerDatabase {
  FluxerDatabase.account(String userId, {this.takeStagedPreferences})
    : ownerUserId = userId,
      schemaVersion = kFluxerSchemaVersion,
      super(openAccountSqliteConnection(userId));

  FluxerDatabase.signedOut()
    : ownerUserId = null,
      takeStagedPreferences = null,
      schemaVersion = kFluxerSchemaVersion,
      super(NativeDatabase.memory());

  FluxerDatabase.readyAccountFile(File file)
    : ownerUserId = null,
      takeStagedPreferences = null,
      schemaVersion = kFluxerSchemaVersion,
      super(openShortLivedSqliteConnection(file));

  FluxerDatabase.beforeSplit(super.e)
    : ownerUserId = null,
      takeStagedPreferences = null,
      schemaVersion = kLastSharedSchemaVersion;

  FluxerDatabase.forTesting(
    super.e, {
    this.ownerUserId,
    this.takeStagedPreferences,
  }) : schemaVersion = kFluxerSchemaVersion;

  final String? ownerUserId;

  final StagedPreferencesTaker? takeStagedPreferences;

  bool _opened = false;

  @override
  final int schemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(messages, messages.authorName);
        await m.addColumn(messages, messages.authorAvatar);
        await m.addColumn(messages, messages.authorAvatarColor);

        await m.createIndex(
          Index(
            'idx_messages_channel',
            'CREATE INDEX idx_messages_channel ON messages (channel_id)',
          ),
        );
        await m.createIndex(
          Index(
            'idx_messages_author',
            'CREATE INDEX idx_messages_author ON messages (author_id)',
          ),
        );
        await m.createIndex(
          Index(
            'idx_channels_server',
            'CREATE INDEX idx_channels_server ON channels (server_id)',
          ),
        );
        await m.createIndex(
          Index(
            'idx_roles_server',
            'CREATE INDEX idx_roles_server ON roles (server_id)',
          ),
        );
        await m.createIndex(
          Index(
            'idx_members_server',
            'CREATE INDEX idx_members_server ON members (server_id)',
          ),
        );
      }
      if (from < 3) {
        await m.createTable(userPreferencesTable);
      }
      if (from < 4) {
        await m.addColumn(messages, messages.type);
      }
      if (from < 6) {
        await m.addColumn(dmChannels, dmChannels.type);
        await m.addColumn(dmChannels, dmChannels.name);
        await m.addColumn(dmChannels, dmChannels.recipientCount);
      }
      if (from < 7) {
        await m.addColumn(servers, servers.featuresJson);
      }
      if (from < 8) {
        await m.createTable(guildLastChannels);
      }
      if (from < 9) {
        await m.addColumn(dmChannels, dmChannels.lastMessageAuthorId);
      }
      if (from < 10) {
        await m.createTable(userSettingsTable);
        await m.createTable(userGuildSettingsTable);
        await m.createTable(userNotesTable);
        await m.createTable(pinnedDmsTable);
        await m.createTable(rtcRegionsTable);
      }
      if (from < 11) {
        await m.createTable(guildEmojis);
        await m.createTable(guildStickers);
        await m.createTable(savedMessages);
        await m.addColumn(readStates, readStates.lastPinTimestamp);
      }
      if (from < 12) {
        await m.addColumn(servers, servers.unavailable);
      }
      if (from < 13) {
        await m.addColumn(channels, channels.lastMessageId);
      }
      if (from < 14) {
        await m.addColumn(users, users.memberSince);
        for (final String column in const <String>[
          'username TEXT NULL',
          'discriminator TEXT NULL',
          'avatar TEXT NULL',
          'is_valid INTEGER NOT NULL DEFAULT 1',
          'last_active INTEGER NOT NULL DEFAULT 0',
        ]) {
          await customStatement('ALTER TABLE auth_sessions ADD COLUMN $column');
        }
      }
      if (from < 15) {
        await m.addColumn(roles, roles.permissions);
      }
      if (from < 16) {
        await m.createTable(dmFolderSettingsTable);
      }
      if (from < 17) {
        await m.renameColumn(channels, 'server_id', channels.guildId);
        await m.renameColumn(members, 'server_id', members.guildId);
        await m.renameColumn(roles, 'server_id', roles.guildId);
        await m.renameColumn(members, 'nickname', members.nick);
        await m.renameColumn(roles, 'is_hoisted', roles.hoist);
        await m.renameColumn(users, 'is_bot', users.bot);
        await m.renameColumn(messages, 'is_pinned', messages.pinned);

        await customStatement('DROP INDEX IF EXISTS idx_channels_server');
        await customStatement('DROP INDEX IF EXISTS idx_members_server');
        await customStatement('DROP INDEX IF EXISTS idx_roles_server');
        await m.createIndex(
          Index(
            'idx_channels_guild',
            'CREATE INDEX idx_channels_guild ON channels (guild_id)',
          ),
        );
        await m.createIndex(
          Index(
            'idx_members_guild',
            'CREATE INDEX idx_members_guild ON members (guild_id)',
          ),
        );
        await m.createIndex(
          Index(
            'idx_roles_guild',
            'CREATE INDEX idx_roles_guild ON roles (guild_id)',
          ),
        );
      }
      if (from < 18) {
        await m.addColumn(users, users.system);
      }
      if (from < 19) {
        await m.addColumn(dmChannels, dmChannels.icon);
        await m.addColumn(dmChannels, dmChannels.recipientIds);
      }
      if (from < 20) {
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.plutoniumUpsellDismissed,
        );
      }
      if (from < 21) {
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.emojiSkinTone,
        );
      }
      if (from < 22) {
        await m.addColumn(messages, messages.messageReferenceJson);
        await m.addColumn(messages, messages.messageSnapshotsJson);
      }
      if (from < 23) {
        await m.addColumn(users, users.bio);
        await m.addColumn(users, users.pronouns);
        await m.addColumn(users, users.accentColor);
        await m.addColumn(users, users.banner);
      }
      if (from < 24) {
        await m.addColumn(users, users.premiumBadgeHidden);
        await m.addColumn(users, users.premiumBadgeMasked);
        await m.addColumn(users, users.premiumBadgeTimestampHidden);
        await m.addColumn(users, users.premiumBadgeSequenceHidden);
      }
      if (from < 25) {
        await m.addColumn(channels, channels.url);
      }
      if (from < 26) {
        await m.addColumn(channels, channels.rateLimitPerUser);
      }
      if (from < 27) {
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.chatFontSize,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.syncAcrossDevices,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.channelTypingIndicatorMode,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.showSelectedChannelTypingIndicator,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.collapseDMs,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.showFadedUnreadOnMutedChannels,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.showActiveNow,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.showFavorites,
        );
      }
      if (from < 28) {
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.hideKeyboardHints,
        );
      }
      if (from < 29) {
        await m.addColumn(channels, channels.permissionOverwritesJson);
      }
      if (from < 30) {
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.embedMediaDimensionSize,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.attachmentMediaDimensionSize,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.autoSendKlipyGifs,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.showDefaultEmojisInExpressionAutocomplete,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.showCustomEmojisInExpressionAutocomplete,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.showStickersInExpressionAutocomplete,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.showMemesInExpressionAutocomplete,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.preserveEditDraft,
        );
      }
      if (from < 31) {
        await m.addColumn(messages, messages.flags);
      }
      if (from < 32) {
        await m.addColumn(messages, messages.stickersJson);
        await m.createTable(notificationUnreadCollapsed);
        await m.createTable(notificationMentionFeed);
      }
      if (from < 33) {
        final List<QueryRow> messageColumns = await customSelect(
          'PRAGMA table_info(messages)',
        ).get();
        final bool hasStickersJson = messageColumns.any(
          (QueryRow row) => row.read<String?>('name') == 'stickers_json',
        );
        if (!hasStickersJson) {
          await m.addColumn(messages, messages.stickersJson);
        }
        await customStatement(
          'UPDATE messages SET stickers_json = ? WHERE stickers_json IS NULL',
          ['[]'],
        );
      }
      if (from < 34) {
        await m.addColumn(messages, messages.deliveryState);
        await m.addColumn(messages, messages.clientNonce);
        await m.addColumn(messages, messages.sendError);
      }
      if (from < 35) {
        await m.addColumn(channels, channels.lastPinTimestamp);
      }
      if (from < 36) {
        await m.addColumn(dmChannels, dmChannels.lastMessageId);
      }
      if (from < 37) {
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.favoriteEmojiKeysJson,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.favoriteStickerKeysJson,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.collapsedEmojiPickerCategoriesJson,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.collapsedStickerPickerCategoriesJson,
        );
      }
      if (from < 38) {
        await m.addColumn(readStates, readStates.manual);
      }
      if (from < 39) {
        await m.createTable(favoriteChannels);
        await m.createTable(favoriteCategories);
        await m.createTable(favoriteSettings);
        await into(
          favoriteSettings,
        ).insert(const FavoriteSettingsCompanion(id: Value(1)));
      }
      if (from < 40) {
        await m.addColumn(userPreferencesTable, userPreferencesTable.showNeko);
      }
      if (from < 41) {
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.sanitizeUrls,
        );
      }
      if (from < 42) {
        await m.addColumn(roles, roles.mentionable);
      }
      if (from < 43) {
        await m.addColumn(channels, channels.nsfw);
      }
      if (from < 44) {
        await m.addColumn(readStates, readStates.stickyUnreadMessageId);
      }
      if (from < 45) {
        await customStatement(
          'CREATE TABLE mobile_push_registrations '
          '(user_id TEXT NOT NULL, push_subscription_id TEXT NOT NULL, '
          'endpoint_url TEXT NOT NULL, encryption_key TEXT NOT NULL, '
          'auth_secret TEXT NOT NULL, vapid_public_key TEXT NULL, '
          'PRIMARY KEY (user_id))',
        );
      }
      if (from < 46) {
        await m.createTable(composerDrafts);
      }
      if (from < 47) {
        final List<QueryRow> messageColumns = await customSelect(
          'PRAGMA table_info(messages)',
        ).get();
        final bool hasReactionsJson = messageColumns.any(
          (QueryRow row) => row.read<String?>('name') == 'reactions_json',
        );
        if (!hasReactionsJson) {
          await m.addColumn(messages, messages.reactionsJson);
        }
        await customStatement(
          'UPDATE messages SET reactions_json = ? WHERE reactions_json IS NULL',
          ['[]'],
        );
      }
      if (from < 48) {
        await m.deleteTable('composer_drafts');
        await m.createTable(composerDrafts);
      }
      if (from < 49) {
        await m.addColumn(servers, servers.disabledOperations);
        await m.addColumn(members, members.communicationDisabledUntil);
      }
      if (from < 50) {
        await m.addColumn(messages, messages.authorIsBot);
        await m.addColumn(messages, messages.webhookId);
        await customStatement('''
          UPDATE messages
          SET author_is_bot = (
            SELECT COALESCE(users.bot, 0)
            FROM users
            WHERE users.id = messages.author_id
          )
          WHERE EXISTS (
            SELECT 1 FROM users WHERE users.id = messages.author_id
          )
          ''');
      }
      if (from < 52 && from >= 51) {
        final List<QueryRow> columns = await customSelect(
          'PRAGMA table_info(auth_sessions)',
        ).get();
        final bool hasTokenColumn = columns.any(
          (QueryRow row) => row.read<String>('name') == 'token',
        );
        if (hasTokenColumn) {
          await customStatement('ALTER TABLE auth_sessions DROP COLUMN token');
        }
      }
      if (from < 53) {
        await m.addColumn(users, users.mentionFlags);
        await m.addColumn(members, members.mentionFlags);
      }
      if (from < 54) {
        await m.addColumn(channels, channels.nsfwOverride);
        await m.addColumn(channels, channels.contentWarningLevel);
        await m.addColumn(channels, channels.contentWarningText);
        await m.addColumn(servers, servers.nsfw);
        await m.addColumn(servers, servers.contentWarningLevel);
        await m.addColumn(servers, servers.contentWarningText);
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.matureContentAgreedChannelIdsJson,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.matureContentAgreedCategoryIdsJson,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.matureContentAgreedGuildIdsJson,
        );
      }
      if (from < 55) {
        await m.addColumn(servers, servers.verificationLevel);
      }
      if (from < 56) {
        await m.createTable(memberCacheAccess);
      }
      if (from < 57) {
        await m.addColumn(channels, channels.userLimit);
      }
      if (from < 58) {
        await m.addColumn(messages, messages.authorIsSystem);
        await customStatement('''
          UPDATE messages
          SET author_is_system = (
            SELECT COALESCE(users.system, 0)
            FROM users
            WHERE users.id = messages.author_id
          )
          WHERE EXISTS (
            SELECT 1 FROM users WHERE users.id = messages.author_id
          )
          ''');
      }
      if (from < 59) {
        await customStatement(
          'CREATE TABLE recent_instances (domain TEXT NOT NULL, '
          'name TEXT NULL, last_used INTEGER NOT NULL DEFAULT 0, '
          'PRIMARY KEY (domain))',
        );
        await customStatement(
          'ALTER TABLE auth_sessions ADD COLUMN instance_snapshot_json TEXT',
        );
      }
      if (from < 60) {
        await m.addColumn(messages, messages.mentionedUserIdsJson);
      }
      if (from < 61) {
        await m.addColumn(members, members.profileFlags);
      }
      if (from < 62) {
        await m.addColumn(readStates, readStates.version);
      }
      if (from < 63) {
        await m.addColumn(servers, servers.splash);
        await m.addColumn(servers, servers.embedSplash);
        await m.addColumn(servers, servers.splashCardAlignment);
        await m.addColumn(servers, servers.messageHistoryCutoff);
      }
      if (from < 64) {
        await m.addColumn(servers, servers.mfaLevel);
      }
      if (from < 65) {
        await m.createIndex(
          Index(
            'idx_messages_channel_timestamp',
            'CREATE INDEX idx_messages_channel_timestamp '
                'ON messages (channel_id, timestamp)',
          ),
        );
      }
      if (from < 66) {
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.messageGroupSpacing,
        );
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.compactMessageGroupSpacing,
        );
      }
      if (from < 67) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'messages',
          columnName: 'mention_channels_json',
        )) {
          await m.addColumn(messages, messages.mentionChannelsJson);
        }
      }
      if (from < 68) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'voice_settings_json',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.voiceSettingsJson,
          );
        }
      }
      if (from < 69) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'saturation_factor',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.saturationFactor,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'custom_theme_css',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.customThemeCss,
          );
        }
      }
      if (from < 70) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'messages',
          columnName: 'call_json',
        )) {
          await m.addColumn(messages, messages.callJson);
        }
      }
      if (from < 71) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'dm_channels',
          columnName: 'nicks_json',
        )) {
          await m.addColumn(dmChannels, dmChannels.nicksJson);
        }
      }
      if (from < 72) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'roles',
          columnName: 'hoist_position',
        )) {
          await m.addColumn(roles, roles.hoistPosition);
        }
      }
      if (from < 73) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'dm_channels',
          columnName: 'owner_id',
        )) {
          await m.addColumn(dmChannels, dmChannels.ownerId);
        }
      }
      if (from < 74) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'messages',
          columnName: 'author_public_flags',
        )) {
          await m.addColumn(messages, messages.authorPublicFlags);
        }
        await _createTableIfNotExists(m, localSpamOverrides);
      }
      if (from < 75) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'bitrate',
        )) {
          await m.addColumn(channels, channels.bitrate);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'rtc_region',
        )) {
          await m.addColumn(channels, channels.rtcRegion);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'voice_connection_limit',
        )) {
          await m.addColumn(channels, channels.voiceConnectionLimit);
        }
      }
      if (from < 76) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'users',
          columnName: 'mobile',
        )) {
          await m.addColumn(users, users.mobile);
        }
      }
      if (from < 77) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_media_delete_button',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showMediaDeleteButton,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_media_download_button',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showMediaDownloadButton,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_media_favorite_button',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showMediaFavoriteButton,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_suppress_embeds_button',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showSuppressEmbedsButton,
          );
        }
      }
      if (from < 78) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'enable_text_selection',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.enableTextSelection,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_video_seek_preview_thumbnails',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showVideoSeekPreviewThumbnails,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'voice_channel_join_requires_double_click',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.voiceChannelJoinRequiresDoubleClick,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'confirm_before_joining_voice_channels',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.confirmBeforeJoiningVoiceChannels,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_gif_indicator',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showGifIndicator,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_attachment_expiry_indicator',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showAttachmentExpiryIndicator,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_message_action_bar',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showMessageActionBar,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_message_action_bar_quick_reactions',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showMessageActionBarQuickReactions,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_message_action_bar_shift_expand',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showMessageActionBarShiftExpand,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_message_action_bar_only_more_button',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showMessageActionBarOnlyMoreButton,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_gif_button',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showGifButton,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_memes_button',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showMemesButton,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_stickers_button',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showStickersButton,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_emoji_button',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showEmojiButton,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_message_send_button',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showMessageSendButton,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'scroll_to_bottom_on_message_send',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.scrollToBottomOnMessageSend,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'sequential_file_send',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.sequentialFileSend,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'skip_mark_all_as_read_confirmation',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.skipMarkAllAsReadConfirmation,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'preupload_message_attachments',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.preuploadMessageAttachments,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'disable_stream_previews',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.disableStreamPreviews,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'save_gif_favorites_as_saved_media',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.saveGifFavoritesAsSavedMedia,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'search_engines_json',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.searchEnginesJson,
          );
        }
      }
      if (from < 79) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'screen_reader_announce_new_messages',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.screenReaderAnnounceNewMessages,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'sync_reduced_motion_with_system',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.syncReducedMotionWithSystem,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'reduced_motion_override',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.reducedMotionOverride,
          );
        }
      }
      if (from < 80) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'enable_tts_command',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.enableTtsCommand,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'tts_rate',
        )) {
          await m.addColumn(userPreferencesTable, userPreferencesTable.ttsRate);
        }
      }
      if (from < 81) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'dm_message_preview_mode',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.dmMessagePreviewMode,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'always_underline_links',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.alwaysUnderlineLinks,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'dim_strikethrough_text',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.dimStrikethroughText,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_textarea_focus_ring',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showTextareaFocusRing,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'escape_exits_keyboard_mode',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.escapeExitsKeyboardMode,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_context_menu_shortcuts',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showContextMenuShortcuts,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'confirm_before_starting_calls',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.confirmBeforeStartingCalls,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'mobile_gif_autoplay_overridden',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.mobileGifAutoplayOverridden,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'mobile_animate_emoji_overridden',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.mobileAnimateEmojiOverridden,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'mobile_sticker_animation_overridden',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.mobileStickerAnimationOverridden,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'mobile_gif_autoplay_value',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.mobileGifAutoplayValue,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'mobile_animate_emoji_value',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.mobileAnimateEmojiValue,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'mobile_sticker_animation_value',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.mobileStickerAnimationValue,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'keep_animated_emoji_under_reduced_motion',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.keepAnimatedEmojiUnderReducedMotion,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'keep_gif_auto_play_under_reduced_motion',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.keepGifAutoPlayUnderReducedMotion,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'keep_sticker_animation_under_reduced_motion',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.keepStickerAnimationUnderReducedMotion,
          );
        }
      }
      if (from < 82) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'default_web_browser',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.defaultWebBrowser,
          );
        }
      }
      if (from < 83) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'messages',
          columnName: 'translated_content',
        )) {
          await m.addColumn(messages, messages.translatedContent);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'messages',
          columnName: 'translation_source_language',
        )) {
          await m.addColumn(messages, messages.translationSourceLanguage);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'messages',
          columnName: 'translated_source_content',
        )) {
          await m.addColumn(messages, messages.translatedSourceContent);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'messages',
          columnName: 'translation_target_language',
        )) {
          await m.addColumn(messages, messages.translationTargetLanguage);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'messages',
          columnName: 'translation_show_original',
        )) {
          await m.addColumn(messages, messages.translationShowOriginal);
        }
      }
      if (from < 84) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'mobile_splash_zoom_animation',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.mobileSplashZoomAnimation,
          );
        }
      }
      if (from < 85) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'hdr_display_mode',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.hdrDisplayMode,
          );
        }
      }
      if (from < 86) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'servers',
          columnName: 'default_message_notifications',
        )) {
          await m.addColumn(servers, servers.defaultMessageNotifications);
        }
      }
      if (from < 87) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'composer_drafts',
          columnName: 'reply_mentioning',
        )) {
          await m.addColumn(composerDrafts, composerDrafts.replyMentioning);
        }
      }
      if (from < 88) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'servers',
          columnName: 'vanity_url_code',
        )) {
          await m.addColumn(servers, servers.vanityUrlCode);
        }
      }
      if (from < 89) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'chat_wallpaper_json',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.chatWallpaperJson,
          );
        }
      }
      if (from < 90) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'show_alt_text_on_images',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.showAltTextOnImages,
          );
        }
      }
      if (from < 91) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'owner_id',
        )) {
          await m.addColumn(channels, channels.ownerId);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'flags',
        )) {
          await m.addColumn(channels, channels.flags);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'thread_archived',
        )) {
          await m.addColumn(channels, channels.threadArchived);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'thread_locked',
        )) {
          await m.addColumn(channels, channels.threadLocked);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'thread_invitable',
        )) {
          await m.addColumn(channels, channels.threadInvitable);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'thread_auto_archive_duration',
        )) {
          await m.addColumn(channels, channels.threadAutoArchiveDuration);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'thread_archive_timestamp',
        )) {
          await m.addColumn(channels, channels.threadArchiveTimestamp);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'thread_create_timestamp',
        )) {
          await m.addColumn(channels, channels.threadCreateTimestamp);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'message_count',
        )) {
          await m.addColumn(channels, channels.messageCount);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'total_message_sent',
        )) {
          await m.addColumn(channels, channels.totalMessageSent);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'member_count',
        )) {
          await m.addColumn(channels, channels.memberCount);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'applied_tags_json',
        )) {
          await m.addColumn(channels, channels.appliedTagsJson);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'default_auto_archive_duration',
        )) {
          await m.addColumn(channels, channels.defaultAutoArchiveDuration);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'default_thread_rate_limit_per_user',
        )) {
          await m.addColumn(channels, channels.defaultThreadRateLimitPerUser);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'available_tags_json',
        )) {
          await m.addColumn(channels, channels.availableTagsJson);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'default_reaction_emoji_json',
        )) {
          await m.addColumn(channels, channels.defaultReactionEmojiJson);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'default_sort_order',
        )) {
          await m.addColumn(channels, channels.defaultSortOrder);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'default_forum_layout',
        )) {
          await m.addColumn(channels, channels.defaultForumLayout);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'default_tag_setting',
        )) {
          await m.addColumn(channels, channels.defaultTagSetting);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'messages',
          columnName: 'thread_json',
        )) {
          await m.addColumn(messages, messages.threadJson);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'read_states',
          columnName: 'flags',
        )) {
          await m.addColumn(readStates, readStates.flags);
        }
        await _createTableIfNotExists(m, threadMembers);
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_thread_members_guild '
          'ON thread_members (guild_id)',
        );
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_channels_guild_parent_type '
          'ON channels (guild_id, parent_id, type)',
        );
      }
      if (from < 92) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'sync_theme_colors_from_theme_studio',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.syncThemeColorsFromThemeStudio,
          );
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'user_preferences',
          columnName: 'sync_theme_colors_to_theme_studio',
        )) {
          await m.addColumn(
            userPreferencesTable,
            userPreferencesTable.syncThemeColorsToThemeStudio,
          );
        }
      }
      if (from < 93) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'channels',
          columnName: 'rtc_p2p',
        )) {
          await m.addColumn(channels, channels.rtcP2p);
        }
      }
      if (from < 94) {
        await customStatement(
          'DROP TABLE IF EXISTS notification_mention_prefs',
        );
      }
      if (from < 95) {
        for (final GeneratedColumn<String> column in <GeneratedColumn<String>>[
          userPreferencesTable.emojiUsageJson,
          userPreferencesTable.stickerUsageJson,
          userPreferencesTable.memeUsageJson,
          userPreferencesTable.favoriteMemeIdsJson,
          userPreferencesTable.collapsedMemePickerCategoriesJson,
          userPreferencesTable.syncedPreferencesDirtyFieldsJson,
        ]) {
          if (!await _tableHasColumn(
            m.database,
            tableName: 'user_preferences',
            columnName: column.name,
          )) {
            await m.addColumn(userPreferencesTable, column);
          }
        }
        await _moveLocalExpressionUsageToActiveAccount(m.database);
        await customStatement('DROP TABLE IF EXISTS emoji_usage');
      }
      if (from < 96) {
        await _createTableIfNotExists(m, localMessageSends);
      }
      if (from < 97 &&
          await _tableHasColumn(
            m.database,
            tableName: 'servers',
            columnName: 'thread_channels_active',
          )) {
        await customStatement(
          'ALTER TABLE servers DROP COLUMN thread_channels_active',
        );
      }
      if (from < 98) {
        await m.alterTable(
          TableMigration(messages, newColumns: [messages.pollJson]),
        );
      }
      if (from < 99 &&
          await _tableHasColumn(
            m.database,
            tableName: 'read_states',
            columnName: 'missing_since',
          )) {
        await customStatement(
          'ALTER TABLE read_states DROP COLUMN missing_since',
        );
      }
      if (from < 100) {
        for (final GeneratedColumn<Object> column in <GeneratedColumn<Object>>[
          users.operatorPassBadgeHidden,
          users.operatorPassBadgeTimestampHidden,
          users.operatorPassBadgeCountHidden,
        ]) {
          if (!await _tableHasColumn(
            m.database,
            tableName: 'users',
            columnName: column.name,
          )) {
            await m.addColumn(users, column);
          }
        }
      }
      if (from < 101) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'servers',
          columnName: servers.badgeIdsJson.name,
        )) {
          await m.addColumn(servers, servers.badgeIdsJson);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'users',
          columnName: users.hiddenProfileBadgesJson.name,
        )) {
          await m.addColumn(users, users.hiddenProfileBadgesJson);
        }
      }
      if (from < 102) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'roles',
          columnName: roles.icon.name,
        )) {
          await m.addColumn(roles, roles.icon);
        }
        if (!await _tableHasColumn(
          m.database,
          tableName: 'roles',
          columnName: roles.unicodeEmoji.name,
        )) {
          await m.addColumn(roles, roles.unicodeEmoji);
        }
      }
      if (from < 103) {
        await m.database.customStatement(
          'DROP INDEX IF EXISTS idx_messages_channel',
        );
        await m.database.customStatement(
          'DROP INDEX IF EXISTS idx_messages_author',
        );
      }
      if (from < 104) {
        if (!await _tableHasColumn(
          m.database,
          tableName: 'dm_channels',
          columnName: dmChannels.nsfw.name,
        )) {
          await m.addColumn(dmChannels, dmChannels.nsfw);
        }
      }
      if (from < 105 &&
          !await _tableHasColumn(
            m.database,
            tableName: 'user_preferences',
            columnName: userPreferencesTable.systemThemeChosenLocally.name,
          )) {
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.systemThemeChosenLocally,
        );
        await m.database.customStatement(
          'UPDATE user_preferences SET system_theme_chosen_locally = 1 '
          "WHERE theme = 'system'",
        );
      }
      if (from < 106 &&
          !await _tableHasColumn(
            m.database,
            tableName: 'recent_instances',
            columnName: 'url',
          )) {
        await customStatement(
          'ALTER TABLE recent_instances ADD COLUMN url TEXT',
        );
      }
      if (from < 107) {
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_guild_emojis_guild '
          'ON guild_emojis (guild_id)',
        );
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_guild_stickers_guild '
          'ON guild_stickers (guild_id)',
        );
      }
      if (from < 108 &&
          !await _tableHasColumn(
            m.database,
            tableName: 'auth_sessions',
            columnName: 'email',
          )) {
        await customStatement(
          'ALTER TABLE auth_sessions ADD COLUMN email TEXT',
        );
      }
      if (from < 109 &&
          !await _tableHasColumn(
            m.database,
            tableName: 'user_preferences',
            columnName: userPreferencesTable.announceCallJoinsAndLeaves.name,
          )) {
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.announceCallJoinsAndLeaves,
        );
      }
      if (from < 110 &&
          !await _tableHasColumn(
            m.database,
            tableName: 'user_preferences',
            columnName: userPreferencesTable.useSystemDynamicColors.name,
          )) {
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.useSystemDynamicColors,
        );
      }
      if (from < 111) {
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_channels_parent_type '
          'ON channels (parent_id, type)',
        );
      }
      if (from < 112) {
        await customStatement(
          'CREATE TABLE IF NOT EXISTS local_settings (scope TEXT NOT NULL, '
          'key TEXT NOT NULL, value TEXT NOT NULL, '
          'updated_at INTEGER NOT NULL DEFAULT 0, PRIMARY KEY (scope, key))',
        );
      }
      if (from < 113) {
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_notification_mentions_ordinal '
          'ON notification_mention_feed (ordinal)',
        );
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_favorite_channels_parent '
          'ON favorite_channels (parent_id)',
        );
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_member_cache_access_guild '
          'ON member_cache_access (guild_id)',
        );
      }
      if (from < 114 &&
          !await _tableHasColumn(
            m.database,
            tableName: 'auth_sessions',
            columnName: 'global_name',
          )) {
        await customStatement(
          'ALTER TABLE auth_sessions ADD COLUMN global_name TEXT',
        );
      }
      if (from < 115 &&
          !await _tableHasColumn(
            m.database,
            tableName: 'user_preferences',
            columnName: 'stay_interactive_when_unfocused',
          )) {
        await m.addColumn(
          userPreferencesTable,
          userPreferencesTable.stayInteractiveWhenUnfocused,
        );
      }
      if (from < 116) {
        await _createTableIfNotExists(m, messageSegments);
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_messages_channel_snowflake '
          'ON messages (channel_id, CAST(id AS INTEGER))',
        );
      }
      if (from < 117) {
        for (final GeneratedColumn<String> column in <GeneratedColumn<String>>[
          userPreferencesTable.emojiReactionUsageJson,
          userPreferencesTable.pendingExpressionUsesJson,
        ]) {
          if (!await _tableHasColumn(
            m.database,
            tableName: 'user_preferences',
            columnName: column.name,
          )) {
            await m.addColumn(userPreferencesTable, column);
          }
        }
      }
      if (from < 118 &&
          !await _tableHasColumn(
            m.database,
            tableName: 'messages',
            columnName: messages.pollJson.name,
          )) {
        await m.addColumn(messages, messages.pollJson);
      }
      if (from < 119 &&
          !await _tableHasColumn(
            m.database,
            tableName: 'servers',
            columnName: servers.selfAssignableRoleSectionsJson.name,
          )) {
        await m.addColumn(servers, servers.selfAssignableRoleSectionsJson);
      }
      if (from < 120) {
        await _createTableIfNotExists(m, favoriteItemsTable);
        await _createTableIfNotExists(m, favoriteItemsVersionTable);
      }
      if (from < 121 &&
          !await _tableHasColumn(
            m.database,
            tableName: 'channels',
            columnName: channels.moderatorsSeeAnonymousVotes.name,
          )) {
        await m.addColumn(channels, channels.moderatorsSeeAnonymousVotes);
      }
      if (from < 122 && to >= 122) {
        for (final String table in _kDeviceTableNames) {
          await customStatement('DROP TABLE IF EXISTS $table');
        }
        await _createTableIfNotExists(m, accountMeta);
      }
      if (from < 123 && to >= 123) {
        await customStatement('DROP TABLE IF EXISTS favorite_memes_table');
      }
    },
    beforeOpen: (OpeningDetails details) async {
      _opened = true;
      await _claimForOwner();
      await customStatement('PRAGMA optimize=0x10002');
    },
  );

  Future<void> _claimForOwner() async {
    final String? owner = ownerUserId;
    if (owner == null) {
      return;
    }
    final AccountMetaRow? meta = await accountMetaDao.read();
    if (meta != null && meta.userId != owner) {
      throw const AccountDatabaseOwnerMismatch();
    }
    if (meta == null) {
      await customStatement(
        'DELETE FROM user_preferences WHERE user_id != ?',
        <Object>[owner],
      );
      await accountMetaDao.stampOwner(owner);
    }
    await takeStagedPreferences?.call(_adoptPreferences);
  }

  Future<void> _adoptPreferences(Map<String, Object?> values) async {
    final Set<String> known = <String>{
      for (final GeneratedColumn<Object> column
          in userPreferencesTable.$columns)
        column.name,
    };
    final Map<String, Object?> adopted = <String, Object?>{
      for (final MapEntry<String, Object?> entry in values.entries)
        if (known.contains(entry.key)) entry.key: entry.value,
    };
    if (adopted.isEmpty) {
      return;
    }
    await customStatement(
      'INSERT OR IGNORE INTO user_preferences (${adopted.keys.join(', ')}) '
      'VALUES (${List<String>.filled(adopted.length, '?').join(', ')})',
      adopted.values.toList(),
    );
  }

  Future<void> releaseMemory() async {
    if (!_opened) {
      return;
    }
    await Future.wait<void>(<Future<void>>[
      customStatement('PRAGMA shrink_memory'),
      for (int i = 0; i < kSqliteReadPoolSize; i++)
        customSelect('PRAGMA shrink_memory').get(),
    ]);
  }

  Future<void> settleForExit() async {
    if (!_opened) {
      return;
    }
    await customStatement('PRAGMA wal_checkpoint(PASSIVE)');
  }
}

Future<void> _moveLocalExpressionUsageToActiveAccount(
  GeneratedDatabase database,
) async {
  if (!await sqliteTableExists(database, tableName: 'emoji_usage')) {
    return;
  }
  final QueryRow? session = await database
      .customSelect(
        'SELECT user_id FROM auth_sessions WHERE is_valid = 1 '
        'ORDER BY last_active DESC LIMIT 1',
      )
      .getSingleOrNull();
  if (session == null) {
    return;
  }
  final List<QueryRow> rows = await database
      .customSelect('SELECT key, use_count, last_used FROM emoji_usage')
      .get();
  final Map<String, UsageEntry> emoji = <String, UsageEntry>{};
  final Map<String, UsageEntry> sticker = <String, UsageEntry>{};
  final Map<String, UsageEntry> meme = <String, UsageEntry>{};
  for (final QueryRow row in rows) {
    final String key = row.read<String>('key');
    final int count = row.read<int>('use_count');
    final UsageEntry entry = UsageEntry(
      count: count,
      recentUsesMs: List<int>.filled(
        count.clamp(0, kMaxRecentUses),
        row.read<int>('last_used') * 1000,
      ),
    );
    if (key.startsWith('sticker:')) {
      sticker[key.substring('sticker:'.length)] = entry;
    } else if (key.startsWith('meme:')) {
      meme[key.substring('meme:'.length)] = entry;
    } else {
      emoji[key] = entry;
    }
  }
  final int nowMs = DateTime.now().millisecondsSinceEpoch;
  Map<String, UsageEntry> sanitize(Map<String, UsageEntry> usage) =>
      capUsageMap(sanitizeUsageMap(usage, nowMs, normalizePlainUsageKey));
  final Map<String, UsageEntry> emojiUsage = sanitize(emoji);
  final Map<String, UsageEntry> stickerUsage = sanitize(sticker);
  final Map<String, UsageEntry> memeUsage = sanitize(meme);
  final List<String> dirtyFields = <String>[
    if (emojiUsage.isNotEmpty) SyncedPreferenceField.emojiPicker.name,
    if (memeUsage.isNotEmpty) SyncedPreferenceField.memesPicker.name,
    if (stickerUsage.isNotEmpty) SyncedPreferenceField.stickerPicker.name,
  ];
  await database.customStatement(
    'INSERT INTO user_preferences (user_id, emoji_usage_json, '
    'sticker_usage_json, meme_usage_json, '
    'synced_preferences_dirty_fields_json) VALUES (?, ?, ?, ?, ?) '
    'ON CONFLICT(user_id) DO UPDATE SET '
    'emoji_usage_json = excluded.emoji_usage_json, '
    'sticker_usage_json = excluded.sticker_usage_json, '
    'meme_usage_json = excluded.meme_usage_json, '
    'synced_preferences_dirty_fields_json = '
    'excluded.synced_preferences_dirty_fields_json',
    <Object>[
      session.read<String>('user_id'),
      encodeUsageMapJson(emojiUsage),
      encodeUsageMapJson(stickerUsage),
      encodeUsageMapJson(memeUsage),
      jsonEncode(dirtyFields),
    ],
  );
}

Future<bool> _tableHasColumn(
  GeneratedDatabase database, {
  required String tableName,
  required String columnName,
}) async {
  final List<QueryRow> rows = await database
      .customSelect('PRAGMA table_info($tableName)')
      .get();
  return rows.any((QueryRow row) => row.read<String>('name') == columnName);
}

Future<bool> sqliteTableExists(
  GeneratedDatabase database, {
  required String tableName,
}) async {
  final List<QueryRow> rows = await database
      .customSelect(
        "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?",
        variables: <Variable<String>>[Variable<String>(tableName)],
      )
      .get();
  return rows.isNotEmpty;
}

Future<void> _createTableIfNotExists(
  Migrator m,
  TableInfo<Table, dynamic> table,
) async {
  if (!await sqliteTableExists(m.database, tableName: table.actualTableName)) {
    await m.createTable(table);
  }
}
