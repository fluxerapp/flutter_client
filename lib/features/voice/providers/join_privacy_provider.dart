import 'package:fluxer_app/features/voice/domain/join_privacy.dart';
import 'package:fluxer_app/features/voice/providers/channel_e2ee_status_provider.dart';
import 'package:fluxer_app/features/voice/providers/p2p_mode_provider.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/e2ee_status.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/p2p_mode.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'join_privacy_provider.g.dart';

@riverpod
JoinPrivacy joinPrivacy(Ref ref, String guildId, String channelId) {
  final VoiceChannelMode mode = ref.watch(
    voiceChannelModeForProvider(guildId: guildId, channelId: channelId),
  );
  if (mode == VoiceChannelMode.p2p) {
    return JoinPrivacy.direct;
  }
  final ChannelE2eeStatus status = ref.watch(
    voiceChannelE2eeStatusProvider(
      guildId: guildId,
      channelId: channelId,
      emptyChannelStatus: ChannelE2eeStatus.encrypted,
    ),
  );
  return switch (status) {
    ChannelE2eeStatus.none => JoinPrivacy.none,
    ChannelE2eeStatus.encrypted => JoinPrivacy.encrypted,
    ChannelE2eeStatus.broken => JoinPrivacy.broken,
  };
}
