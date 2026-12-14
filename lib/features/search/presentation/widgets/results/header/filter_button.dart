import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchFilterButton extends StatelessWidget {
  const ChannelSearchFilterButton({
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
    super.key,
  });

  final IconData icon;
  final String semanticLabel;
  final ValueChanged<Offset> onPressed;

  @override
  Widget build(BuildContext context) {
    return FluxerButton.secondary(
      icon: icon,
      size: FluxerButtonSize.compact,
      isSquare: true,
      fitContent: true,
      semanticLabel: semanticLabel,
      onPressed: () {
        final RenderBox? box = context.findRenderObject() as RenderBox?;
        if (box == null) {
          return;
        }
        onPressed(box.localToGlobal(box.size.bottomRight(Offset.zero)));
      },
    );
  }
}
