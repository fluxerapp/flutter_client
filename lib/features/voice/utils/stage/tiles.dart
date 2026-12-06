import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/domain/stage_tile.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';

List<StageTile> buildStageTiles(
  List<StageSpeaker> speakers, {
  String? hiddenCameraUserId,
}) {
  final Set<String> seen = <String>{};
  final List<StageTile> tiles = <StageTile>[];
  for (final StageSpeaker speaker in speakers) {
    if (!seen.add(speaker.identity)) {
      continue;
    }
    tiles.add((
      key: speaker.identity,
      speaker: speaker,
      tileId:
          speaker.voiceState.selfVideo && speaker.userId != hiddenCameraUserId
          ? voiceParticipantTileId(
              voice: speaker.voiceState,
              userId: speaker.userId,
              source: VoiceParticipantTileSource.camera,
            )
          : null,
      stream: false,
    ));
    if (speaker.voiceState.selfStream) {
      tiles.add((
        key: '${speaker.identity}:stream',
        speaker: speaker,
        tileId: voiceParticipantTileId(
          voice: speaker.voiceState,
          userId: speaker.userId,
          source: VoiceParticipantTileSource.screenShare,
        ),
        stream: true,
      ));
    }
  }
  return tiles;
}

bool isFocusedStageTile(StageTile tile, String? pinnedTileId) {
  final String? tileId = tile.tileId;
  if (tileId == null || pinnedTileId == null) {
    return false;
  }
  return tileId == pinnedTileId;
}

bool stageTilesHaveMedia(List<StageTile> tiles) =>
    tiles.any((StageTile tile) => tile.tileId != null);

StageTile? autoStageFocusTile(
  List<StageTile> tiles, {
  required Set<String> watchedTileIds,
  required String? currentUserId,
}) {
  final List<StageTile> media = <StageTile>[
    for (final StageTile tile in tiles)
      if (tile.tileId != null) tile,
  ];
  final Iterable<StageTile> streams = media.where((StageTile t) => t.stream);
  return streams
          .where((StageTile t) => watchedTileIds.contains(t.tileId))
          .firstOrNull ??
      streams.firstOrNull ??
      media
          .where((StageTile t) => t.speaker.userId != currentUserId)
          .firstOrNull ??
      media.firstOrNull;
}
