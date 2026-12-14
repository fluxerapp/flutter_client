import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class ComposerEnabledOpacity extends StatelessWidget {
  const ComposerEnabledOpacity({
    super.key,
    required this.enabled,
    required this.child,
  });

  static const double _kDisabledOpacity = 0.6;

  final bool enabled;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: enabled ? 1 : _kDisabledOpacity,
      duration: context.motion.panel,
      curve: context.motion.curve,
      child: child,
    );
  }
}
