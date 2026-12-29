import 'package:flutter/widgets.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/members/utils/guild_members_page_permissions.dart';
import 'package:fluxer_app/features/settings/domain/guild/settings_tab.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/user_date_formatting.dart';
import 'package:fluxer_dart/constants.dart';

enum GuildAction {
  openInNewTab,
  markAsRead,
  inviteMembers,
  createChannel,
  createCategory,
  settingsOverview,
  settingsRoles,
  settingsEmoji,
  settingsStickers,
  settingsSoundboard,
  settingsSafetyModeration,
  settingsActivityLog,
  settingsWebhooks,
  settingsDiscovery,
  settingsMembers,
  settingsInviteLinks,
  settingsBans,
  settingsChannels,
  notificationSettings,
  privacySettings,
  editCommunityProfile,
  hideMutedChannels,
  leaveGuild,
  deleteMyMessages,
  debugCommunity,
  copyGuildId,
  reportGuild,
  mute15Min,
  mute30Min,
  mute1Hour,
  mute3Hours,
  mute4Hours,
  mute8Hours,
  mute24Hours,
  mute3Days,
  muteForever,
  unmute,
}

sealed class GuildMenuEntry {
  const GuildMenuEntry();
}

class GuildMenuAction extends GuildMenuEntry {
  final String label;
  final IconData? icon;
  final GuildAction action;
  final bool isDanger;
  final String? hint;

  const GuildMenuAction({
    required this.label,
    required this.action,
    this.icon,
    this.isDanger = false,
    this.hint,
  });
}

class GuildMenuSubmenu extends GuildMenuEntry {
  final String key;
  final String label;
  final IconData? icon;
  final String? hint;
  final List<GuildMenuEntry> children;
  final GuildAction? triggerAction;

  const GuildMenuSubmenu({
    required this.key,
    required this.label,
    required this.children,
    this.icon,
    this.hint,
    this.triggerAction,
  });
}

class GuildMenuCheckbox extends GuildMenuEntry {
  final String label;
  final bool isChecked;
  final GuildAction action;

  const GuildMenuCheckbox({
    required this.label,
    required this.isChecked,
    required this.action,
  });
}

typedef GuildMenuGroup = List<GuildMenuEntry>;

String? _formatMuteHint(
  FluxerLocalizations l10n,
  DateTime? muteEndTime, {
  required String locale,
  required bool use12Hour,
}) {
  if (muteEndTime == null) {
    return l10n.voiceParticipantTooltipMuted;
  }
  final now = DateTime.now();
  if (muteEndTime.isBefore(now)) {
    return null;
  }
  return l10n.guildMenuMutedUntil(
    formatUserTime(muteEndTime.toLocal(), locale, use12Hour: use12Hour),
  );
}

