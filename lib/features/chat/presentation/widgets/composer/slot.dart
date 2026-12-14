import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class ComposerSlot extends StatelessWidget {
  const ComposerSlot({
    super.key,
    required this.visible,
    required this.alignment,
    required this.child,
  });

  final bool visible;
  final AlignmentGeometry alignment;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: context.motion.panel,
      curve: context.motion.curve,
      alignment: alignment,
      child: visible ? child : const SizedBox.shrink(),
    );
  }
}
