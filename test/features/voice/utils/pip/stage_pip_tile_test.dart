import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/pip/stage_pip_tile.dart';

void main() {
  test('stage pip tile ids round trip and never parse as participants', () {
    final String tileId = voiceStagePipTileId('c1');
    expect(voiceStagePipChannelId(tileId), 'c1');
    expect(parseVoiceParticipantTileId(tileId), isNull);
    expect(voiceStagePipChannelId('conn-1|camera'), isNull);
  });
}
