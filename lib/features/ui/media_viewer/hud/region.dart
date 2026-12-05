import 'package:fluxer_app/material_ui.dart';

class MediaViewerHudRegion extends StatelessWidget {
  const MediaViewerHudRegion({
    required this.hidden,
    required this.child,
    this.onHoverChanged,
    super.key,
  });

  static const Duration _kFadeDuration = Duration(milliseconds: 120);

  final bool hidden;
  final ValueChanged<bool>? onHoverChanged;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ValueChanged<bool>? onHoverChanged = this.onHoverChanged;
    return IgnorePointer(
      ignoring: hidden,
      child: ExcludeFocus(
        excluding: hidden,
        child: ExcludeSemantics(
          excluding: hidden,
          child: AnimatedOpacity(
            opacity: hidden ? 0 : 1,
            duration: _kFadeDuration,
            curve: Curves.ease,
            child: onHoverChanged == null
                ? child
                : MouseRegion(
                    onEnter: (_) => onHoverChanged(true),
                    onExit: (_) => onHoverChanged(false),
                    child: child,
                  ),
          ),
        ),
      ),
    );
  }
}
