import 'package:flutter/foundation.dart' show immutable;
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_section.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_dart/constants.dart';

// Should really be in upstream constants folder but was not done upstream
const int kMaxSelfAssignableRoleSections = 10;
const int kMaxSelfAssignableRolesPerSection = 25;
const int kSelfAssignableRoleSectionContentMaxLength = 1000;
const int kSelfAssignableRoleDescriptionMaxLength = 100;
const String kRolesPageMentionToken = '<id:roles>';
const String kRolesPageMentionPlainText = '#roles';
const List<String> kSelfAssignableRoleSectionAuditKeys = <String>[
  'self_assignable_role_ids',
  'self_assignable_role_descriptions',
  'self_assignable_role_section_contents',
  'self_assignable_role_section_max_roles',
  'self_assignable_required_role_ids',
];

const int _kBlockedPermissions =
    PermissionBits.kickMembers |
    PermissionBits.banMembers |
    PermissionBits.administrator |
    PermissionBits.manageChannels |
    PermissionBits.manageGuild |
    PermissionBits.viewAuditLog |
    PermissionBits.manageMessages |
    PermissionBits.mentionEveryone |
    PermissionBits.muteMembers |
    PermissionBits.deafenMembers |
    PermissionBits.moveMembers |
    PermissionBits.manageNicknames |
    PermissionBits.manageRoles |
    PermissionBits.manageWebhooks |
    PermissionBits.manageExpressions |
    PermissionBits.moderateMembers |
    PermissionBits.pinMessages |
    PermissionBits.bypassSlowmode |
    PermissionBits.moderateStage |
    PermissionBits.prioritySpeaker |
    PermissionBits.createExpressions |
    PermissionBits.updateRtcRegion |
    ThreadPermissionBits.manageThreads;

const int _kModeratorPermissions =
    PermissionBits.administrator |
    PermissionBits.kickMembers |
    PermissionBits.banMembers |
    PermissionBits.moderateMembers |
    PermissionBits.manageNicknames |
    PermissionBits.manageRoles;

enum SelfAssignableRoleBlock { elevatedPermissions, aboveModeratorRoles }

@immutable
class SelfAssignableRoleContext {
  const SelfAssignableRoleContext({
    required this.lowestModeratorRole,
    required this.roleIdsWithBlockedOverwrites,
  });

  final MemberRole? lowestModeratorRole;
  final Set<String> roleIdsWithBlockedOverwrites;
}

bool _canRoleBeSelfAssignable(int permissions) =>
    (permissions & _kBlockedPermissions) == 0;

bool _ranksAtOrAbove(MemberRole role, MemberRole other) {
  if (role.position != other.position) {
    return role.position > other.position;
  }
  return BigInt.parse(role.id) <= BigInt.parse(other.id);
}

SelfAssignableRoleContext buildSelfAssignableRoleContext({
  required Iterable<MemberRole> roles,
  required String everyoneRoleId,
  required Iterable<({String roleId, int allow})> roleOverwrites,
}) {
  MemberRole? lowest;
  for (final MemberRole role in roles) {
    if (role.id == everyoneRoleId ||
        (role.permissions & _kModeratorPermissions) == 0) {
      continue;
    }
    if (lowest == null || _ranksAtOrAbove(lowest, role)) {
      lowest = role;
    }
  }
  return SelfAssignableRoleContext(
    lowestModeratorRole: lowest,
    roleIdsWithBlockedOverwrites: <String>{
      for (final ({String roleId, int allow}) overwrite in roleOverwrites)
        if (!_canRoleBeSelfAssignable(overwrite.allow)) overwrite.roleId,
    },
  );
}

SelfAssignableRoleBlock? selfAssignableRoleBlock(
  MemberRole role,
  SelfAssignableRoleContext context,
) {
  if (!_canRoleBeSelfAssignable(role.permissions) ||
      context.roleIdsWithBlockedOverwrites.contains(role.id)) {
    return SelfAssignableRoleBlock.elevatedPermissions;
  }
  final MemberRole? lowest = context.lowestModeratorRole;
  if (lowest != null && _ranksAtOrAbove(role, lowest)) {
    return SelfAssignableRoleBlock.aboveModeratorRoles;
  }
  return null;
}

