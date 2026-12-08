import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_candidate.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_dismissal_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_dismissals_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/stage/listener_count.dart';
import 'package:fluxer_app/features/voice/utils/stage/live_card_pick.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_live_card_provider.g.dart';

@riverpod
bool stageLiveCardCanView(Ref ref, String channelId) {
  final Channel? channel = ref.watch(channelByIdProvider(channelId)).value;
  if (channel == null || !channel.type.isStage) {
    return false;
  }
  final int? bits = ref.watch(
    channelPermissionCacheProvider(
      watchAccountUserId(ref),
    ).select((ChannelPermissionCaches caches) => caches[channelId]),
  );
  return bits == null || hasPermission(bits, PermissionBits.viewChannel);
}

@riverpod
String? stageLiveCardConnected(Ref ref, String guildId) {
  final String? channelId = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) =>
          s.isInVoice && s.guildId == guildId ? s.channelId : null,
    ),
  );
  if (channelId == null ||
      !ref.watch(stageLiveCardCanViewProvider(channelId))) {
    return null;
  }
  return channelId;
}

@riverpod
StageLiveCardCandidate? stageLiveCard(Ref ref, String guildId) {
  if (!ref.watch(stageGuildEnabledProvider(guildId))) {
    return null;
  }
  final List<StageInstance> instances = ref.watch(
    stageLiveInstancesProvider(guildId),
  );
  if (instances.isEmpty) {
    return null;
  }
  final List<StageLiveCardCandidate> candidates = <StageLiveCardCandidate>[];
  final Set<String> visible = <String>{};
  for (final StageInstance instance in instances) {
    final Channel? channel = ref
        .watch(channelByIdProvider(instance.channelId))
        .value;
    if (channel == null || !channel.type.isStage) {
      continue;
    }
    if (ref.watch(stageLiveCardCanViewProvider(instance.channelId))) {
      visible.add(instance.channelId);
    }
    candidates.add((
      instance: instance,
      position: channel.position,
      counts: ref.watch(stageLiveCountsProvider(guildId, instance.channelId)),
    ));
  }
  final StageLiveCardDismissalState dismissals = ref.watch(
    stageLiveCardDismissalsProvider,
  );
  return pickStageLiveCard(
    candidates: candidates,
    connectedChannelId: ref.watch(stageLiveCardConnectedProvider(guildId)),
    isDismissed: dismissals.isDismissed,
    canView: visible.contains,
  );
}

@riverpod
int stageShownListenerCount(Ref ref, String guildId, String channelId) {
  final bool inStage = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) =>
          s.isInCall(channelId: channelId, guildId: guildId),
    ),
  );
  return resolveStageListenerCount(
    draft: ref.watch(stageStartDraftStateProvider),
    channelId: channelId,
    count: ref.watch(stageListenerCountProvider(channelId)),
    live: ref.watch(stageLiveProvider(channelId)),
    inStage: inStage,
    canModerate: ref.watch(
      stagePermissionsProvider(channelId).select((p) => p.canModerate),
    ),
    role: ref.watch(stageSelfRoleProvider(guildId, channelId)),
  );
}
