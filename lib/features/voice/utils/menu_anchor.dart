import 'package:fluxer_app/material_ui.dart';

Offset voiceMenuAnchor(BuildContext context) {
  final RenderObject? box = context.findRenderObject();
  if (box is! RenderBox || !box.hasSize) {
    return Offset.zero;
  }
  return box.localToGlobal(box.size.center(Offset.zero));
}
