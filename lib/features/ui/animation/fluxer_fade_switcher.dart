import 'package:fluxer_app/material_ui.dart';

class FluxerFadeSwitcher extends StatelessWidget {
  const FluxerFadeSwitcher({
    required this.value,
    required this.child,
    this.alignment = AlignmentDirectional.centerStart,
    this.offset = Offset.zero,
    this.minScale = 1,
    super.key,
  });

  static const Duration _kIn = Duration(milliseconds: 180);
  static const Duration _kOut = Duration(milliseconds: 100);
  static const Curve _kInCurve = Cubic(0.33, 1, 0.68, 1);
  static const Curve _kOutCurve = Cubic(0.4, 0, 0.2, 1);

  final Object value;
  final Widget child;
  final AlignmentGeometry alignment;
  final Offset offset;
  final double minScale;

  @override
  Widget build(BuildContext context) {
    final bool still = MediaQuery.disableAnimationsOf(context);
    return AnimatedSwitcher(
      duration: still ? Duration.zero : _kIn,
      reverseDuration: still ? Duration.zero : _kOut,
      switchInCurve: _kInCurve,
      switchOutCurve: _kOutCurve,
      transitionBuilder: _transition,
      layoutBuilder: (Widget? current, List<Widget> previous) => Stack(
        alignment: alignment,
        fit: StackFit.passthrough,
        children: <Widget>[
          for (final Widget child in previous)
            ExcludeSemantics(
              key: child.key,
              child: ExcludeFocus(child: IgnorePointer(child: child)),
            ),
          ?current,
        ],
      ),
      child: KeyedSubtree(key: ValueKey<Object>(value), child: child),
    );
  }

  Widget _transition(Widget child, Animation<double> animation) {
    final Widget faded = FadeTransition(opacity: animation, child: child);
    if (offset == Offset.zero && minScale == 1) {
      return faded;
    }
    return AnimatedBuilder(
      animation: animation,
      builder: (BuildContext context, Widget? child) => Transform.translate(
        offset: offset * (1 - animation.value),
        child: Transform.scale(
          scale: minScale + (1 - minScale) * animation.value,
          child: child,
        ),
      ),
      child: faded,
    );
  }
}
