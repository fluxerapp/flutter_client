import 'package:fluxer_app/material_ui.dart';

class VoiceStageControlSlot extends StatelessWidget {
  const VoiceStageControlSlot({
    required this.shown,
    required this.child,
    this.leadingGap = 0,
    this.trailingGap = 0,
    super.key,
  });

  final bool shown;
  final Widget child;
  final double leadingGap;
  final double trailingGap;

  static const Duration _kResize = Duration(milliseconds: 200);
  static const Duration _kFadeIn = Duration(milliseconds: 160);
  static const Duration _kFadeOut = Duration(milliseconds: 120);
  static const Curve _kResizeCurve = Cubic(0.2, 0, 0, 1);
  static const double _kClipOutset = 4;

  @override
  Widget build(BuildContext context) {
    final bool reduced = MediaQuery.disableAnimationsOf(context);
    final bool shown = this.shown;
    return ExcludeSemantics(
      excluding: !shown,
      child: ExcludeFocus(
        excluding: !shown,
        child: IgnorePointer(
          ignoring: !shown,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(end: shown ? 1 : 0),
            duration: reduced ? Duration.zero : _kResize,
            curve: _kResizeCurve,
            builder: (BuildContext context, double factor, Widget? child) =>
                ClipRect(
                  clipper: const _OutsetClipper(_kClipOutset),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: factor,
                    heightFactor: 1,
                    child: child,
                  ),
                ),
            child: AnimatedOpacity(
              opacity: shown ? 1 : 0,
              duration: reduced
                  ? Duration.zero
                  : shown
                  ? _kFadeIn
                  : _kFadeOut,
              curve: shown ? Curves.easeOut : Curves.easeIn,
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  start: leadingGap,
                  end: trailingGap,
                ),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OutsetClipper extends CustomClipper<Rect> {
  const _OutsetClipper(this.outset);

  final double outset;

  @override
  Rect getClip(Size size) => (Offset.zero & size).inflate(outset);

  @override
  bool shouldReclip(_OutsetClipper oldClipper) => oldClipper.outset != outset;
}
