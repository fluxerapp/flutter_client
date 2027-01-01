import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/constants.dart';

class GuildPermissionEntry {
  const GuildPermissionEntry({
    required this.title,
    required this.flag,
    this.description,
  });

  final String title;
  final String? description;
  final int flag;
}

class GuildPermissionCategorySpec {
  const GuildPermissionCategorySpec({
    required this.title,
    required this.permissions,
  });

  final String title;
  final List<GuildPermissionEntry> permissions;
}

const List<int> threadPermissionOrder = <int>[
  ThreadPermissionBits.createPublicThreads,
  ThreadPermissionBits.createPrivateThreads,
  ThreadPermissionBits.sendMessagesInThreads,
  ThreadPermissionBits.manageThreads,
];

List<GuildPermissionCategorySpec> generateGuildPermissionSpec(
  FluxerLocalizations l10n, {
  bool stages = false,
  bool polls = false,
  bool soundboard = false,
}) {
  return <GuildPermissionCategorySpec>[
    GuildPermissionCategorySpec(
      title: l10n.permissionCategoryCommunityWide,
      permissions: <GuildPermissionEntry>[
        _entry(l10n, PermissionBits.administrator),
        _entry(l10n, PermissionBits.viewAuditLog),
        _entry(l10n, PermissionBits.manageGuild),
        _entry(l10n, PermissionBits.manageRoles),
        _entry(l10n, PermissionBits.manageChannels),
        _entry(l10n, PermissionBits.kickMembers),
        _entry(l10n, PermissionBits.banMembers),
        _entry(l10n, PermissionBits.createInstantInvite),
        _entry(l10n, PermissionBits.changeNickname),
        _entry(l10n, PermissionBits.manageNicknames),
        _entry(l10n, PermissionBits.createExpressions),
        _entry(l10n, PermissionBits.manageExpressions),
        _entry(l10n, PermissionBits.manageWebhooks),
      ],
    ),
    GuildPermissionCategorySpec(
      title: l10n.permissionCategoryChannelAccess,
      permissions: <GuildPermissionEntry>[
        _entry(l10n, PermissionBits.viewChannel),
        _entry(l10n, PermissionBits.viewChannelMembers),
      ],
    ),
    GuildPermissionCategorySpec(
      title: l10n.permissionCategoryMessagesMedia,
      permissions: <GuildPermissionEntry>[
        _entry(l10n, PermissionBits.sendMessages),
        _entry(l10n, PermissionBits.sendTtsMessages),
        _entry(l10n, PermissionBits.manageMessages),
        _entry(l10n, PermissionBits.pinMessages),
        _entry(l10n, PermissionBits.embedLinks),
        _entry(l10n, PermissionBits.attachFiles),
        _entry(l10n, PermissionBits.readMessageHistory),
        _entry(l10n, PermissionBits.mentionEveryone),
        _entry(l10n, PermissionBits.useExternalEmojis),
        _entry(l10n, PermissionBits.useExternalStickers),
        _entry(l10n, PermissionBits.addReactions),
        if (polls) ...<GuildPermissionEntry>[
          _entry(l10n, PermissionBits.sendPolls),
          _entry(l10n, PermissionBits.seeVotesOnAnonymousPolls),
        ],
        _entry(l10n, PermissionBits.bypassSlowmode),
        for (final int permission in threadPermissionOrder)
          _entry(l10n, permission),
      ],
    ),
    GuildPermissionCategorySpec(
      title: l10n.permissionCategoryModeration,
      permissions: <GuildPermissionEntry>[
        _entry(l10n, PermissionBits.moderateMembers),
      ],
    ),
    GuildPermissionCategorySpec(
      title: l10n.permissionCategoryAudioVideo,
      permissions: <GuildPermissionEntry>[
        _entry(l10n, PermissionBits.connect),
        _entry(l10n, PermissionBits.speak),
        _entry(l10n, PermissionBits.stream),
        if (soundboard) ...<GuildPermissionEntry>[
          _entry(l10n, PermissionBits.useSoundboard),
          _entry(l10n, PermissionBits.useExternalSounds),
        ],
        _entry(l10n, PermissionBits.useVad),
        _entry(l10n, PermissionBits.prioritySpeaker),
        _entry(l10n, PermissionBits.muteMembers),
        _entry(l10n, PermissionBits.deafenMembers),
        _entry(l10n, PermissionBits.moveMembers),
        _entry(l10n, PermissionBits.updateRtcRegion),
      ],
    ),
    if (stages)
      GuildPermissionCategorySpec(
        title: l10n.permissionCategoryStage,
        permissions: <GuildPermissionEntry>[
          _entry(l10n, PermissionBits.requestToSpeak),
          _entry(l10n, PermissionBits.moderateStage),
        ],
      ),
  ];
}

