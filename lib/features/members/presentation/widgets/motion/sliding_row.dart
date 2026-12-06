import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class MemberListSlidingRow extends StatefulWidget {
  const MemberListSlidingRow({
    required this.motionSeq,
    required this.slideFrom,
    required this.entering,
    required this.child,
    super.key,
  });

  final int motionSeq;
  final double slideFrom;
  final bool entering;
  final Widget child;

  @override
  State<MemberListSlidingRow> createState() => _MemberListSlidingRowState();
}

class _MemberListSlidingRowState extends State<MemberListSlidingRow>
    with SingleTickerProviderStateMixin {
  static const Duration _kDuration = Duration(milliseconds: 160);
  static const Curve _kCurve = Curves.easeOut;

  AnimationController? _controller;
  double _slideFrom = 0;
  bool _fading = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void didUpdateWidget(MemberListSlidingRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.motionSeq != oldWidget.motionSeq) {
      _start();
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  double get _progress => _kCurve.transform(_controller?.value ?? 1);

  void _start() {
    final bool running = _controller?.isAnimating ?? false;
    final double from = widget.slideFrom + _slideFrom * (1 - _progress);
    final bool fading = widget.entering || (_fading && running);
    if (from == 0 && !fading) {
      return;
    }
    _slideFrom = from;
    _fading = fading;
    (_controller ??= AnimationController(
      vsync: this,
      duration: _kDuration,
    )).forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final Color background = context.colors.memberListBackground;
    return ListenableBuilder(
      listenable: _controller ?? kAlwaysCompleteAnimation,
      child: widget.child,
      builder: (BuildContext context, Widget? child) {
        final double progress = _progress;
        final double offset = _slideFrom * (1 - progress);
        return Opacity(
          opacity: _fading ? progress : 1,
          child: Transform.translate(
            offset: Offset(0, offset),
            child: ColoredBox(
              color: offset != 0 ? background : Colors.transparent,
              child: child,
            ),
          ),
        );
      },
    );
  }
}
