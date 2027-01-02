import 'dart:math' as math;

import 'package:fluxer_app/features/voice/domain/stream_participants_shape.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_card_slot.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_tile.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/participants_grid.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStreamParticipantsPane extends StatelessWidget {
  const VoiceStreamParticipantsPane({
    required this.area,
    required this.tiles,
    required this.cardBuilder,
    this.inColumn = false,
    super.key,
  });

  final Size area;
  final List<VoiceGridTile> tiles;
  final VoiceGridCardBuilder cardBuilder;
  final bool inColumn;

  static const ScrollCacheExtent _kCacheExtent = ScrollCacheExtent.pixels(0);

  @override
  Widget build(BuildContext context) {
    final StreamParticipantsGrid grid = resolveStreamParticipantsGrid(
      area: area,
      count: tiles.length,
      column: inColumn,
    );
    Widget card(BuildContext _, int index) => RepaintBoundary(
      key: ValueKey<String>(tiles[index].tileId),
      child: cardBuilder(
        tiles[index],
        VoiceGridCardSlot.filmstrip(size: grid.cell),
      ),
    );
    if (grid.shape == StreamParticipantsShape.grid) {
      final int rows = (tiles.length / grid.columns).ceil();
      final double height =
          rows * grid.cell.height + (rows - 1) * StreamParticipantsGrid.kGap;
      final double side =
          (area.width -
              grid.columns * grid.cell.width -
              (grid.columns - 1) * StreamParticipantsGrid.kGap) /
          2;
      return GridView.builder(
        primary: false,
        scrollCacheExtent: _kCacheExtent,
        addAutomaticKeepAlives: false,
        addRepaintBoundaries: false,
        padding: EdgeInsets.symmetric(horizontal: math.max(0, side)),
        physics: height <= area.height + 1
            ? const NeverScrollableScrollPhysics()
            : const ClampingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: grid.columns,
          crossAxisSpacing: StreamParticipantsGrid.kGap,
          mainAxisSpacing: StreamParticipantsGrid.kGap,
          mainAxisExtent: grid.cell.height,
        ),
        itemCount: tiles.length,
        itemBuilder: card,
      );
    }
    final bool sideways = grid.shape == StreamParticipantsShape.strip;
    return Align(
      alignment: AlignmentDirectional.topStart,
      child: SizedBox(
        height: sideways ? grid.cell.height : null,
        child: ListView.separated(
          primary: false,
          scrollCacheExtent: _kCacheExtent,
          addAutomaticKeepAlives: false,
          addRepaintBoundaries: false,
          scrollDirection: sideways ? Axis.horizontal : Axis.vertical,
          padding: EdgeInsets.only(
            bottom: sideways ? 0 : MediaQuery.viewPaddingOf(context).bottom,
          ),
          itemCount: tiles.length,
          separatorBuilder: (_, _) =>
              const SizedBox.square(dimension: StreamParticipantsGrid.kGap),
          itemBuilder: (BuildContext context, int index) =>
              SizedBox.fromSize(size: grid.cell, child: card(context, index)),
        ),
      ),
    );
  }
}
