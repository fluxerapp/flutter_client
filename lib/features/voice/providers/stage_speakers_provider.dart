import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_speakers_provider.g.dart';

@riverpod
List<StageSpeaker> stageSpeakers(Ref ref, String guildId, String channelId) {
  final List<VoiceSidebarParticipant> participants = ref.watch(
    voiceChannelSidebarParticipantsProvider('$guildId|$channelId'),
  );
  return List<StageSpeaker>.unmodifiable(<StageSpeaker>[
    for (final VoiceSidebarParticipant p in participants)
      StageSpeaker(
        userId: p.userId,
        displayName: p.displayName,
        identity: voiceParticipantIdentity(p.primaryVoice, userId: p.userId),
        voiceState: p.primaryVoice,
        avatarUrl: p.avatarUrl,
        avatarColor: p.avatarColor,
        tileColor: p.tileColor,
      ),
  ]);
}
