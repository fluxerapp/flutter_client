import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/channel_permissions.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'self_can_stream_provider.g.dart';

@riverpod
bool selfCanStream(Ref ref) {
  final (String? guildId, String? channelId) = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) => (s.guildId, s.channelId),
    ),
  );
  if (guildId == null || channelId == null) {
    return true;
  }
  final int? bits = ref.watch(
    channelPermissionCacheProvider(
      watchAccountUserId(ref),
    ).select((ChannelPermissionCaches caches) => caches[channelId]),
  );
  final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
  return resolveSelfCanStream(
    isStage: stage != null,
    permissionBits: bits,
    stageSpeaker:
        stage != null &&
        ref.watch(stageSelfRoleProvider(stage.guildId, stage.channelId)) ==
            StageRole.speaker,
    stageVideoAllowed:
        stage == null ||
        ref.watch(stageVideoAllowedProvider(stage.guildId, stage.channelId)),
  );
}
