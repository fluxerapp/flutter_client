import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchHistoryRow extends StatelessWidget {
  const HeaderSearchHistoryRow({
    required this.label,
    required this.mutedColor,
    super.key,
  });

  final String label;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: context.textStyles.bodySmall.copyWith(
        fontSize: 13,
        height: 18 / 13,
        color: mutedColor,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
