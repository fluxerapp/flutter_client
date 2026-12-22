import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class IdentifierQuietActions extends StatelessWidget {
  const IdentifierQuietActions({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    final bool compact = usesDesktopPointerUi(context);
    return Padding(
      padding: EdgeInsets.only(top: compact ? layout.s4 : layout.s1_5),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: layout.s4,
        runSpacing: compact ? layout.s1 : 0,
        children: children,
      ),
    );
  }
}