List<GuildMenuGroup> buildGuildMenuGroups({
  required FluxerLocalizations l10n,
  required bool hasUnread,
  required bool isMuted,
  required bool isOwner,
  required int permissions,
  required String locale,
  required bool use12Hour,
  DateTime? muteEndTime,
  bool hideMutedChannels = false,
  bool developerMode = false,
  bool isTouchPrimary = false,
  bool hasSoundboard = false,
  bool isStockCommunity = false,
  bool canEditCommunityProfile = true,
  bool? canInvite,
  Guild? guild,
  bool directMessagesDisabled = false,
  bool muteInLastGroup = false,
  bool tabsShown = false,
}) {
  final GuildMenuEntry muteEntry = isMuted
      ? GuildMenuAction(
          label: l10n.guildMenuUnmuteCommunity,
          icon: PhosphorIconsFill.bellSlash,
          action: GuildAction.unmute,
          hint: _formatMuteHint(
            l10n,
            muteEndTime,
            locale: locale,
            use12Hour: use12Hour,
          ),
        )
      : GuildMenuSubmenu(
          key: 'mute',
          label: l10n.guildMenuMuteCommunity,
          triggerAction: GuildAction.muteForever,
          children: buildMuteSubmenuItems(l10n),
        );
  final p = permissions;
  final canInviteMembers =
      canInvite ?? hasPermission(p, PermissionBits.createInstantInvite);
  final canManageChannels = hasPermission(p, PermissionBits.manageChannels);
  final canAccessSettings = canOpenGuildSettings(
    permissions: p,
    guild: guild,
    isTouchPrimary: isTouchPrimary,
  );

  return <GuildMenuGroup>[
    [
      if (hasUnread)
        GuildMenuAction(
          label: l10n.guildMenuMarkAsRead,
          icon: PhosphorIconsFill.eye,
          action: GuildAction.markAsRead,
        ),
      if (tabsShown)
        GuildMenuAction(
          label: l10n.tabsOpenInNew,
          icon: PhosphorIconsFill.browsers,
          action: GuildAction.openInNewTab,
        ),
      if (canInviteMembers)
        GuildMenuAction(
          label: l10n.guildMenuInviteMembers,
          icon: PhosphorIconsFill.userPlus,
          action: GuildAction.inviteMembers,
        ),
      if (canAccessSettings)
        GuildMenuSubmenu(
          key: 'communitySettings',
          label: l10n.guildMenuCommunitySettings,
          icon: PhosphorIconsFill.gear,
          triggerAction: GuildAction.settingsOverview,
          children: _buildSettingsSubmenu(
            l10n,
            p,
            hasSoundboard: hasSoundboard,
          ),
        ),
      if (canManageChannels) ...[
        GuildMenuAction(
          label: l10n.guildNavbarCreateChannel,
          icon: PhosphorIconsFill.plusCircle,
          action: GuildAction.createChannel,
        ),
        GuildMenuAction(
          label: l10n.guildNavbarCreateCategory,
          icon: PhosphorIconsFill.folderPlus,
          action: GuildAction.createCategory,
        ),
      ],
    ],
    [
      GuildMenuAction(
        label: l10n.notificationSettings,
        icon: PhosphorIconsFill.bell,
        action: GuildAction.notificationSettings,
      ),
      if (!directMessagesDisabled)
        GuildMenuAction(
          label: l10n.privacySettings,
          icon: PhosphorIconsFill.shield,
          action: GuildAction.privacySettings,
        ),
      if (canEditCommunityProfile)
        GuildMenuAction(
          label: l10n.guildMenuEditCommunityProfile,
          icon: PhosphorIconsFill.userCircle,
          action: GuildAction.editCommunityProfile,
        ),
    ],
    [
      if (!muteInLastGroup) muteEntry,
      GuildMenuCheckbox(
        label: l10n.guildMenuHideMutedChannels,
        isChecked: hideMutedChannels,
        action: GuildAction.hideMutedChannels,
      ),
    ],
    [
      GuildMenuAction(
        label: l10n.guildNavbarDeleteMyMessagesConfirm,
        icon: PhosphorIconsFill.trash,
        action: GuildAction.deleteMyMessages,
        isDanger: true,
      ),
      if (!isOwner)
        GuildMenuAction(
          label: l10n.guildMenuReportCommunity,
          icon: PhosphorIconsFill.flag,
          action: GuildAction.reportGuild,
          isDanger: true,
        ),
      if (!isOwner && !isStockCommunity)
        GuildMenuAction(
          label: l10n.guildNavbarLeaveCommunityConfirm,
          icon: PhosphorIconsFill.signOut,
          action: GuildAction.leaveGuild,
          isDanger: true,
        ),
    ],
    if (developerMode)
      [
        GuildMenuAction(
          label: l10n.guildMenuDebugCommunity,
          icon: PhosphorIconsFill.bugBeetle,
          action: GuildAction.debugCommunity,
        ),
      ],
    [
      GuildMenuAction(
        label: l10n.guildMenuCopyCommunityId,
        icon: PhosphorIconsBold.snowflake,
        action: GuildAction.copyGuildId,
      ),
    ],
    if (muteInLastGroup) [muteEntry],
  ];
}

