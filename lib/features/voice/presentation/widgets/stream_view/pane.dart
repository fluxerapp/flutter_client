import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStreamPane extends StatefulWidget {
  const VoiceStreamPane({
    required this.rect,
    required this.fromSide,
    this.child,
    super.key,
  });

  final Rect? rect;
  final bool fromSide;
  final Widget? child;

  @override
  State<VoiceStreamPane> createState() => _VoiceStreamPaneState();
}

class _VoiceStreamPaneState extends State<VoiceStreamPane>
    with SingleTickerProviderStateMixin {
  static const double _kTravel = 24;

  late final AnimationController _controller;
  late final CurvedAnimation _curve;
  Rect? _rect;
  Widget? _child;
  bool _fromSide = false;

  @override
  void initState() {
    super.initState();
    _rect = widget.rect;
    _child = widget.child;
    _fromSide = widget.fromSide;
    _controller = AnimationController(
      vsync: this,
      value: widget.child == null ? 0 : 1,
    )..addStatusListener(_onStatus);
    _curve = CurvedAnimation(parent: _controller, curve: Curves.linear);
  }

  @override
  void didUpdateWidget(VoiceStreamPane oldWidget) {
    super.didUpdateWidget(oldWidget);
    _controller.duration = context.motion.panel;
    _curve
      ..curve = context.motion.pushCurve
      ..reverseCurve = context.motion.curve.flipped;
    if (widget.child != null) {
      _rect = widget.rect;
      _child = widget.child;
      _fromSide = widget.fromSide;
      if (oldWidget.child == null) {
        _controller.forward();
      }
    } else if (oldWidget.child != null) {
      _controller.reverse();
    }
  }

  void _onStatus(AnimationStatus status) {
    if (status == AnimationStatus.dismissed && mounted) {
      setState(() => _child = null);
    }
  }

  @override
  void dispose() {
    _curve.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Rect? rect = _rect;
    final Widget? child = _child;
    if (rect == null || child == null) {
      return const SizedBox.expand();
    }
    final double side = Directionality.of(context) == TextDirection.rtl
        ? -_kTravel
        : _kTravel;
    final Offset travel = _fromSide
        ? Offset(side, 0)
        : const Offset(0, _kTravel);
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        Positioned.fromRect(
          rect: rect,
          child: IgnorePointer(
            ignoring: widget.child == null,
            child: FadeTransition(
              opacity: _curve,
              child: AnimatedBuilder(
                animation: _curve,
                builder: (BuildContext _, Widget? child) => Transform.translate(
                  offset: travel * (1 - _curve.value),
                  child: child,
                ),
                child: RepaintBoundary(child: child),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
