import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

const double kKeybindOptionsButtonSize = 32;

class KeybindOptionsButton extends StatefulWidget {
  const KeybindOptionsButton({
    required this.semanticLabel,
    required this.onOpen,
    super.key,
  });

  final String semanticLabel;
  final void Function(Offset position) onOpen;

  @override
  State<KeybindOptionsButton> createState() => _KeybindOptionsButtonState();
}

class _KeybindOptionsButtonState extends State<KeybindOptionsButton> {
  final GlobalKey _key = GlobalKey();

  void _open() {
    final RenderObject? box = _key.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return;
    }
    widget.onOpen(box.localToGlobal(box.size.bottomLeft(Offset.zero)));
  }

  @override
  Widget build(BuildContext context) {
    return FluxerButton.ghost(
      key: _key,
      icon: PhosphorIconsBold.dotsThreeVertical,
      isSquare: true,
      size: FluxerButtonSize.compact,
      semanticLabel: widget.semanticLabel,
      onPressed: _open,
    );
  }
}