List<GuildMenuGroup> buildGuildHeaderMenuGroups({
  required FluxerLocalizations l10n,
  required bool isOwner,
  required int permissions,
  bool hideMutedChannels = false,
  bool isTouchPrimary = false,
  bool isStockCommunity = false,
  bool canEditCommunityProfile = true,
  bool? canInvite,
  Guild? guild,
  bool directMessagesDisabled = false,
}) {
  final int p = permissions;
  final bool canInviteMembers =
      canInvite ?? hasPermission(p, PermissionBits.createInstantInvite);
  final bool canManageChannels = hasPermission(
    p,
    PermissionBits.manageChannels,
  );
  final bool canAccessSettings = canOpenGuildSettings(
    permissions: p,
    guild: guild,
    isTouchPrimary: isTouchPrimary,
  );
  return <GuildMenuGroup>[
    [
      if (canInviteMembers)
        GuildMenuAction(
          label: l10n.guildMenuInviteMembers,
          icon: PhosphorIconsFill.userPlus,
          action: GuildAction.inviteMembers,
        ),
      if (canAccessSettings)
        GuildMenuAction(
          label: l10n.guildMenuCommunitySettings,
          icon: PhosphorIconsFill.gear,
          action: GuildAction.settingsOverview,
        ),
      if (canManageChannels) ...[
        GuildMenuAction(
          label: l10n.guildNavbarCreateChannel,
          icon: PhosphorIconsFill.plusCircle,
          action: GuildAction.createChannel,
        ),
        GuildMenuAction(
          label: l10n.guildNavbarCreateCategory,
          icon: PhosphorIconsFill.folderPlus,
          action: GuildAction.createCategory,
        ),
      ],
      GuildMenuAction(
        label: l10n.notificationSettings,
        icon: PhosphorIconsFill.bell,
        action: GuildAction.notificationSettings,
      ),
      if (!directMessagesDisabled)
        GuildMenuAction(
          label: l10n.privacySettings,
          icon: PhosphorIconsFill.shield,
          action: GuildAction.privacySettings,
        ),
      if (canEditCommunityProfile)
        GuildMenuAction(
          label: l10n.guildMenuEditCommunityProfile,
          icon: PhosphorIconsFill.userCircle,
          action: GuildAction.editCommunityProfile,
        ),
      GuildMenuCheckbox(
        label: l10n.guildMenuHideMutedChannels,
        isChecked: hideMutedChannels,
        action: GuildAction.hideMutedChannels,
      ),
      if (!isOwner) ...[
        GuildMenuAction(
          label: l10n.guildNavbarDeleteMyMessagesConfirm,
          icon: PhosphorIconsFill.trash,
          action: GuildAction.deleteMyMessages,
          isDanger: true,
        ),
        if (!isStockCommunity)
          GuildMenuAction(
            label: l10n.guildNavbarLeaveCommunityConfirm,
            icon: PhosphorIconsFill.signOut,
            action: GuildAction.leaveGuild,
            isDanger: true,
          ),
      ],
    ],
  ];
}

typedef _SettingsTabDef = ({
  GuildAction action,
  List<int> perms,
  IconData icon,
});

const List<_SettingsTabDef> _settingsTabDefs = <_SettingsTabDef>[
  (
    action: GuildAction.settingsOverview,
    perms: [PermissionBits.manageGuild],
    icon: PhosphorIconsFill.gear,
  ),
  (
    action: GuildAction.settingsRoles,
    perms: [PermissionBits.manageRoles],
    icon: PhosphorIconsFill.shield,
  ),
  (
    action: GuildAction.settingsChannels,
    perms: [PermissionBits.manageChannels],
    icon: PhosphorIconsFill.hash,
  ),
  (
    action: GuildAction.settingsSafetyModeration,
    perms: [PermissionBits.manageGuild],
    icon: PhosphorIconsFill.hammer,
  ),
  (
    action: GuildAction.settingsActivityLog,
    perms: [PermissionBits.viewAuditLog],
    icon: PhosphorIconsFill.bookOpen,
  ),
  (
    action: GuildAction.settingsEmoji,
    perms: [PermissionBits.createExpressions, PermissionBits.manageExpressions],
    icon: PhosphorIconsFill.smiley,
  ),
  (
    action: GuildAction.settingsStickers,
    perms: [PermissionBits.createExpressions, PermissionBits.manageExpressions],
    icon: PhosphorIconsFill.sticker,
  ),
  (
    action: GuildAction.settingsSoundboard,
    perms: [PermissionBits.createExpressions, PermissionBits.manageExpressions],
    icon: PhosphorIconsBold.waveform,
  ),
  (
    action: GuildAction.settingsWebhooks,
    perms: [PermissionBits.manageWebhooks],
    icon: PhosphorIconsFill.webhooksLogo,
  ),
  (
    action: GuildAction.settingsDiscovery,
    perms: [PermissionBits.manageGuild],
    icon: PhosphorIconsFill.compass,
  ),
  (
    action: GuildAction.settingsMembers,
    perms: membersPagePermissions,
    icon: PhosphorIconsFill.users,
  ),
  (
    action: GuildAction.settingsInviteLinks,
    perms: [PermissionBits.manageGuild],
    icon: PhosphorIconsFill.ticket,
  ),
  (
    action: GuildAction.settingsBans,
    perms: [PermissionBits.banMembers],
    icon: PhosphorIconsFill.prohibit,
  ),
];

