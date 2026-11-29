import 'dart:ui' show Color;

import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_dart/export.dart';

class UserProfileModalData {
  const UserProfileModalData({
    required this.userId,
    required this.user,
    required this.username,
    required this.discriminator,
    required this.displayName,
    required this.avatarUrl,
    required this.avatarColor,
    required this.accentColor,
    required this.bannerUrl,
    required this.bio,
    required this.accountMemberSince,
    required this.guildMemberSince,
    required this.guildName,
    required this.guildIconUrl,
    required this.memberRoles,
    required this.profileBadges,
    required this.mutualFriends,
    required this.mutualCommunities,
    required this.connections,
    required this.relationship,
    required this.pronouns,
    required this.customStatus,
    required this.note,
    required this.isCurrentUser,
    required this.hasGuildProfile,
    required this.isShowingGlobalProfile,
    required this.timezoneOffset,
    required this.profileGuildId,
    required this.memberRoleIds,
    required this.allGuildRoles,
    required this.canManageRoles,
    required this.isGuildOwner,
    required this.viewerHighestRole,
    required this.isBot,
    required this.isSystem,
    required this.canCall,
    required this.profileLimited,
  });

  final String userId;
  final UserPartialResponse? user;
  final String username;
  final String discriminator;
  final String displayName;
  final String? avatarUrl;
  final int? avatarColor;
  final Color accentColor;
  final String? bannerUrl;
  final String? bio;
  final DateTime? accountMemberSince;
  final DateTime? guildMemberSince;
  final String? guildName;
  final String? guildIconUrl;
  final List<MemberRole> memberRoles;
  final List<ProfileBadgeResponse> profileBadges;
  final List<UserPartialResponse> mutualFriends;
  final List<UserProfileFullResponseMutualGuilds> mutualCommunities;
  final List<ConnectionResponse> connections;
  final Friend? relationship;
  final String? pronouns;
  final String? customStatus;
  final String? note;
  final bool isCurrentUser;
  final bool hasGuildProfile;
  final bool isShowingGlobalProfile;
  final int? timezoneOffset;
  final String? profileGuildId;
  final Set<String> memberRoleIds;
  final List<MemberRole> allGuildRoles;
  final bool canManageRoles;
  final bool isGuildOwner;
  final MemberRole? viewerHighestRole;
  final bool isBot;
  final bool isSystem;
  final bool canCall;
  final bool profileLimited;
}
