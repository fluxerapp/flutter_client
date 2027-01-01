import 'package:flutter/rendering.dart';
import 'package:fluxer_app/features/soundboard/utils/grid_layout.dart';
import 'package:fluxer_app/material_ui.dart';

typedef SoundGridTitleBuilder =
    Widget Function(BuildContext context, String? guildId);
typedef SoundGridCellBuilder =
    Widget Function(BuildContext context, SoundGridRow row, int column);

class SoundGrid extends StatelessWidget {
  const SoundGrid({
    required this.layout,
    required this.metrics,
    required this.titleBuilder,
    required this.cellBuilder,
    required this.controller,
    this.padding = EdgeInsets.zero,
    this.shrinkWrap = false,
    this.keyboardDismissBehavior,
    super.key,
  });

  final SoundGridLayout layout;
  final SoundGridMetrics metrics;
  final SoundGridTitleBuilder titleBuilder;
  final SoundGridCellBuilder cellBuilder;
  final ScrollController controller;
  final EdgeInsetsGeometry padding;
  final bool shrinkWrap;
  final ScrollViewKeyboardDismissBehavior? keyboardDismissBehavior;

  @override
  Widget build(BuildContext context) => ListView.custom(
    controller: controller,
    padding: padding,
    shrinkWrap: shrinkWrap,
    keyboardDismissBehavior: keyboardDismissBehavior,
    itemExtentBuilder: (int index, SliverLayoutDimensions dimensions) =>
        index < layout.items.length ? layout.items[index].extent : null,
    childrenDelegate: _SoundGridDelegate(
      extent: layout.extent,
      childCount: layout.items.length,
      (BuildContext context, int index) => switch (layout.items[index]) {
        final SoundGridTitle title => Padding(
          padding: EdgeInsets.only(bottom: metrics.titleGap),
          child: Align(
            alignment: AlignmentDirectional.bottomStart,
            child: SizedBox(
              height: metrics.titleHeight,
              child: titleBuilder(context, title.guildId),
            ),
          ),
        ),
        final SoundGridRow row => Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            height: metrics.rowHeight,
            child: Row(
              spacing: metrics.gap,
              children: <Widget>[
                for (int column = 0; column < metrics.columns; column++)
                  Expanded(
                    child: column < row.entries.length
                        ? cellBuilder(context, row, column)
                        : const SizedBox.shrink(),
                  ),
              ],
            ),
          ),
        ),
      },
    ),
  );
}

class _SoundGridDelegate extends SliverChildBuilderDelegate {
  const _SoundGridDelegate(
    super.builder, {
    required this.extent,
    required super.childCount,
  });

  final double extent;

  @override
  double estimateMaxScrollOffset(
    int firstIndex,
    int lastIndex,
    double leadingScrollOffset,
    double trailingScrollOffset,
  ) => extent;
}
