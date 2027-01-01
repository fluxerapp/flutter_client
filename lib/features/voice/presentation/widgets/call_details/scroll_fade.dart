import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

class CallDetailsScrollFade extends StatefulWidget {
  const CallDetailsScrollFade({required this.child, super.key});

  final Widget child;

  @override
  State<CallDetailsScrollFade> createState() => _CallDetailsScrollFadeState();
}

class _CallDetailsScrollFadeState extends State<CallDetailsScrollFade> {
  static const double _kHeight = 24;
  static const double _kTolerance = 1;

  bool _hasMore = false;

  bool _update(ScrollMetrics metrics) {
    final bool hasMore = metrics.extentAfter > _kTolerance;
    if (hasMore != _hasMore) {
      setState(() => _hasMore = hasMore);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    if (FluxerBottomSheet.isInSheet(context)) {
      return widget.child;
    }
    final Color surface = fluxerFloatingSurfaceBackground(context);
    return Stack(
      fit: StackFit.passthrough,
      children: <Widget>[
        NotificationListener<ScrollMetricsNotification>(
          onNotification: (ScrollMetricsNotification notification) =>
              _update(notification.metrics),
          child: NotificationListener<ScrollUpdateNotification>(
            onNotification: (ScrollUpdateNotification notification) =>
                _update(notification.metrics),
            child: widget.child,
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: _kHeight,
          child: IgnorePointer(
            child: AnimatedOpacity(
              opacity: _hasMore ? 1 : 0,
              duration: context.motion.fast,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: <Color>[surface.withValues(alpha: 0), surface],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
