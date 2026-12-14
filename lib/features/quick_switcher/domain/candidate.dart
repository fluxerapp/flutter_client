import 'package:fluxer_app/features/channels/domain/channel.dart'
    show ChannelType;
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/quick_switcher/domain/settings_target.dart';
import 'package:fluxer_app/features/quick_switcher/domain/virtual_guild_type.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';

sealed class QuickSwitcherCandidate {
  const QuickSwitcherCandidate({
    required this.id,
    required this.title,
    this.subtitle,
  });

  final String id;
  final String title;
  final String? subtitle;
}

class QuickSwitcherUserCandidate extends QuickSwitcherCandidate {
  const QuickSwitcherUserCandidate({
    required super.id,
    required super.title,
    required this.userId,
    super.subtitle,
    this.dmChannelId,
    this.avatar,
    this.avatarColor,
    this.username,
    this.globalName,
    this.friendAlias,
    this.nicknames = const <String>[],
    this.isFriend = false,
  });

  final String userId;
  final String? dmChannelId;
  final String? avatar;
  final int? avatarColor;
  final String? username;
  final String? globalName;
  final String? friendAlias;
  final List<String> nicknames;
  final bool isFriend;
}

class QuickSwitcherGroupDmCandidate extends QuickSwitcherCandidate {
  const QuickSwitcherGroupDmCandidate({
    required super.id,
    required super.title,
    required this.channelId,
    super.subtitle,
    this.icon,
    this.groupMembers = const <GroupMemberInfo>[],
    this.memberFields = const <String>[],
  });

  final String channelId;
  final String? icon;
  final List<GroupMemberInfo> groupMembers;
  final List<String> memberFields;
}

class QuickSwitcherChannelCandidate extends QuickSwitcherCandidate {
  const QuickSwitcherChannelCandidate({
    required super.id,
    required super.title,
    required this.channelId,
    required this.guildId,
    required this.isVoice,
    super.subtitle,
    this.channelType = ChannelType.guildText,
    this.guildName,
    this.parentId,
    this.parentName,
    this.position = 0,
    this.parentPosition,
  });

  final String channelId;
  final String guildId;
  final bool isVoice;
  final ChannelType channelType;
  final String? guildName;
  final String? parentId;
  final String? parentName;
  final int position;
  final int? parentPosition;
}

class QuickSwitcherGuildCandidate extends QuickSwitcherCandidate {
  const QuickSwitcherGuildCandidate({
    required super.id,
    required super.title,
    required this.guild,
    super.subtitle,
  });

  final Guild guild;
}

class QuickSwitcherVirtualGuildCandidate extends QuickSwitcherCandidate {
  const QuickSwitcherVirtualGuildCandidate({
    required super.id,
    required super.title,
    required this.virtualGuildType,
    super.subtitle,
  });

  final QuickSwitcherVirtualGuildType virtualGuildType;
}

class QuickSwitcherSettingsCandidate extends QuickSwitcherCandidate {
  const QuickSwitcherSettingsCandidate({
    required super.id,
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
