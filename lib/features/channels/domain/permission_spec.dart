import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/settings/domain/guild/roles/permission_spec.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/constants.dart';

List<GuildPermissionCategorySpec> generateChannelPermissionSpec(
  FluxerLocalizations l10n,
  ChannelType channelType, {
  required bool threads,
  bool stages = false,
  bool polls = false,
  bool soundboard = false,
}) {
  if (channelType == ChannelType.guildStageVoice) {
    return _stageChannelPermissionSpec(l10n, polls: polls);
  }
  final bool isPostChannel =
      threads &&
      (channelType == ChannelType.guildForum ||
          channelType == ChannelType.guildMedia);
  final bool includeThreadPermissions =
      threads &&
      (channelType == ChannelType.guildText ||
          channelType == ChannelType.guildAnnouncement ||
          channelType == ChannelType.guildCategory);
  final bool includeVoicePermissions =
      channelType == ChannelType.guildVoice ||
      channelType == ChannelType.guildCategory;
  return <GuildPermissionCategorySpec>[
    GuildPermissionCategorySpec(
      title: l10n.permissionCategoryChannelAccess,
      permissions: <GuildPermissionEntry>[
        _channelEntry(l10n, PermissionBits.viewChannel),
        _channelEntry(l10n, PermissionBits.viewChannelMembers),
      ],
    ),
    GuildPermissionCategorySpec(
      title: l10n.permissionCategoryChannelManagement,
      permissions: <GuildPermissionEntry>[
        _channelEntry(l10n, PermissionBits.createInstantInvite),
        _channelEntry(l10n, PermissionBits.manageChannels),
        _channelEntry(l10n, PermissionBits.manageRoles),
        _channelEntry(l10n, PermissionBits.manageWebhooks),
      ],
    ),
    GuildPermissionCategorySpec(
      title: l10n.permissionCategoryMessagesMedia,
      permissions: <GuildPermissionEntry>[
        if (isPostChannel) ...<GuildPermissionEntry>[
          GuildPermissionEntry(
            title: l10n.permissionCreatePosts,
            description: l10n.permissionCreatePostsDescription,
            flag: PermissionBits.sendMessages,
          ),
          GuildPermissionEntry(
            title: l10n.permissionSendMessagesInPosts,
            description: l10n.permissionSendMessagesInPostsDescription,
            flag: ThreadPermissionBits.sendMessagesInThreads,
          ),
          GuildPermissionEntry(
            title: l10n.permissionManagePosts,
            description: l10n.permissionManagePostsDescription,
            flag: ThreadPermissionBits.manageThreads,
          ),
        ] else
          _channelEntry(l10n, PermissionBits.sendMessages),
        _channelEntry(l10n, PermissionBits.manageMessages),
        _channelEntry(l10n, PermissionBits.pinMessages),
        _channelEntry(l10n, PermissionBits.embedLinks),
        _channelEntry(l10n, PermissionBits.attachFiles),
        _channelEntry(l10n, PermissionBits.readMessageHistory),
        _channelEntry(l10n, PermissionBits.mentionEveryone),
        _channelEntry(l10n, PermissionBits.useExternalEmojis),
        _channelEntry(l10n, PermissionBits.useExternalStickers),
        _channelEntry(l10n, PermissionBits.addReactions),
        if (polls) ..._pollEntries(l10n),
        _channelEntry(l10n, PermissionBits.bypassSlowmode),
        if (includeThreadPermissions)
          for (final int permission in threadPermissionOrder)
            if (permission != ThreadPermissionBits.createPrivateThreads ||
                channelType != ChannelType.guildAnnouncement)
              _channelEntry(l10n, permission),
      ],
    ),
    if (channelType == ChannelType.guildCategory && stages)
      GuildPermissionCategorySpec(
        title: l10n.permissionCategoryStage,
        permissions: <GuildPermissionEntry>[
          _channelEntry(l10n, PermissionBits.requestToSpeak),
          _channelEntry(l10n, PermissionBits.moderateStage),
        ],
      ),
    if (includeVoicePermissions)
      GuildPermissionCategorySpec(
        title: l10n.permissionCategoryAudioVideo,
        permissions: <GuildPermissionEntry>[
          _channelEntry(l10n, PermissionBits.connect),
          _channelEntry(l10n, PermissionBits.speak),
          _channelEntry(l10n, PermissionBits.stream),
          if (soundboard) ...<GuildPermissionEntry>[
            _channelEntry(l10n, PermissionBits.useSoundboard),
            _channelEntry(l10n, PermissionBits.useExternalSounds),
          ],
          _channelEntry(l10n, PermissionBits.useVad),
          _channelEntry(l10n, PermissionBits.prioritySpeaker),
          _channelEntry(l10n, PermissionBits.muteMembers),
          _channelEntry(l10n, PermissionBits.deafenMembers),
          _channelEntry(l10n, PermissionBits.moveMembers),
          _channelEntry(l10n, PermissionBits.updateRtcRegion),
        ],
      ),
  ];
}

