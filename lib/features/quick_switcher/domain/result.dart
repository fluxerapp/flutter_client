import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart'
    show ChannelType;
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/quick_switcher/domain/settings_target.dart';
import 'package:fluxer_app/features/quick_switcher/domain/virtual_guild_type.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';

sealed class QuickSwitcherResult {
  const QuickSwitcherResult({required this.title, this.subtitle});

  final String title;
  final String? subtitle;
}

class QuickSwitcherHeaderResult extends QuickSwitcherResult {
  const QuickSwitcherHeaderResult({required super.title});
}

class QuickSwitcherUserResult extends QuickSwitcherResult {
  const QuickSwitcherUserResult({
    required super.title,
    required this.userId,
    super.subtitle,
    this.dmChannelId,
    this.avatar,
    this.avatarColor,
  });

  final String userId;
  final String? dmChannelId;
  final String? avatar;
  final int? avatarColor;
}

class QuickSwitcherGroupDmResult extends QuickSwitcherResult {
  const QuickSwitcherGroupDmResult({
    required super.title,
    required this.channelId,
    super.subtitle,
    this.icon,
    this.groupMembers = const <GroupMemberInfo>[],
  });

  final String channelId;
  final String? icon;
  final List<GroupMemberInfo> groupMembers;
}

class QuickSwitcherTextChannelResult extends QuickSwitcherResult {
  const QuickSwitcherTextChannelResult({
    required super.title,
    required this.channelId,
    required this.guildId,
    super.subtitle,
    this.channelType = ChannelType.guildText,
  });

  final String channelId;
  final String guildId;
  final ChannelType channelType;
}

class QuickSwitcherVoiceChannelResult extends QuickSwitcherResult {
  const QuickSwitcherVoiceChannelResult({
    required super.title,
    required this.channelId,
    required this.guildId,
    super.subtitle,
  });

  final String channelId;
  final String guildId;
}

class QuickSwitcherGuildResult extends QuickSwitcherResult {
  const QuickSwitcherGuildResult({
    required super.title,
    required this.guild,
    super.subtitle,
  });

  final Guild guild;
}

class QuickSwitcherVirtualGuildResult extends QuickSwitcherResult {
  const QuickSwitcherVirtualGuildResult({
    required super.title,
    required this.virtualGuildType,
    super.subtitle,
  });

  final QuickSwitcherVirtualGuildType virtualGuildType;
}

class QuickSwitcherSettingsResult extends QuickSwitcherResult {
  const QuickSwitcherSettingsResult({
    required super.title,
    required this.target,
    super.subtitle,
    this.section,
    this.fieldId,
  });

  final QuickSwitcherSettingsTarget target;
  final UserSettingsSection? section;
  final String? fieldId;
}

class QuickSwitcherLinkResult extends QuickSwitcherResult {
  const QuickSwitcherLinkResult({
    required super.title,
    required this.path,
    super.subtitle,
  });

  final String path;
}

class QuickSwitcherAccountResult extends QuickSwitcherResult {
  const QuickSwitcherAccountResult({
    required super.title,
    required this.account,
    super.subtitle,
  });

  final StoredAccount account;
}

class QuickSwitcherAccountDestinationResult extends QuickSwitcherResult {
  const QuickSwitcherAccountDestinationResult({
    required super.title,
    required this.account,
    required this.path,
    required this.channelType,
    super.subtitle,
  });

  final StoredAccount account;
  final String path;
  final ChannelType? channelType;
}

bool isQuickSwitcherExecutable(QuickSwitcherResult result) =>
    result is! QuickSwitcherHeaderResult;

int getFirstSelectableQuickSwitcherIndex(List<QuickSwitcherResult> results) =>
    results.indexWhere(isQuickSwitcherExecutable);

String quickSwitcherResultIdentity(QuickSwitcherResult result) =>
    switch (result) {
      QuickSwitcherHeaderResult(:final title) => 'header:$title',
      QuickSwitcherUserResult(:final userId) => 'user:$userId',
      QuickSwitcherGroupDmResult(:final channelId) => 'group-dm:$channelId',
      QuickSwitcherTextChannelResult(:final channelId) => 'text:$channelId',
      QuickSwitcherVoiceChannelResult(:final channelId) => 'voice:$channelId',
      QuickSwitcherGuildResult(:final guild) => 'guild:${guild.id}',
      QuickSwitcherVirtualGuildResult(:final virtualGuildType) =>
        'virtual-guild:${virtualGuildType.name}',
      QuickSwitcherSettingsResult(
        :final target,
        :final section,
        :final fieldId,
      ) =>
        'settings:${target.name}:${section?.name}:$fieldId',
      QuickSwitcherLinkResult(:final path) => 'link:$path',
      QuickSwitcherAccountResult(:final account) =>
        'account:${account.userId}@${account.instanceDomain}',
      QuickSwitcherAccountDestinationResult(:final account, :final path) =>
        'account:${account.userId}:$path',
    };
