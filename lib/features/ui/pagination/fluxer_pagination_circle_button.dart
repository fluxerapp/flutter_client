import 'package:fluxer_app/material_ui.dart';

class FluxerPaginationCircleButton extends StatefulWidget {
  const FluxerPaginationCircleButton({
    required this.semanticLabel,
    required this.background,
    required this.hoverBackground,
    required this.onTap,
    required this.child,
    required this.enabled,
    this.selected = false,
    super.key,
  });

  static const double kSize = 32;

  final String semanticLabel;
  final Color background;
  final Color hoverBackground;
  final VoidCallback onTap;
  final Widget child;
  final bool enabled;
  final bool selected;

  @override
  State<FluxerPaginationCircleButton> createState() =>
      _FluxerPaginationCircleButtonState();
}

class _FluxerPaginationCircleButtonState
    extends State<FluxerPaginationCircleButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: widget.selected,
      enabled: widget.enabled,
      label: widget.semanticLabel,
      excludeSemantics: true,
      child: Opacity(
        opacity: widget.enabled ? 1 : 0.5,
        child: Material(
          color: _hovered ? widget.hoverBackground : widget.background,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: widget.enabled ? widget.onTap : null,
            onHover: (bool hovered) => setState(() => _hovered = hovered),
            customBorder: const CircleBorder(),
            child: SizedBox.square(
              dimension: FluxerPaginationCircleButton.kSize,
              child: Center(child: widget.child),
            ),
          ),
        ),
      ),
    );
  }
}