List<GuildPermissionCategorySpec> _stageChannelPermissionSpec(
  FluxerLocalizations l10n, {
  required bool polls,
}) {
  return <GuildPermissionCategorySpec>[
    GuildPermissionCategorySpec(
      title: l10n.permissionCategoryChannelAccess,
      permissions: <GuildPermissionEntry>[
        _channelEntry(l10n, PermissionBits.viewChannel),
        _channelEntry(l10n, PermissionBits.viewChannelMembers),
      ],
    ),
    GuildPermissionCategorySpec(
      title: l10n.permissionCategoryChannelManagement,
      permissions: <GuildPermissionEntry>[
        _channelEntry(l10n, PermissionBits.createInstantInvite),
        _channelEntry(l10n, PermissionBits.manageChannels),
        _channelEntry(l10n, PermissionBits.manageRoles),
        _channelEntry(l10n, PermissionBits.manageWebhooks),
      ],
    ),
    GuildPermissionCategorySpec(
      title: l10n.permissionCategoryMessagesMedia,
      permissions: <GuildPermissionEntry>[
        _channelEntry(l10n, PermissionBits.sendMessages),
        _channelEntry(l10n, PermissionBits.manageMessages),
        _channelEntry(l10n, PermissionBits.pinMessages),
        _channelEntry(l10n, PermissionBits.embedLinks),
        _channelEntry(l10n, PermissionBits.attachFiles),
        _channelEntry(l10n, PermissionBits.readMessageHistory),
        _channelEntry(l10n, PermissionBits.mentionEveryone),
        _channelEntry(l10n, PermissionBits.useExternalEmojis),
        _channelEntry(l10n, PermissionBits.useExternalStickers),
        _channelEntry(l10n, PermissionBits.addReactions),
        if (polls) ..._pollEntries(l10n),
        _channelEntry(l10n, PermissionBits.bypassSlowmode),
      ],
    ),
    GuildPermissionCategorySpec(
      title: l10n.permissionCategoryStage,
      permissions: <GuildPermissionEntry>[
        _channelEntry(l10n, PermissionBits.connect),
        _channelEntry(l10n, PermissionBits.stream),
        _channelEntry(l10n, PermissionBits.requestToSpeak),
        _channelEntry(l10n, PermissionBits.moderateStage),
        _channelEntry(l10n, PermissionBits.muteMembers),
        _channelEntry(l10n, PermissionBits.moveMembers),
        _channelEntry(l10n, PermissionBits.updateRtcRegion),
      ],
    ),
  ];
}

List<GuildPermissionEntry> _pollEntries(FluxerLocalizations l10n) =>
    <GuildPermissionEntry>[
      _channelEntry(l10n, PermissionBits.sendPolls),
      _channelEntry(l10n, PermissionBits.seeVotesOnAnonymousPolls),
    ];

GuildPermissionEntry _channelEntry(FluxerLocalizations l10n, int permission) {
  return GuildPermissionEntry(
    title: channelPermissionTitle(l10n, permission),
    description: channelPermissionDescription(l10n, permission),
    flag: permission,
  );
}

String channelPermissionTitle(FluxerLocalizations l10n, int permission) {
  return switch (permission) {
    PermissionBits.manageChannels => l10n.permissionManageChannel,
    PermissionBits.manageRoles => l10n.permissionManagePermissions,
    _ => permissionTitle(l10n, permission),
  };
}

String? channelPermissionDescription(FluxerLocalizations l10n, int permission) {
  return switch (permission) {
    PermissionBits.manageChannels => l10n.permissionManageChannelDescription,
    PermissionBits.manageRoles => l10n.permissionManagePermissionsDescription,
    PermissionBits.manageWebhooks =>
      l10n.permissionManageWebhooksChannelDescription,
    PermissionBits.viewChannelMembers =>
      l10n.permissionViewChannelMembersChannelDescription,
    PermissionBits.createInstantInvite =>
      l10n.permissionCreateInviteLinksChannelDescription,
    PermissionBits.requestToSpeak =>
      l10n.permissionRequestToSpeakChannelDescription,
    PermissionBits.moderateStage =>
      l10n.permissionModerateStageChannelDescription,
    PermissionBits.useSoundboard =>
      l10n.permissionUseSoundboardChannelDescription,
    PermissionBits.useExternalSounds =>
      l10n.permissionUseExternalSoundsChannelDescription,
    PermissionBits.sendPolls => l10n.permissionCreatePollsChannelDescription,
    PermissionBits.seeVotesOnAnonymousPolls =>
      l10n.permissionSeeVotesOnAnonymousPollsChannelDescription,
    _ => permissionDescription(l10n, permission),
  };
}
