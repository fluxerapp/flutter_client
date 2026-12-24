import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/permissions/channel_effective_permissions.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/voice/utils/stage/permissions.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'join_eligibility_provider.g.dart';

enum VoiceJoinBlockReason { timedOut, noPermission, unclaimed, userLimit }

class VoiceJoinEligibility {
  const VoiceJoinEligibility({required this.canJoin, this.blockReason});

  final bool canJoin;
  final VoiceJoinBlockReason? blockReason;
}

bool canJoinGuildVoiceChannelFromBits({
  required String guildId,
  required ChannelType channelType,
  required int? permissionBits,
}) {
  if (guildId.isEmpty) {
    return true;
  }
  if (!channelType.isVoiceLike) {
    return true;
  }
  if (permissionBits == null) {
    return true;
  }
  return hasPermission(permissionBits, PermissionBits.connect);
}

bool _bypassesStageCapacity(ChannelType channelType, int? permissionBits) {
  if (channelType != ChannelType.guildStageVoice || permissionBits == null) {
    return false;
  }
  return hasPermission(permissionBits, PermissionBits.moveMembers) ||
      isStageModerator(permissionBits);
}

int occupiedVoiceConnectionsForJoinLimit({
  required Iterable<VoiceState> voiceStates,
  required String? currentConnectionId,
}) {
  var count = 0;
  for (final VoiceState voiceState in voiceStates) {
    if (currentConnectionId != null &&
        voiceState.connectionId == currentConnectionId) {
      continue;
    }
    count += 1;
  }
  return count;
}

VoiceJoinEligibility resolveVoiceJoinEligibility({
  required bool channelExists,
  required String guildId,
  required ChannelType channelType,
  required bool isTimedOut,
  required int? connectPermissionBits,
  required bool isUnclaimed,
  required bool isGuildOwner,
  required int userLimit,
  required int occupiedConnectionCount,
  bool voiceEnabled = true,
}) {
  if (!voiceEnabled) {
    return const VoiceJoinEligibility(canJoin: false);
  }
  if (!channelExists) {
    return const VoiceJoinEligibility(canJoin: false);
  }
  final bool inGuild = guildId.isNotEmpty;
  if (inGuild && isTimedOut) {
    return const VoiceJoinEligibility(
      canJoin: false,
      blockReason: VoiceJoinBlockReason.timedOut,
    );
  }
  if (!canJoinGuildVoiceChannelFromBits(
    guildId: guildId,
    channelType: channelType,
    permissionBits: connectPermissionBits,
  )) {
    return const VoiceJoinEligibility(
      canJoin: false,
      blockReason: VoiceJoinBlockReason.noPermission,
    );
  }
  if (isUnclaimed) {
    if (inGuild) {
      if (!isGuildOwner) {
        return const VoiceJoinEligibility(
          canJoin: false,
          blockReason: VoiceJoinBlockReason.unclaimed,
        );
      }
    } else if (channelType == ChannelType.dm) {
      return const VoiceJoinEligibility(
        canJoin: false,
        blockReason: VoiceJoinBlockReason.unclaimed,
      );
    }
  }
  if (inGuild &&
      userLimit > 0 &&
      occupiedConnectionCount >= userLimit &&
      !_bypassesStageCapacity(channelType, connectPermissionBits)) {
    return const VoiceJoinEligibility(
      canJoin: false,
      blockReason: VoiceJoinBlockReason.userLimit,
    );
  }
  return const VoiceJoinEligibility(canJoin: true);
}

class _VoiceJoinChannelContext {
  const _VoiceJoinChannelContext({
    required this.channelType,
    required this.guildId,
    required this.userLimit,
  });

  final ChannelType channelType;
  final String guildId;
  final int userLimit;
}

Future<_VoiceJoinChannelContext?> _readVoiceJoinChannelContext(
  db.FluxerDatabase database,
  String channelId,
) async {
  final db.Channel? channelRow = await database.channelDao.getChannelById(
    channelId,
  );
  if (channelRow != null) {
    return _VoiceJoinChannelContext(
      channelType: ChannelType.fromWire(channelRow.type),
      guildId: channelRow.guildId,
      userLimit: channelRow.userLimit ?? 0,
    );
  }
  final db.DmChannel? dmRow = await database.dmChannelDao.getDmChannelById(
    channelId,
  );
  if (dmRow == null) {
    return null;
  }
  return _VoiceJoinChannelContext(
    channelType: ChannelType.fromWire(dmRow.type),
    guildId: '',
    userLimit: 0,
  );
}