GuildPermissionEntry _entry(FluxerLocalizations l10n, int permission) {
  return GuildPermissionEntry(
    title: permissionTitle(l10n, permission),
    description: permissionDescription(l10n, permission),
    flag: permission,
  );
}

String permissionTitle(FluxerLocalizations l10n, int permission) {
  return switch (permission) {
    PermissionBits.administrator => l10n.permissionAdministrator,
    PermissionBits.viewAuditLog => l10n.permissionViewActivityLog,
    PermissionBits.manageGuild => l10n.permissionManageCommunity,
    PermissionBits.manageRoles => l10n.permissionManageRoles,
    PermissionBits.manageChannels => l10n.permissionManageChannels,
    PermissionBits.kickMembers => l10n.permissionKickMembers,
    PermissionBits.banMembers => l10n.permissionBanMembers,
    PermissionBits.createInstantInvite => l10n.permissionCreateInviteLinks,
    PermissionBits.changeNickname => l10n.permissionChangeOwnNickname,
    PermissionBits.manageNicknames => l10n.permissionManageNicknames,
    PermissionBits.createExpressions => l10n.permissionCreateEmojiStickers,
    PermissionBits.manageExpressions => l10n.permissionManageEmojiStickers,
    PermissionBits.manageWebhooks => l10n.permissionManageWebhooks,
    PermissionBits.sendMessages => l10n.permissionSendMessages,
    PermissionBits.sendTtsMessages => l10n.permissionSendTtsMessages,
    PermissionBits.manageMessages => l10n.permissionManageMessages,
    PermissionBits.pinMessages => l10n.permissionPinMessages,
    PermissionBits.embedLinks => l10n.permissionEmbedLinks,
    PermissionBits.attachFiles => l10n.permissionAttachFiles,
    PermissionBits.readMessageHistory => l10n.permissionReadMessageHistory,
    PermissionBits.mentionEveryone => l10n.permissionMentionEveryone,
    PermissionBits.useExternalEmojis => l10n.permissionUseExternalEmoji,
    PermissionBits.useExternalStickers => l10n.permissionUseExternalStickers,
    PermissionBits.addReactions => l10n.permissionAddReactions,
    PermissionBits.sendPolls => l10n.permissionCreatePolls,
    PermissionBits.seeVotesOnAnonymousPolls =>
      l10n.permissionSeeVotesOnAnonymousPolls,
    PermissionBits.bypassSlowmode => l10n.permissionBypassSlowmode,
    PermissionBits.moderateMembers => l10n.permissionTimeOutMembers,
    PermissionBits.viewChannel => l10n.permissionViewChannel,
    PermissionBits.viewChannelMembers => l10n.permissionViewChannelMembers,
    PermissionBits.connect => l10n.permissionConnect,
    PermissionBits.speak => l10n.permissionSpeak,
    PermissionBits.stream => l10n.permissionStreamVideo,
    PermissionBits.useSoundboard => l10n.permissionUseSoundboard,
    PermissionBits.useExternalSounds => l10n.permissionUseExternalSounds,
    PermissionBits.useVad => l10n.permissionUseVoiceActivity,
    PermissionBits.prioritySpeaker => l10n.permissionPrioritySpeaker,
    PermissionBits.muteMembers => l10n.permissionMuteMembers,
    PermissionBits.deafenMembers => l10n.permissionDeafenMembers,
    PermissionBits.moveMembers => l10n.permissionMoveMembers,
    PermissionBits.updateRtcRegion => l10n.permissionSetVoiceRegion,
    PermissionBits.requestToSpeak => l10n.permissionRequestToSpeak,
    PermissionBits.moderateStage => l10n.permissionModerateStage,
    ThreadPermissionBits.manageThreads => l10n.permissionManageThreads,
    ThreadPermissionBits.createPublicThreads =>
      l10n.permissionCreatePublicThreads,
    ThreadPermissionBits.createPrivateThreads =>
      l10n.permissionCreatePrivateThreads,
    ThreadPermissionBits.sendMessagesInThreads =>
      l10n.permissionSendMessagesInThreads,
    _ => throw ArgumentError.value(permission, 'permission'),
  };
}

