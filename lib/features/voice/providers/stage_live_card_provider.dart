import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_candidate.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_dismissals_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/stage/live_card_pick.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_live_card_provider.g.dart';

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
  final ChannelPermissionCaches permissions = ref.watch(
    channelPermissionCacheProvider(watchAccountUserId(ref)),
  );
  final List<StageLiveCardCandidate> candidates = <StageLiveCardCandidate>[];
  for (final StageInstance instance in instances) {
    final Channel? channel = ref
        .watch(channelByIdProvider(instance.channelId))
        .value;
    if (channel == null || !channel.type.isStage) {
      continue;
    }
    candidates.add((
      instance: instance,
      position: channel.position,
      counts: ref.watch(stageLiveCountsProvider(guildId, instance.channelId)),
    ));
  }
  return pickStageLiveCard(
    candidates: candidates,
    connectedChannelId: ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.isInVoice ? s.channelId : null,
      ),
    ),
    dismissedInstanceIds: ref.watch(stageLiveCardDismissalsProvider).toSet(),
    canView: (String channelId) {
      final int? bits = permissions[channelId];
      return bits == null || hasPermission(bits, Permission.viewChannel);
    },
  );
}
