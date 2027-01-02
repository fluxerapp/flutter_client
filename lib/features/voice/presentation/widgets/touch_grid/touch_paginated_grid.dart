import 'dart:math' as math;

import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_card_slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_tile_keys.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/pager.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_tile_stack.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_layout_resolver.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_tile.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_tile_rects.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/hangout_layout.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceTouchPaginatedGrid extends StatelessWidget {
  const VoiceTouchPaginatedGrid({
    required this.size,
    required this.tiles,
    required this.tilesPerPage,
    required this.compact,
    required this.tileKeys,
    required this.cardBuilder,
    super.key,
  });

  final Size size;
  final List<VoiceGridTile> tiles;
  final int tilesPerPage;
  final bool compact;
  final VoiceGridTileKeys tileKeys;
  final VoiceGridCardBuilder cardBuilder;

  @override
  Widget build(BuildContext context) {
    final List<List<VoiceGridTile>> pages = voiceGridPaginateTiles(
      tiles: tiles,
      tilesPerPage: math.max(1, tilesPerPage),
    );
    final Size pageSize = Size(
      size.width,
      math.max(0, size.height - VoiceTouchPager.kDotsHeight),
    );
    return VoiceTouchPager(
      pageCount: pages.length,
      pageBuilder: (BuildContext _, int index) => VoiceTouchTileStack(
        key: ValueKey<int>(index),
        size: pageSize,
        tiles: pages[index],
        rects: voiceGridTileRects(
          metrics: resolveVoiceGridPackedLayoutMetrics(
            tileCount: pages[index].length,
            containerWidth: pageSize.width,
            containerHeight: pageSize.height,
            compact: compact,
          ).metrics,
          tiles: pages[index],
        ),
        tileKeys: tileKeys,
        cardBuilder: cardBuilder,
      ),
    );
  }
}
