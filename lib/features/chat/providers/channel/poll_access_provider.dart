import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/experiments/experiments_provider.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/anonymous_poll_access.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/guilds/utils/guild_features.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'poll_access_provider.g.dart';

const Set<ChannelType> _kPollGuildChannelTypes = <ChannelType>{
  ChannelType.guildText,
  ChannelType.guildVoice,
  ChannelType.guildAnnouncement,
  ChannelType.announcementThread,
  ChannelType.publicThread,
  ChannelType.privateThread,
};

@riverpod
bool pollsActive(Ref ref, String? guildId) {
  final PollsAssignmentResponse? assignment = ref.watch(
    experimentsProvider.select(
      (ExperimentAssignmentsResponseAssignments? assignments) =>
          assignments?.polls,
    ),
  );
  if (assignment == null || !assignment.experimentEnabled) {
    return false;
  }
  if (assignment.enabled) {
    return true;
  }
  if (guildId == null || guildId.isEmpty) {
    return false;
  }
  final Guild? guild = ref.watch(guildStreamByIdProvider(guildId)).value;
  return guild != null && hasGuildFeature(guild.features, GuildFeatures.polls);
}

@riverpod
bool canCreatePoll(Ref ref, String channelId) {
  if (channelId.isEmpty) {
    return false;
  }
  final DmConversation? dm = _watchDm(ref, channelId);
  if (dm != null) {
    return !dm.isPersonalNotes &&
        !isSystemDmConversation(dm) &&
        ref.watch(pollsActiveProvider(null));
  }
  final Channel? channel = ref.watch(channelByIdProvider(channelId)).value;
  if (channel == null ||
      channel.guildId.isEmpty ||
      !_kPollGuildChannelTypes.contains(channel.type)) {
    return false;
  }
  final int? bits = _watchBits(ref, channelId);
  return bits != null &&
      hasPermission(bits, PermissionBits.sendPolls) &&
      ref.watch(pollsActiveProvider(channel.guildId));
}

@riverpod
bool canPollBeAnonymous(Ref ref, String channelId) {
  final DmConversation? dm = _watchDm(ref, channelId);
  return dm == null || isDmGroupType(dm.type);
}

@riverpod
AnonymousPollAccess anonymousPollAccess(Ref ref, String channelId) {
  final int? bits = _watchBits(ref, channelId);
  if (bits != null) {
    return hasPermission(
          bits,
          PermissionBits.manageMessages |
              PermissionBits.seeVotesOnAnonymousPolls,
        )
        ? AnonymousPollAccess.granted
        : AnonymousPollAccess.moderatorsOnly;
  }
  if (_watchDm(ref, channelId) != null) {
    return AnonymousPollAccess.nobody;
  }
  final String guildId =
      ref.watch(channelByIdProvider(channelId)).value?.guildId ?? '';
  return guildId.isEmpty
      ? AnonymousPollAccess.nobody
      : AnonymousPollAccess.moderatorsOnly;
}

int? _watchBits(Ref ref, String channelId) => ref.watch(
  channelPermissionCacheProvider(
    watchAccountUserId(ref),
  ).select((ChannelPermissionCaches caches) => caches.effective[channelId]),
);

DmConversation? _watchDm(Ref ref, String channelId) => ref.watch(
  dmViewModelProvider.select(
    (DmViewState state) => findDmById(state.conversations, channelId),
  ),
);
