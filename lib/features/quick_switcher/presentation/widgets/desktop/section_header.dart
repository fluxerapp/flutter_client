import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class QuickSwitcherDesktopSectionHeader extends StatelessWidget {
  const QuickSwitcherDesktopSectionHeader({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 6),
      child: Semantics(
        header: true,
        child: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textStyles.smallText.copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
            color: context.colors.textTertiary,
          ),
        ),
      ),
    );
  }
}
