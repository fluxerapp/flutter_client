abstract final class RouteNames {
  static const login = 'login';

  static const reconnecting = 'reconnecting';

  static const notifications = 'notifications';
  static const you = 'you';

  static const dms = 'dms';
  static const dmChannel = 'dm-channel';
  static const dmChannelCall = 'dm-channel-call';
  static const dmMessage = 'dm-message';
  static const favorites = 'favorites';
  static const favoritesChannel = 'favorites-channel';
  static const favoritesMessage = 'favorites-message';
  static const discover = 'discover';
  static const guild = 'guild';
  static const guildMembers = 'guild-members';
  static const guildRoles = 'guild-roles';
  static const channel = 'channel';
  static const message = 'message';
  static const bookmarks = 'bookmarks';
  static const mentions = 'mentions';

  static const invite = 'invite';
  static const gift = 'gift';
  static const themePreview = 'theme-preview';

  static const guildSettings = 'guild-settings';

  static const guildSettingsOverview = 'guild-settings-overview';
  static const guildSettingsRoles = 'guild-settings-roles';
  static const guildSettingsEmoji = 'guild-settings-emoji';
  static const guildSettingsStickers = 'guild-settings-stickers';
  static const guildSettingsSoundboard = 'guild-settings-soundboard';
  static const guildSettingsModeration = 'guild-settings-moderation';
  static const guildSettingsAuditLog = 'guild-settings-audit-log';
  static const guildSettingsWebhooks = 'guild-settings-webhooks';
  static const guildSettingsDiscovery = 'guild-settings-discovery';
  static const guildSettingsMembers = 'guild-settings-members';
  static const guildSettingsInvites = 'guild-settings-invites';
  static const guildSettingsBans = 'guild-settings-bans';
  static const guildSettingsChannels = 'guild-settings-channels';

  static const channelSettings = 'channel-settings';
  static const channelSettingsOverview = 'channel-settings-overview';
  static const channelSettingsPermissions = 'channel-settings-permissions';
  static const channelSettingsInvites = 'channel-settings-invites';
  static const channelSettingsWebhooks = 'channel-settings-webhooks';
}

/// Path builders mirroring web app's Routes object.
// ignore: avoid_classes_with_only_static_members
abstract final class RoutePaths {
  static const me = '/channels/@me';
  static const meFriendsQuery = 'friends';
  static const meFriends = '$me?$meFriendsQuery=1';
  static String dmChannel(String channelId) => '/channels/@me/$channelId';
  static String dmChannelCall(String channelId) =>
      '/channels/@me/$channelId/call';
  static String dmChannelMessage(String channelId, String messageId) =>
      '/channels/@me/$channelId/$messageId';
  static const favoritesBase = '/channels/@favorites';
  static const discover = '/channels/@explore';
  static const legacyDiscover = '/channels/@discover';
  static String favoritesChannel(String channelId) =>
      '/channels/@favorites/$channelId';
  static String favoritesChannelMessage(String channelId, String messageId) =>
      '/channels/@favorites/$channelId/$messageId';
  static String guild(String guildId) => '/channels/$guildId';
  static const guildStayOnListQuery = 'list';
  static String guildChannelList(String guildId) =>
      '/channels/$guildId?$guildStayOnListQuery=1';
  static String guildMembers(String guildId) => '/channels/$guildId/members';
  static String guildRoles(String guildId) => '/channels/$guildId/roles';
  static String guildChannel(String guildId, String channelId) =>
      '/channels/$guildId/$channelId';
  static String guildChannelMessage(
    String guildId,
    String channelId,
    String messageId,
  ) => '/channels/$guildId/$channelId/$messageId';
  static String inviteLink(String code) => '/invite/$code';
  static String giftLink(String code) => '/gift/$code';
  static String guildSettingsPath(String guildId, {String? tab}) {
    final base = '/settings/guild/$guildId';
    if (tab == null) {
      return base;
    }
    return '$base?tab=$tab';
  }

  static String guildSettingsOverviewPath(String guildId) =>
      '/settings/guild/$guildId/overview';
  static String guildSettingsRolesPath(String guildId) =>
      '/settings/guild/$guildId/roles';
  static String guildSettingsEmojiPath(String guildId) =>
      '/settings/guild/$guildId/emoji';
  static String guildSettingsStickersPath(String guildId) =>
      '/settings/guild/$guildId/stickers';
  static String guildSettingsSoundboardPath(String guildId) =>
      '/settings/guild/$guildId/soundboard';
  static String guildSettingsModerationPath(String guildId) =>
      '/settings/guild/$guildId/moderation';
  static String guildSettingsAuditLogPath(String guildId) =>
      '/settings/guild/$guildId/audit-log';
  static String guildSettingsWebhooksPath(String guildId) =>
      '/settings/guild/$guildId/webhooks';
  static String guildSettingsDiscoveryPath(String guildId) =>
      '/settings/guild/$guildId/discovery';
  static String guildSettingsMembersPath(String guildId) =>
      '/settings/guild/$guildId/members';
  static String guildSettingsInvitesPath(String guildId) =>
      '/settings/guild/$guildId/invites';
  static String guildSettingsBansPath(String guildId) =>
      '/settings/guild/$guildId/bans';
  static String guildSettingsChannelsPath(String guildId) =>
      '/settings/guild/$guildId/channels';

  static String channelSettingsPath(String channelId, {String? tab}) {
    final String base = '/settings/channel/$channelId';
    if (tab == null) {
      return base;
    }
    return '$base?tab=$tab';
  }

  static String channelSettingsOverviewPath(String channelId) =>
      '/settings/channel/$channelId/overview';
  static String channelSettingsPermissionsPath(String channelId) =>
      '/settings/channel/$channelId/permissions';
  static String channelSettingsInvitesPath(String channelId) =>
      '/settings/channel/$channelId/invites';
  static String channelSettingsWebhooksPath(String channelId) =>
      '/settings/channel/$channelId/webhooks';

  static const notificationsPath = '/notifications';
  static const youPath = '/you';
  static const bookmarksPath = '/bookmarks';
  static const mentionsPath = '/mentions';
}