String? permissionDescription(FluxerLocalizations l10n, int permission) {
  return switch (permission) {
    PermissionBits.administrator => l10n.permissionAdministratorDescription,
    PermissionBits.viewAuditLog => l10n.permissionViewActivityLogDescription,
    PermissionBits.manageGuild => l10n.permissionManageCommunityDescription,
    PermissionBits.manageRoles => l10n.permissionManageRolesDescription,
    PermissionBits.manageChannels => l10n.permissionManageChannelsDescription,
    PermissionBits.changeNickname =>
      l10n.permissionChangeOwnNicknameDescription,
    PermissionBits.manageNicknames => l10n.permissionManageNicknamesDescription,
    PermissionBits.createExpressions =>
      l10n.permissionCreateEmojiStickersDescription,
    PermissionBits.manageExpressions =>
      l10n.permissionManageEmojiStickersDescription,
    PermissionBits.manageWebhooks => l10n.permissionManageWebhooksDescription,
    PermissionBits.sendTtsMessages => l10n.permissionSendTtsMessagesDescription,
    PermissionBits.manageMessages => l10n.permissionManageMessagesDescription,
    PermissionBits.mentionEveryone => l10n.permissionMentionEveryoneDescription,
    PermissionBits.useExternalEmojis =>
      l10n.permissionUseExternalEmojiDescription,
    PermissionBits.addReactions => l10n.permissionAddReactionsDescription,
    PermissionBits.sendPolls => l10n.permissionCreatePollsDescription,
    PermissionBits.seeVotesOnAnonymousPolls =>
      l10n.permissionSeeVotesOnAnonymousPollsDescription,
    PermissionBits.bypassSlowmode => l10n.permissionBypassSlowmodeDescription,
    PermissionBits.moderateMembers => l10n.permissionTimeOutMembersDescription,
    PermissionBits.viewChannelMembers =>
      l10n.permissionViewChannelMembersDescription,
    PermissionBits.useSoundboard => l10n.permissionUseSoundboardDescription,
    PermissionBits.useExternalSounds =>
      l10n.permissionUseExternalSoundsDescription,
    PermissionBits.useVad => l10n.permissionUseVoiceActivityDescription,
    PermissionBits.moveMembers => l10n.permissionMoveMembersDescription,
    PermissionBits.requestToSpeak => l10n.permissionRequestToSpeakDescription,
    PermissionBits.moderateStage => l10n.permissionModerateStageDescription,
    ThreadPermissionBits.manageThreads =>
      l10n.permissionManageThreadsDescription,
    ThreadPermissionBits.createPublicThreads =>
      l10n.permissionCreatePublicThreadsDescription,
    ThreadPermissionBits.createPrivateThreads =>
      l10n.permissionCreatePrivateThreadsDescription,
    ThreadPermissionBits.sendMessagesInThreads =>
      l10n.permissionSendMessagesInThreadsDescription,
    _ => null,
  };
}

List<GuildPermissionCategorySpec> filterGuildPermissionSpec({
  required List<GuildPermissionCategorySpec> specs,
  required String query,
}) {
  final String normalizedQuery = query.trim().toLowerCase();
  if (normalizedQuery.isEmpty) {
    return specs;
  }
  return specs
      .map((GuildPermissionCategorySpec spec) {
        final List<GuildPermissionEntry> filteredPermissions = spec.permissions
            .where((GuildPermissionEntry entry) {
              final bool titleMatch = entry.title.toLowerCase().contains(
                normalizedQuery,
              );
              final String? description = entry.description;
              final bool descriptionMatch =
                  description != null &&
                  description.toLowerCase().contains(normalizedQuery);
              return titleMatch || descriptionMatch;
            })
            .toList();
        if (filteredPermissions.isEmpty) {
          return null;
        }
        return GuildPermissionCategorySpec(
          title: spec.title,
          permissions: filteredPermissions,
        );
      })
      .whereType<GuildPermissionCategorySpec>()
      .toList();
}
