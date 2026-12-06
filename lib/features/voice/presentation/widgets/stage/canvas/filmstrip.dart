import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/domain/stage_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_card_slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/media_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_filmstrip.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_layout_config.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_tile.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageFilmstrip extends StatelessWidget {
  const VoiceStageFilmstrip({
    required this.guildId,
    required this.channelId,
    required this.tiles,
    required this.height,
    required this.edgePadding,
    required this.isModerator,
    super.key,
  });

  final String guildId;
  final String channelId;
  final List<StageTile> tiles;
  final double height;
  final double edgePadding;
  final bool Function(String userId) isModerator;

  @override
  Widget build(BuildContext context) {
    final Map<String, StageTile> byTileId = <String, StageTile>{
      for (final StageTile tile in tiles)
        if (tile.tileId case final String id) id: tile,
    };
    final Size size = Size(height * voiceGridTileAspectRatio, height);
    return VoiceTouchFilmstrip(
      axis: Axis.horizontal,
      crossAxisExtent: height,
      gridColumns: null,
      edgePadding: edgePadding,
      tiles: <VoiceGridTile>[
        for (final StageTile tile in byTileId.values)
          VoiceGridTile(
            data: VoiceChannelParticipantData(
              userId: tile.speaker.userId,
              voice: tile.speaker.voiceState,
            ),
            source: tile.stream
                ? VoiceParticipantTileSource.screenShare
                : VoiceParticipantTileSource.camera,
          ),
      ],
      cardBuilder: (VoiceGridTile grid, VoiceGridCardSlot _) {
        final StageTile tile = byTileId[grid.tileId]!;
        return VoiceStageMediaTile(
          guildId: guildId,
          channelId: channelId,
          tile: tile,
          size: size,
          focused: false,
          filmstrip: true,
          moderator: isModerator(tile.speaker.userId),
        );
      },
    );
  }
}
