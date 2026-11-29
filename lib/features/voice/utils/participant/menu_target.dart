import 'package:fluxer_app/features/voice/domain/participant_menu_surface.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';

class VoiceParticipantMenuTarget {
  const VoiceParticipantMenuTarget({
    required this.participant,
    required this.tileId,
    required this.channelId,
    required this.tileSource,
    this.guildId,
    this.surface = VoiceParticipantMenuSurface.callTile,
  });

  final VoiceChannelParticipantData participant;
  final String tileId;
  final String? guildId;
  final String channelId;
  final VoiceParticipantTileSource tileSource;
  final VoiceParticipantMenuSurface surface;

  bool get isScreenShareTile =>
      tileSource == VoiceParticipantTileSource.screenShare;
}
