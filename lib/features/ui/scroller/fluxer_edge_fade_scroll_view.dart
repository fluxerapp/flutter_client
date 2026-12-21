import 'package:fluxer_app/material_ui.dart';

class FluxerEdgeFadeScrollView extends StatefulWidget {
  const FluxerEdgeFadeScrollView({
    required this.controller,
    required this.child,
    this.axis = Axis.vertical,
    super.key,
  });

  static const double kFade = 24;

  final ScrollController controller;
  final Axis axis;
  final Widget child;

  @override
  State<FluxerEdgeFadeScrollView> createState() =>
      _FluxerEdgeFadeScrollViewState();
}

class _FluxerEdgeFadeScrollViewState extends State<FluxerEdgeFadeScrollView> {
  static const double _kThreshold = 1;

  final GlobalKey _scrollKey = GlobalKey();
  bool _fadeStart = false;
  bool _fadeEnd = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_sync);
  }

  @override
  void didUpdateWidget(FluxerEdgeFadeScrollView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_sync);
      widget.controller.addListener(_sync);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_sync);
    super.dispose();
  }

  void _sync() {
    if (!widget.controller.hasClients) {
      return;
    }
    final ScrollPosition position = widget.controller.position;
    if (!position.hasContentDimensions) {
      return;
    }
    final bool start = position.extentBefore > _kThreshold;
    final bool end = position.extentAfter > _kThreshold;
    if (start != _fadeStart || end != _fadeEnd) {
      setState(() {
        _fadeStart = start;
        _fadeEnd = end;
      });
    }
  }

  bool _onMetrics(ScrollMetricsNotification notification) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _sync();
      }
    });
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final bool vertical = widget.axis == Axis.vertical;
    final Widget scroller = NotificationListener<ScrollMetricsNotification>(
      key: _scrollKey,
      onNotification: _onMetrics,
      child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
        child: SingleChildScrollView(
          controller: widget.controller,
          scrollDirection: widget.axis,
          child: widget.child,
        ),
      ),
    );
    if (!_fadeStart && !_fadeEnd) {
      return scroller;
    }
    final TextDirection direction = Directionality.of(context);
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (Rect bounds) {
        final double fade =
            FluxerEdgeFadeScrollView.kFade /
            (vertical ? bounds.height : bounds.width);
        return LinearGradient(
          begin: vertical
              ? Alignment.topCenter
              : AlignmentDirectional.centerStart,
          end: vertical
              ? Alignment.bottomCenter
              : AlignmentDirectional.centerEnd,
          colors: const <Color>[
            Colors.transparent,
            Colors.black,
            Colors.black,
            Colors.transparent,
          ],
          stops: <double>[
            0,
            if (_fadeStart) fade else 0,
            if (_fadeEnd) 1 - fade else 1,
            1,
          ],
        ).createShader(bounds, textDirection: direction);
      },
      child: scroller,
    );
  }
}
