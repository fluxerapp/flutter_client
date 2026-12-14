import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/grid.dart';
import 'package:fluxer_app/material_ui.dart';

class FavoritesGridSkeleton extends StatelessWidget {
  const FavoritesGridSkeleton({required this.touch, super.key});

  static const List<double> _kAspects = <double>[
    1,
    0.75,
    1.3,
    0.6,
    1.1,
    0.85,
    1.4,
    0.7,
    1,
    1.2,
    0.8,
    0.65,
  ];

  final bool touch;

  @override
  Widget build(BuildContext context) {
    final Color color = Color.alphaBlend(
      context.colors.textPrimary.withValues(alpha: 0.06),
      context.colors.backgroundSecondary,
    );
    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double width = constraints.maxWidth;
          final int columns = FavoritesGridLayout.columnsFor(
            width,
            touch: touch,
          );
          final double lane = FavoritesGridLayout.laneWidth(width, columns);
          final List<double> heights = List<double>.filled(
            columns,
            FavoritesGridLayout.padding,
          );
          final List<Widget> tiles = <Widget>[];
          for (final double aspect in _kAspects) {
            int column = 0;
            for (int candidate = 1; candidate < columns; candidate++) {
              if (heights[candidate] < heights[column]) {
                column = candidate;
              }
            }
            final double height = lane * aspect;
            tiles.add(
              Positioned(
                left:
                    FavoritesGridLayout.padding +
                    column * (lane + FavoritesGridLayout.gap),
                top: heights[column],
                width: lane,
                height: height,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: context.layout.radiusMd,
                  ),
                ),
              ),
            );
            heights[column] += height + FavoritesGridLayout.gap;
          }
          return ClipRect(child: Stack(children: tiles));
        },
      ),
    );
  }
}
