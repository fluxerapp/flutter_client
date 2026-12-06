import 'package:fluxer_app/material_ui.dart';

class FluxerSemanticLabelScope extends InheritedWidget {
  const FluxerSemanticLabelScope({required super.child, super.key});

  static bool hasLabel(BuildContext context) =>
      context.getInheritedWidgetOfExactType<FluxerSemanticLabelScope>() != null;

  @override
  bool updateShouldNotify(FluxerSemanticLabelScope oldWidget) => false;
}
