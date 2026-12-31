import 'package:fluxer_app/material_ui.dart';

class FluxerReveal extends StatefulWidget {
  const FluxerReveal({
    required this.child,
    this.alignment = Alignment.topCenter,
    super.key,
  });

  final Widget? child;
  final AlignmentGeometry alignment;

  @override
  State<FluxerReveal> createState() => _FluxerRevealState();
}

class _FluxerRevealState extends State<FluxerReveal>
    with SingleTickerProviderStateMixin {
  static const Duration _kEnter = Duration(milliseconds: 260);
  static const Duration _kLeave = Duration(milliseconds: 200);
  static const Curve _kCurve = Cubic(0.4, 0, 0.2, 1);
  static const Curve _kFade = Interval(0.4, 1);

  late final AnimationController _controller;
  late final CurvedAnimation _size;
  late final CurvedAnimation _opacity;
  Widget? _shown;

  @override
  void initState() {
    super.initState();
    _shown = widget.child;
    _controller = AnimationController(
      vsync: this,
      duration: _kEnter,
      reverseDuration: _kLeave,
      value: _shown == null ? 0 : 1,
    )..addStatusListener(_onStatus);
    _size = CurvedAnimation(parent: _controller, curve: _kCurve);
    _opacity = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
      reverseCurve: _kFade,
    );
  }

  @override
  void didUpdateWidget(FluxerReveal oldWidget) {
    super.didUpdateWidget(oldWidget);
    final Widget? child = widget.child;
    if (child != null) {
      _shown = child;
    }
    if ((child == null) == (oldWidget.child == null)) {
      return;
    }
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = child == null ? 0 : 1;
      _shown = child;
    } else if (child == null) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  void _onStatus(AnimationStatus status) {
    if (status.isDismissed && widget.child == null && _shown != null) {
      setState(() => _shown = null);
    }
  }

  @override
  void dispose() {
    _size.dispose();
    _opacity.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Widget? shown = _shown;
    if (shown == null) {
      return const SizedBox.shrink();
    }
    final bool leaving = widget.child == null;
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) => ClipRect(
        clipBehavior: _controller.isCompleted ? Clip.none : Clip.hardEdge,
        child: Align(
          alignment: widget.alignment,
          heightFactor: _size.value,
          child: child,
        ),
      ),
      child: FadeTransition(
        opacity: _opacity,
        child: ExcludeSemantics(
          excluding: leaving,
          child: ExcludeFocus(
            excluding: leaving,
            child: IgnorePointer(ignoring: leaving, child: shown),
          ),
        ),
      ),
    );
  }
}