bool holdsRoleOutside(Iterable<String> memberRoleIds, Set<String> excluded) =>
    memberRoleIds.any((String roleId) => !excluded.contains(roleId));

bool canUseSelfAssignableRoleSection(
  List<String> requiredRoleIds,
  Set<String>? memberRoleIds,
) =>
    requiredRoleIds.isEmpty ||
    requiredRoleIds.any(
      (String roleId) => memberRoleIds?.contains(roleId) ?? false,
    );

sealed class SelfAssignableRolePick {
  const SelfAssignableRolePick();
}

final class SelfAssignableRolePickAllowed extends SelfAssignableRolePick {
  const SelfAssignableRolePickAllowed(this.replacedRoleIds);

  final List<String> replacedRoleIds;
}

final class SelfAssignableRolePickDenied extends SelfAssignableRolePick {
  const SelfAssignableRolePickDenied(this.maxRoles);

  final int maxRoles;
}

SelfAssignableRolePick evaluateSelfAssignableRolePick({
  required List<String> sectionRoleIds,
  required int? maxRoles,
  required String roleId,
  required bool Function(String roleId) hasRole,
}) {
  final List<String> heldOthers = <String>[
    for (final String id in sectionRoleIds)
      if (id != roleId && hasRole(id)) id,
  ];
  if (maxRoles == 1) {
    return SelfAssignableRolePickAllowed(heldOthers);
  }
  if (maxRoles != null && !hasRole(roleId) && heldOthers.length >= maxRoles) {
    return SelfAssignableRolePickDenied(maxRoles);
  }
  return const SelfAssignableRolePickAllowed(<String>[]);
}

@immutable
class ResolvedSelfAssignableRole {
  const ResolvedSelfAssignableRole({
    required this.role,
    required this.description,
  });

  final MemberRole role;
  final String description;
}

@immutable
class ResolvedSelfAssignableRoleSection {
  const ResolvedSelfAssignableRoleSection({
    required this.section,
    required this.roles,
  });

  final SelfAssignableRoleSection section;
  final List<ResolvedSelfAssignableRole> roles;
}

List<ResolvedSelfAssignableRole> resolveSelfAssignableRoles({
  required String guildId,
  required Map<String, MemberRole> rolesById,
  required List<SelfAssignableRole> roles,
}) {
  return <ResolvedSelfAssignableRole>[
    for (final SelfAssignableRole entry in roles)
      if (rolesById[entry.id] case final MemberRole role
          when !role.isEveryoneRole(guildId))
        ResolvedSelfAssignableRole(role: role, description: entry.description),
  ];
}

List<ResolvedSelfAssignableRoleSection> resolveSelfAssignableRoleSections({
  required String guildId,
  required Map<String, MemberRole> rolesById,
  required List<SelfAssignableRoleSection> sections,
}) {
  return <ResolvedSelfAssignableRoleSection>[
    for (final SelfAssignableRoleSection section in sections)
      ResolvedSelfAssignableRoleSection(
        section: section,
        roles: resolveSelfAssignableRoles(
          guildId: guildId,
          rolesById: rolesById,
          roles: section.roles,
        ),
      ),
  ];
}

List<ResolvedSelfAssignableRoleSection> visibleSelfAssignableRoleSections({
  required List<ResolvedSelfAssignableRoleSection> sections,
  required Set<String> memberRoleIds,
  required SelfAssignableRoleContext context,
}) {
  return <ResolvedSelfAssignableRoleSection>[
        for (final ResolvedSelfAssignableRoleSection entry in sections)
          if (canUseSelfAssignableRoleSection(
            entry.section.requiredRoleIds,
            memberRoleIds,
          ))
            ResolvedSelfAssignableRoleSection(
              section: entry.section,
              roles: <ResolvedSelfAssignableRole>[
                for (final ResolvedSelfAssignableRole role in entry.roles)
                  if (selfAssignableRoleBlock(role.role, context) == null) role,
              ],
            ),
      ]
      .where(
        (ResolvedSelfAssignableRoleSection entry) => entry.roles.isNotEmpty,
      )
      .toList();
}

Set<String> selfAssignableRoleIds(List<SelfAssignableRoleSection> sections) =>
    <String>{
      for (final SelfAssignableRoleSection section in sections)
        for (final SelfAssignableRole role in section.roles) role.id,
    };