VoiceJoinEligibility readCachedPrivateVoiceConnectPreflight(
  Ref ref,
  String channelId,
) {
  if (channelId.isEmpty) {
    return const VoiceJoinEligibility(canJoin: false);
  }
  final UserSettingsViewState settings = ref.read(
    userSettingsViewModelProvider,
  );
  if (!settings.isKnownUnclaimed) {
    return const VoiceJoinEligibility(canJoin: true);
  }
  final DmConversation? dm = findDmById(
    ref.read(dmViewModelProvider).conversations,
    channelId,
  );
  if (dm == null) {
    return const VoiceJoinEligibility(canJoin: true);
  }
  if (isDmChannelType(dm.type)) {
    return const VoiceJoinEligibility(
      canJoin: false,
      blockReason: VoiceJoinBlockReason.unclaimed,
    );
  }
  return const VoiceJoinEligibility(canJoin: true);
}

VoiceJoinEligibility readCachedVoiceJoinEligibility(
  Ref ref, {
  required String? guildId,
  required String channelId,
}) {
  if (channelId.isEmpty) {
    return const VoiceJoinEligibility(canJoin: false);
  }
  final bool voiceEnabled = ref
      .read(instanceRuntimeConfigProvider)
      .voiceEnabled;
  if (!voiceEnabled) {
    return const VoiceJoinEligibility(canJoin: false);
  }
  final bool isGuildVoiceJoin = guildId != null && guildId.isNotEmpty;
  if (!isGuildVoiceJoin) {
    return readCachedPrivateVoiceConnectPreflight(ref, channelId);
  }
  final Channel? channel = findChannelById(
    ref.read(channelListViewModelProvider),
    channelId,
  );
  if (channel == null) {
    return const VoiceJoinEligibility(canJoin: true);
  }
  final UserSettingsViewState settings = ref.read(
    userSettingsViewModelProvider,
  );
  final String userId = settings.userId;
  String? ownerId;
  for (final Guild guild in ref.read(guildListViewModelProvider).guilds) {
    if (guild.id == guildId) {
      ownerId = guild.ownerId;
      break;
    }
  }
  final int? connectPermissionBits = ref
      .read(channelPermissionCacheProvider(readAccountUserId(ref)).notifier)
      .getChannelBits(channelId);
  final String currentUserId = readAccountUserId(ref);
  final Map<String, VoiceState> voiceStatesMap = ref.read(
    voiceStatesMapProvider(currentUserId),
  );
  final List<VoiceState> voiceStates = <VoiceState>[
    for (final VoiceState vs in voiceStatesMap.values)
      if (vs.channelId == channelId &&
          vs.guildId == guildId &&
          vs.userId != currentUserId)
        vs,
  ];
  return resolveVoiceJoinEligibility(
    channelExists: true,
    guildId: guildId,
    channelType: channel.type,
    isTimedOut: false,
    connectPermissionBits: connectPermissionBits,
    isUnclaimed: settings.isKnownUnclaimed,
    isGuildOwner: userId.isNotEmpty && ownerId != null && userId == ownerId,
    userLimit: channel.userLimit ?? 0,
    occupiedConnectionCount: occupiedVoiceConnectionsForJoinLimit(
      voiceStates: voiceStates,
      currentConnectionId: null,
    ),
    voiceEnabled: voiceEnabled,
  );
}