String _settingsTabLabel(GuildAction action, FluxerLocalizations l10n) {
  return switch (action) {
    GuildAction.settingsOverview => l10n.guildMenuSettingsGeneral,
    GuildAction.settingsRoles => l10n.guildMenuSettingsRoles,
    GuildAction.settingsEmoji => l10n.guildMenuSettingsEmoji,
    GuildAction.settingsStickers => l10n.guildMenuSettingsStickers,
    GuildAction.settingsSoundboard => l10n.soundboardTitle,
    GuildAction.settingsSafetyModeration =>
      l10n.guildMenuSettingsSafetyModeration,
    GuildAction.settingsActivityLog => l10n.guildMenuSettingsActivityLog,
    GuildAction.settingsWebhooks => l10n.guildMenuSettingsWebhooks,
    GuildAction.settingsDiscovery => l10n.guildMenuSettingsDiscovery,
    GuildAction.settingsMembers => l10n.guildMenuSettingsMembers,
    GuildAction.settingsInviteLinks => l10n.guildMenuSettingsInviteLinks,
    GuildAction.settingsBans => l10n.guildMenuSettingsBans,
    GuildAction.settingsChannels => l10n.guildMenuSettingsChannels,
    _ => '',
  };
}

bool canAccessGuildSettingsTab(GuildAction action, int permissions) {
  for (final _SettingsTabDef tab in _settingsTabDefs) {
    if (tab.action == action) {
      return tab.perms.any(
        (int permission) => hasPermission(permissions, permission),
      );
    }
  }
  return false;
}

List<GuildMenuEntry> _buildSettingsSubmenu(
  FluxerLocalizations l10n,
  int permissions, {
  required bool hasSoundboard,
}) {
  return [
    for (final _SettingsTabDef tab in _settingsTabDefs)
      if ((hasSoundboard || tab.action != GuildAction.settingsSoundboard) &&
          tab.perms.any((int p) => hasPermission(permissions, p)))
        GuildMenuAction(
          label: _settingsTabLabel(tab.action, l10n),
          action: tab.action,
          icon: tab.icon,
        ),
  ];
}

List<GuildMenuEntry> buildMuteSubmenuItems(FluxerLocalizations l10n) {
  return <GuildMenuEntry>[
    GuildMenuAction(label: l10n.dmMuteFor15Min, action: GuildAction.mute15Min),
    GuildMenuAction(label: l10n.dmMuteFor30Min, action: GuildAction.mute30Min),
    GuildMenuAction(label: l10n.dmMuteFor1Hour, action: GuildAction.mute1Hour),
    GuildMenuAction(
      label: l10n.dmMuteFor3Hours,
      action: GuildAction.mute3Hours,
    ),
    GuildMenuAction(
      label: l10n.dmMuteFor4Hours,
      action: GuildAction.mute4Hours,
    ),
    GuildMenuAction(
      label: l10n.dmMuteFor8Hours,
      action: GuildAction.mute8Hours,
    ),
    GuildMenuAction(
      label: l10n.dmMuteFor24Hours,
      action: GuildAction.mute24Hours,
    ),
    GuildMenuAction(label: l10n.dmMuteFor3Days, action: GuildAction.mute3Days),
    GuildMenuAction(label: l10n.dmMuteForever, action: GuildAction.muteForever),
  ];
}
