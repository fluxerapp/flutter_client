import 'package:fluxer_app/material_ui.dart';

class SoundSentPop extends StatefulWidget {
  static const double _kScale = 1.35;
  static const Duration _kDuration = Duration(milliseconds: 420);

  const SoundSentPop({required this.sends, required this.child, super.key});

  final int sends;
  final Widget child;

  @override
  State<SoundSentPop> createState() => _SoundSentPopState();
}

class _SoundSentPopState extends State<SoundSentPop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: SoundSentPop._kDuration,
    value: 1,
  );
  late final Animation<double> _scale = _controller.drive(
    Tween<double>(
      begin: SoundSentPop._kScale,
      end: 1,
    ).chain(CurveTween(curve: Curves.elasticOut)),
  );

  @override
  void didUpdateWidget(SoundSentPop oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.sends > oldWidget.sends &&
        !MediaQuery.disableAnimationsOf(context)) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      ScaleTransition(scale: _scale, child: widget.child);
}
