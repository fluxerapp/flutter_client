import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class HeaderSearchIconPressable extends StatelessWidget {
  const HeaderSearchIconPressable({
    required this.focusColor,
    required this.onTap,
    required this.onHover,
    required this.child,
    this.color = Colors.transparent,
    super.key,
  });

  static const double _kSize = 24;

  final Color color;
  final Color focusColor;
  final VoidCallback onTap;
  final ValueChanged<bool> onHover;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bool desktop = usesDesktopPointerUi(context);
    final BorderRadius radius = BorderRadius.circular(6);
    return Material(
      color: color,
      borderRadius: radius,
      child: InkWell(
        mouseCursor: SystemMouseCursors.click,
        splashFactory: desktop ? NoSplash.splashFactory : null,
        hoverColor: desktop ? Colors.transparent : null,
        highlightColor: desktop ? Colors.transparent : null,
        focusColor: desktop ? focusColor : null,
        onTap: onTap,
        onHover: onHover,
        borderRadius: radius,
        child: SizedBox.square(
          dimension: _kSize,
          child: Center(child: child),
        ),
      ),
    );
  }
}
