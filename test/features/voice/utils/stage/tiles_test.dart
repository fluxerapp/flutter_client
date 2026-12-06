import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/domain/stage_tile.dart';
import 'package:fluxer_app/features/voice/utils/stage/tiles.dart';
import 'package:fluxer_dart/gateway.dart';

StageSpeaker _speaker(int i, {bool video = false, bool stream = false}) =>
    StageSpeaker(
      userId: 'u$i',
      displayName: 'User $i',
      identity: 'conn-$i',
      voiceState: VoiceState(
        userId: 'u$i',
        channelId: 'c1',
        guildId: 'g1',
        connectionId: 'conn-$i',
        selfVideo: video,
        selfStream: stream,
      ),
    );

void main() {
  test('each speaker gets a tile, and a stream tile per screen share', () {
    final List<StageTile> tiles = buildStageTiles(<StageSpeaker>[
      _speaker(0),
      _speaker(1, video: true, stream: true),
    ]);
    expect(tiles.map((StageTile t) => t.key), <String>[
      'conn-0',
      'conn-1',
      'conn-1:stream',
    ]);
    expect(tiles[0].tileId, isNull);
    expect(tiles[1].tileId, 'conn-1|camera');
    expect(tiles[2].tileId, 'conn-1|screen');
    expect(stageTilesHaveMedia(tiles), isTrue);
    expect(stageTilesHaveMedia(tiles.take(1).toList()), isFalse);
  });

  test('the pinned tile is the focused one', () {
    final List<StageTile> tiles = buildStageTiles(<StageSpeaker>[
      _speaker(1, video: true, stream: true),
    ]);
    expect(isFocusedStageTile(tiles[0], 'conn-1|screen'), isFalse);
    expect(isFocusedStageTile(tiles[1], 'conn-1|screen'), isTrue);
    expect(isFocusedStageTile(tiles[1], null), isFalse);
  });

  test('a hidden own camera falls back to an avatar tile', () {
    final List<StageTile> tiles = buildStageTiles(<StageSpeaker>[
      _speaker(1, video: true),
    ], hiddenCameraUserId: 'u1');
    expect(tiles.single.tileId, isNull);
  });

  test('touch auto-focus prefers a watched stream, then another camera', () {
    final List<StageTile> tiles = buildStageTiles(<StageSpeaker>[
      _speaker(0, video: true),
      _speaker(1, video: true, stream: true),
      _speaker(2, stream: true),
    ]);
    expect(
      autoStageFocusTile(
        tiles,
        watchedTileIds: const <String>{},
        currentUserId: null,
      )?.key,
      'conn-1:stream',
    );
    expect(
      autoStageFocusTile(
        tiles,
        watchedTileIds: const <String>{'conn-2|screen'},
        currentUserId: null,
      )?.key,
      'conn-2:stream',
    );
    final List<StageTile> cameras = buildStageTiles(<StageSpeaker>[
      _speaker(0),
      _speaker(1, video: true),
      _speaker(2, video: true),
    ]);
    expect(
      autoStageFocusTile(
        cameras,
        watchedTileIds: const <String>{},
        currentUserId: 'u1',
      )?.key,
      'conn-2',
    );
    expect(
      autoStageFocusTile(
        cameras.take(1).toList(),
        watchedTileIds: const <String>{},
        currentUserId: null,
      ),
      isNull,
    );
  });
}
