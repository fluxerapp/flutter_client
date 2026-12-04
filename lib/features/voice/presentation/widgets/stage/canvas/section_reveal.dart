import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageSectionReveal extends StatefulWidget {
  const VoiceStageSectionReveal({
    required this.visible,
    required this.height,
    required this.child,
    super.key,
  });

  final bool visible;
  final double height;
  final Widget child;

  @override
  State<VoiceStageSectionReveal> createState() =>
      _VoiceStageSectionRevealState();
}

class _VoiceStageSectionRevealState extends State<VoiceStageSectionReveal> {
  static const double _kDrift = 12;

  late bool _built = widget.visible;

  @override
  void didUpdateWidget(covariant VoiceStageSectionReveal oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.visible) {
      _built = true;
    }
  }

  void _onEnd() {
    if (mounted && !widget.visible && _built) {
      setState(() => _built = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_built) {
      return const SizedBox.shrink();
    }
    return OverflowBox(
      alignment: Alignment.topCenter,
      minHeight: widget.height,
      maxHeight: widget.height,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: widget.visible ? 1 : 0),
        duration: context.motion.normal,
        curve: Curves.easeOut,
        onEnd: _onEnd,
        child: widget.child,
        builder: (BuildContext context, double t, Widget? child) {
          return IgnorePointer(
            ignoring: t < 1,
            child: Opacity(
              opacity: t,
              alwaysIncludeSemantics: widget.visible,
              child: Transform.translate(
                offset: Offset(0, (t - 1) * _kDrift),
                child: child,
              ),
            ),
          );
        },
      ),
    );
  }
}
