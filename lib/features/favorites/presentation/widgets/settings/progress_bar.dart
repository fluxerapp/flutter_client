import 'package:fluxer_app/core/theme/fluxer_motion_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class FavoritesProgressBar extends StatefulWidget {
  const FavoritesProgressBar({
    required this.label,
    this.done = 0,
    this.total = 0,
    super.key,
  });

  final String label;
  final int done;
  final int total;

  @override
  State<FavoritesProgressBar> createState() => _FavoritesProgressBarState();
}

class _FavoritesProgressBarState extends State<FavoritesProgressBar>
    with SingleTickerProviderStateMixin {
  static const double _kHeight = 6;
  static const double _kSweepWidth = 0.25;
  static const double _kSweepOpacity = 0.7;
  static const Duration _kSweepDuration = Duration(milliseconds: 1400);

  late final AnimationController _sweep = AnimationController(
    vsync: this,
    duration: _kSweepDuration,
  );

  bool get _determinate => widget.total > 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncSweep();
  }

  @override
  void didUpdateWidget(FavoritesProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncSweep();
  }

  void _syncSweep() {
    final bool reduced =
        context.motion.slow <= FluxerMotionTheme.suppressedDuration;
    if (_determinate || reduced) {
      _sweep.stop();
    } else if (!_sweep.isAnimating) {
      _sweep.repeat();
    }
  }

  @override
  void dispose() {
    _sweep.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final Color fill = Theme.of(context).brightness == Brightness.light
        ? colors.brandPrimary
        : colors.brandPrimaryLight;
    final double fraction = _determinate
        ? (widget.done / widget.total).clamp(0, 1).toDouble()
        : 0;
    return Semantics(
      label: widget.label,
      value: _determinate ? '${(fraction * 100).round()}%' : null,
      child: ClipRRect(
        borderRadius: context.layout.radiusSm,
        child: SizedBox(
          height: _kHeight,
          child: ColoredBox(
            color: colors.backgroundModifierAccent,
            child: _determinate
                ? TweenAnimationBuilder<double>(
                    tween: Tween<double>(end: fraction),
                    duration: context.motion.slow,
                    builder: (BuildContext context, double value, Widget? _) =>
                        FractionallySizedBox(
                          alignment: AlignmentDirectional.centerStart,
                          widthFactor: value,
                          child: ColoredBox(color: fill),
                        ),
                  )
                : AnimatedBuilder(
                    animation: _sweep,
                    builder: (BuildContext context, Widget? _) {
                      final double t = Curves.easeInOut.transform(_sweep.value);
                      final double left = -_kSweepWidth + 4 * _kSweepWidth * t;
                      return FractionallySizedBox(
                        alignment: AlignmentDirectional(
                          2 * left / (1 - _kSweepWidth) - 1,
                          0,
                        ),
                        widthFactor: _kSweepWidth,
                        child: Opacity(
                          opacity: _kSweepOpacity,
                          child: ColoredBox(color: fill),
                        ),
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }
}
