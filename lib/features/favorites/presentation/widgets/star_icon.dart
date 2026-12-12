import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class FavoriteStarIcon extends StatefulWidget {
  const FavoriteStarIcon({
    required this.favorited,
    this.popOnFavorite = true,
    this.size,
    this.color,
    super.key,
  });

  final bool favorited;
  final bool popOnFavorite;
  final double? size;
  final Color? color;

  @override
  State<FavoriteStarIcon> createState() => _FavoriteStarIconState();
}

class _FavoriteStarIconState extends State<FavoriteStarIcon>
    with SingleTickerProviderStateMixin {
  static const Duration _kPopDuration = Duration(milliseconds: 240);
  static const double _kPopStart = 0.7;
  static const double _kPopPeak = 1.15;
  static const double _kPopPeakAt = 0.6;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: _kPopDuration,
    value: 1,
  );

  late final Animation<double> _scale =
      TweenSequence<double>(<TweenSequenceItem<double>>[
        TweenSequenceItem<double>(
          tween: Tween<double>(
            begin: _kPopStart,
            end: _kPopPeak,
          ).chain(CurveTween(curve: Curves.easeOut)),
          weight: _kPopPeakAt,
        ),
        TweenSequenceItem<double>(
          tween: Tween<double>(
            begin: _kPopPeak,
            end: 1,
          ).chain(CurveTween(curve: Curves.easeOut)),
          weight: 1 - _kPopPeakAt,
        ),
      ]).animate(_controller);

  @override
  void didUpdateWidget(FavoriteStarIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.popOnFavorite &&
        widget.favorited &&
        !oldWidget.favorited &&
        context.motion.fast > const Duration(milliseconds: 1)) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: PhosphorIcon(
        widget.favorited ? PhosphorIconsFill.star : PhosphorIconsBold.star,
        size: widget.size,
        color: widget.color,
      ),
    );
  }
}
