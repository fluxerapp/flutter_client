import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageEnterFade extends StatelessWidget {
  const VoiceStageEnterFade({
    required this.child,
    this.animate = true,
    super.key,
  });

  final Widget child;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: animate ? context.motion.normal : Duration.zero,
      curve: Curves.easeOut,
      child: child,
      builder: (BuildContext context, double opacity, Widget? child) =>
          Opacity(opacity: opacity, alwaysIncludeSemantics: true, child: child),
    );
  }
}
