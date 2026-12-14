import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class QuickSwitcherSheetSectionHeader extends StatelessWidget {
  const QuickSwitcherSheetSectionHeader({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        layout.s3,
        layout.s2,
        layout.s3,
        layout.s1 + 2,
      ),
      child: Semantics(
        header: true,
        child: Text(title, style: context.textStyles.smallText),
      ),
    );
  }
}
