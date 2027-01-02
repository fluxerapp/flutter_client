import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStreamGlide extends StatefulWidget {
  const VoiceStreamGlide({
    required this.anchor,
    required this.space,
    required this.child,
    super.key,
  });

  final Offset anchor;
  final Size space;
  final Widget child;

  @override
  State<VoiceStreamGlide> createState() => _VoiceStreamGlideState();
}

class _VoiceStreamGlideState extends State<VoiceStreamGlide>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    value: 1,
  );
  Offset _from = Offset.zero;
  Curve _curve = Curves.linear;

  Offset get _offset =>
      _from * (1 - _curve.transform(_controller.value.clamp(0, 1)));

  @override
  void didUpdateWidget(VoiceStreamGlide oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.space != widget.space && !_controller.isAnimating) {
      _from = Offset.zero;
      _controller.value = 1;
      return;
    }
    if (oldWidget.anchor == widget.anchor) {
      return;
    }
    final Duration duration = context.motion.slow;
    _from = duration <= Duration.zero
        ? Offset.zero
        : _offset + oldWidget.anchor - widget.anchor;
    if (_from == Offset.zero) {
      _controller.value = 1;
      return;
    }
    _curve = context.motion.pushCurve;
    _controller
      ..duration = duration
      ..forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext _, Widget? child) =>
          Transform.translate(offset: _offset, child: child),
      child: RepaintBoundary(child: widget.child),
    );
  }
}
