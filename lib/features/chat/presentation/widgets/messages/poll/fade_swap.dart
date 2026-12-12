import 'package:fluxer_app/material_ui.dart';

class PollFadeSwap extends StatelessWidget {
  const PollFadeSwap({
    required this.child,
    this.fill = false,
    this.collapse = false,
    super.key,
  });

  static const Duration _kInDuration = Duration(milliseconds: 240);
  static const Curve _kInCurve = Interval(0.3, 1, curve: Curves.easeOut);
  static const Duration _kOutDuration = Duration(milliseconds: 110);

  final Widget child;
  final bool fill;
  final bool collapse;

  @override
  Widget build(BuildContext context) {
    final bool still = MediaQuery.disableAnimationsOf(context);
    return AnimatedSwitcher(
      duration: still ? Duration.zero : _kInDuration,
      reverseDuration: still
          ? Duration.zero
          : collapse
          ? _kInDuration
          : _kOutDuration,
      switchInCurve: collapse ? Curves.easeOutCubic : _kInCurve,
      switchOutCurve: collapse ? Curves.easeInCubic : Curves.easeIn,
      transitionBuilder: _buildTransition,
      layoutBuilder: _buildLayout,
      child: child,
    );
  }

  Widget _buildTransition(Widget child, Animation<double> animation) {
    final Widget faded = FadeTransition(opacity: animation, child: child);
    return collapse
        ? SizeTransition(
            sizeFactor: animation,
            alignment: AlignmentDirectional.topStart,
            child: faded,
          )
        : faded;
  }

  Widget _buildLayout(Widget? current, List<Widget> previous) => Stack(
    clipBehavior: Clip.none,
    alignment: collapse
        ? AlignmentDirectional.topStart
        : AlignmentDirectional.centerEnd,
    children: <Widget>[
      for (final Widget child in previous)
        if (collapse)
          _inert(child, key: child.key)
        else
          PositionedDirectional(
            key: child.key,
            start: fill ? 0 : null,
            end: 0,
            child: _inert(child),
          ),
      ?current,
    ],
  );

  Widget _inert(Widget child, {Key? key}) => IgnorePointer(
    key: key,
    child: ExcludeSemantics(child: ExcludeFocus(child: child)),
  );
}
