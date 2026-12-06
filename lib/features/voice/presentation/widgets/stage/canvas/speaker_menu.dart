import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/participant_menu_surface.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_menu/participant_menu.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/participant/menu_target.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> showVoiceStageSpeakerMenu(
  BuildContext context,
  WidgetRef ref, {
  required String guildId,
  required String channelId,
  required StageSpeaker speaker,
  required Offset position,
}) {
  return showVoiceParticipantMenu(
    context,
    ref,
    target: VoiceParticipantMenuTarget(
      participant: VoiceChannelParticipantData(
        userId: speaker.userId,
        voice: speaker.voiceState,
      ),
      tileId: voiceParticipantTileId(
        voice: speaker.voiceState,
        userId: speaker.userId,
        source: VoiceParticipantTileSource.camera,
      ),
      guildId: guildId,
      channelId: channelId,
      tileSource: VoiceParticipantTileSource.camera,
      surface: VoiceParticipantMenuSurface.participantList,
    ),
    position: position,
  );
}