@riverpod
Future<VoiceJoinEligibility> voiceJoinEligibility(
  Ref ref,
  String channelId,
) async {
  if (channelId.isEmpty) {
    return const VoiceJoinEligibility(canJoin: false);
  }
  final _VoiceJoinChannelContext? channelContext =
      await _readVoiceJoinChannelContext(
        ref.read(fluxerDatabaseProvider),
        channelId,
      );
  if (channelContext == null || !ref.mounted) {
    return const VoiceJoinEligibility(canJoin: false);
  }
  final String guildId = channelContext.guildId;
  final UserSettingsViewState settings = ref.watch(
    userSettingsViewModelProvider,
  );
  final String userId = settings.userId;
  ref
    ..watch(channelPermissionCacheProvider(readAccountUserId(ref)))
    ..watch(guildListViewModelProvider)
    ..watch(currentUserMemberIdentityProvider(guildId))
    ..watch(guildRolePermissionsIdentityProvider(guildId))
    ..watch(
      instanceRuntimeConfigProvider.select((config) => config.voiceEnabled),
    );
  if (guildId.isNotEmpty && userId.isNotEmpty) {
    ref.watch(memberRowByGuildProvider((userId, guildId)));
  }
  if (guildId.isEmpty) {
    ref.watch(voiceStatesInPrivateChannelProvider(channelId));
  } else {
    ref.watch(voiceStatesInChannelProvider(guildId, channelId));
  }
  return await readVoiceJoinEligibility(ref, channelId);
}

Future<VoiceJoinEligibility> readVoiceJoinEligibility(
  Ref ref,
  String channelId,
) async {
  if (channelId.isEmpty) {
    return const VoiceJoinEligibility(canJoin: false);
  }
  final db.FluxerDatabase database = ref.read(fluxerDatabaseProvider);
  final _VoiceJoinChannelContext? channelContext =
      await _readVoiceJoinChannelContext(database, channelId);
  if (channelContext == null || !ref.mounted) {
    return const VoiceJoinEligibility(canJoin: false);
  }
  final ChannelType channelType = channelContext.channelType;
  final String guildId = channelContext.guildId;
  final UserSettingsViewState settings = ref.read(
    userSettingsViewModelProvider,
  );
  final String userId = settings.userId;
  DateTime? timeoutUntil;
  if (guildId.isNotEmpty && userId.isNotEmpty) {
    final db.Member? member = await database.memberDao.getMemberByUserId(
      userId,
      guildId,
    );
    timeoutUntil = member?.communicationDisabledUntil;
    if (!ref.mounted) {
      return const VoiceJoinEligibility(canJoin: false);
    }
  }
  String? ownerId;
  if (guildId.isNotEmpty) {
    for (final Guild guild in ref.read(guildListViewModelProvider).guilds) {
      if (guild.id == guildId) {
        ownerId = guild.ownerId;
        break;
      }
    }
  }
  ChannelPermissionBitsOutcome? connectOutcome;
  if (guildId.isNotEmpty) {
    connectOutcome = await computeChannelLocalGuildChannelPermissionBitsOutcome(
      ref: ref,
      channelId: channelId,
    );
    if (!ref.mounted) {
      return const VoiceJoinEligibility(canJoin: true);
    }
  }
  final String currentUserId = readAccountUserId(ref);
  final Map<String, VoiceState> voiceStatesMap = ref.read(
    voiceStatesMapProvider(currentUserId),
  );
  final List<VoiceState> voiceStates = <VoiceState>[
    for (final VoiceState vs in voiceStatesMap.values)
      if (vs.channelId == channelId &&
          vs.userId != currentUserId &&
          (guildId.isEmpty
              ? vs.guildId == null || vs.guildId!.isEmpty
              : vs.guildId == guildId))
        vs,
  ];
  return resolveVoiceJoinEligibility(
    channelExists: true,
    guildId: guildId,
    channelType: channelType,
    isTimedOut: timeoutUntil != null && timeoutUntil.isAfter(DateTime.now()),
    connectPermissionBits: connectOutcome == null
        ? null
        : (connectOutcome.shouldCache ? connectOutcome.value : null),
    isUnclaimed: settings.isKnownUnclaimed,
    isGuildOwner: userId.isNotEmpty && ownerId != null && userId == ownerId,
    userLimit: channelContext.userLimit,
    occupiedConnectionCount: occupiedVoiceConnectionsForJoinLimit(
      voiceStates: voiceStates,
      currentConnectionId: null,
    ),
    voiceEnabled: ref.read(instanceRuntimeConfigProvider).voiceEnabled,
  );
}
