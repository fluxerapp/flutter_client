import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_counts.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_app/features/voice/utils/stage/video_limit.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_live_counts_provider.g.dart';

@riverpod
int stageSpeakerCount(Ref ref, String guildId, String channelId) {
  final List<VoiceState> states = ref.watch(
    voiceStatesInChannelProvider(guildId, channelId),
  );
  return <String>{
    for (final VoiceState state in states)
      if (isStageSpeakerState(state)) state.userId,
  }.length;
}

@riverpod
int stageListenerCount(Ref ref, String channelId) {
  final StageAudienceList? list = ref.watch(
    stageAudienceListProvider(channelId),
  );
  if (list != null && list.loaded) {
    return list.count;
  }
  return ref.watch(stageCountsProvider(channelId)).listenerCount;
}

@riverpod
StageLiveCounts stageLiveCounts(Ref ref, String guildId, String channelId) => (
  speakers: ref.watch(stageSpeakerCountProvider(guildId, channelId)),
  listeners: ref.watch(stageListenerCountProvider(channelId)),
);

@riverpod
bool stageVideoAllowed(Ref ref, String guildId, String channelId) {
  final StageLiveCounts counts = ref.watch(
    stageLiveCountsProvider(guildId, channelId),
  );
  return resolveStageVideoAllowed(
    videoEnabled: ref.watch(stageCountsProvider(channelId)).videoEnabled,
    speakers: counts.speakers,
    listeners: counts.listeners,
    maxVideoUsers: ref.watch(stageMaxVideoUsersProvider(guildId)),
  );
}

@riverpod
bool stageSessionMediaBlocked(Ref ref) {
  final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
  if (stage == null) {
    return false;
  }
  if (ref.watch(stageSelfRoleProvider(stage.guildId, stage.channelId)) !=
      StageRole.speaker) {
    return true;
  }
  return !ref.watch(stagePermissionsProvider(stage.channelId)).canStream ||
      !ref.watch(stageVideoAllowedProvider(stage.guildId, stage.channelId));
}
