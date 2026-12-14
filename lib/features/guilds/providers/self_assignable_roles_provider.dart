import 'package:flutter/foundation.dart' show immutable, listEquals;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/experiments/experiments_provider.dart';
import 'package:fluxer_app/core/permissions/channel_permission_resolver.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/guilds/data/self_assignable_role_repository.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_rules.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/guilds/providers/permissions_provider.dart';
import 'package:fluxer_app/features/guilds/utils/guild_features.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/members/providers/guild_roles_provider.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/settings/domain/guild/roles/role_hierarchy.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'self_assignable_roles_provider.g.dart';

typedef RoleOverwriteAllow = ({String roleId, int allow});

@riverpod
SelfAssignableRoleRepository selfAssignableRoleRepository(Ref ref) {
  return SelfAssignableRoleRepository(
    ref.watch(fluxerClientProvider),
    ref.watch(fluxerDatabaseProvider),
  );
}

@riverpod
bool selfAssignableRolesRolloutActive(Ref ref, String guildId) {
  final SelfAssignableRolesAssignmentResponse? assignment = ref.watch(
    experimentsProvider.select(
      (ExperimentAssignmentsResponseAssignments? assignments) =>
          assignments?.selfAssignableRoles,
    ),
  );
  if (assignment == null || !assignment.experimentEnabled) {
    return false;
  }
  if (assignment.enabled) {
    return true;
  }
  final Guild? guild = ref.watch(guildStreamByIdProvider(guildId)).value;
  return guild != null &&
      hasGuildFeature(guild.features, GuildFeatures.selfAssignableRoles);
}

@riverpod
Stream<List<RoleOverwriteAllow>> guildRoleOverwriteAllows(
  Ref ref,
  String guildId,
) {
  return ref
      .watch(fluxerDatabaseProvider)
      .channelDao
      .watchChannels(guildId)
      .map(
        (List<db.Channel> channels) => <RoleOverwriteAllow>[
          for (final db.Channel channel in channels)
            for (final ChannelOverwriteEntry entry
                in parseChannelPermissionOverwritesJson(
                  channel.permissionOverwritesJson,
                ))
              if (entry.isRoleType)
                (roleId: entry.id, allow: entry.allow.toInt()),
        ],
      )
      .distinct(listEquals);
}

bool canManageSelfAssignableRolesWith(int permissions) =>
    hasPermission(permissions, PermissionBits.administrator) ||
    (hasPermission(permissions, PermissionBits.manageGuild) &&
        hasPermission(permissions, PermissionBits.manageRoles));

@immutable
class SelfAssignableRolesState {
  SelfAssignableRolesState({
    required this.guild,
    required this.rolesById,
    required this.memberRoleIds,
    required this.canManage,
    required this.canEdit,
    required this.isOwner,
    required this.permissions,
    required List<RoleOverwriteAllow> roleOverwrites,
  }) : context = buildSelfAssignableRoleContext(
         roles: rolesById.values,
         everyoneRoleId: guild.id,
         roleOverwrites: roleOverwrites,
       );

  final Guild guild;
  final Map<String, MemberRole> rolesById;
  final Set<String> memberRoleIds;
  final bool canManage;
  final bool canEdit;
  final bool isOwner;
  final int permissions;
  final SelfAssignableRoleContext context;

  late final MemberRole? highestRole = resolveCurrentUserHighestRole(
    guildId: guild.id,
    currentUserRoleIds: memberRoleIds,
    rolesById: rolesById,
  );

  bool canManageRole(MemberRole role) => !isGuildRoleLocked(
    role: role,
    guildId: guild.id,
    isGuildOwner: isOwner,
    canManageRoles:
        hasPermission(permissions, PermissionBits.administrator) ||
        hasPermission(permissions, PermissionBits.manageRoles),
    currentUserHighestRole: highestRole,
  );

  List<MemberRole> get assignableRoles => sortRolesByPosition(<MemberRole>[
    for (final MemberRole role in rolesById.values)
      if (!role.isEveryoneRole(guild.id)) role,
  ]);

  late final List<ResolvedSelfAssignableRoleSection> sections =
      resolveSelfAssignableRoleSections(
        guildId: guild.id,
        rolesById: rolesById,
        sections: guild.selfAssignableRoleSections,
      );

  late final List<ResolvedSelfAssignableRoleSection> visibleSections =
      visibleSelfAssignableRoleSections(
        sections: sections,
        memberRoleIds: memberRoleIds,
        context: context,
      );

  bool get offered =>
      hasGuildFeature(guild.features, GuildFeatures.selfAssignableRolesEnabled);

  bool get entryVisible => offered && (canEdit || visibleSections.isNotEmpty);

  List<ResolvedSelfAssignableRoleSection> get shownSections =>
      canEdit ? sections : visibleSections;

  bool isRoleSelfAssignable(String roleId) =>
      offered &&
      selfAssignableRoleIds(guild.selfAssignableRoleSections).contains(roleId);

  SelfAssignableRoleBlock? blockFor(MemberRole role) =>
      selfAssignableRoleBlock(role, context);
}

@riverpod
SelfAssignableRolesState? selfAssignableRoles(Ref ref, String guildId) {
  if (guildId.isEmpty) {
    return null;
  }
  final Guild? guild = ref.watch(guildStreamByIdProvider(guildId)).value;
  if (guild == null) {
    return null;
  }
  final Map<String, db.Role> roleRows =
      ref.watch(guildRolesByIdProvider(guildId)).value ??
      const <String, db.Role>{};
  final List<RoleOverwriteAllow> overwrites =
      ref.watch(guildRoleOverwriteAllowsProvider(guildId)).value ??
      const <RoleOverwriteAllow>[];
  final String? roleIdsJson = ref
      .watch(currentUserMemberIdentityProvider(guildId))
      .value
      ?.roleIdsJson;
  final String? accountUserId = accountUserIdOrNull(ref, watch: true);
  final bool isOwner = accountUserId != null && guild.ownerId == accountUserId;
  final int permissions = accountUserId == null
      ? 0
      : ref.watch(
          guildPermissionsProvider(
            accountUserId,
          ).select((Map<String, int> permissions) => permissions[guildId] ?? 0),
        );
  final bool canManage =
      isOwner || canManageSelfAssignableRolesWith(permissions);
  return SelfAssignableRolesState(
    guild: guild,
    rolesById: <String, MemberRole>{
      for (final MapEntry<String, db.Role> entry in roleRows.entries)
        entry.key: MemberRole.fromRow(entry.value),
    },
    memberRoleIds: parseCurrentUserRoleIds(roleIdsJson),
    canManage: canManage,
    canEdit:
        canManage &&
        ref.watch(selfAssignableRolesRolloutActiveProvider(guildId)),
    isOwner: isOwner,
    permissions: permissions,
    roleOverwrites: overwrites,
  );
}

@riverpod
bool selfAssignableRolesEntryVisible(Ref ref, String guildId) {
  return ref.watch(
    selfAssignableRolesProvider(
      guildId,
    ).select((SelfAssignableRolesState? state) => state?.entryVisible ?? false),
  );
}
