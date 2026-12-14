import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchSyntaxChip extends StatelessWidget {
  const HeaderSearchSyntaxChip({
    required this.label,
    required this.textColor,
    this.compact = false,
    super.key,
  });

  final String label;
  final Color textColor;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.backgroundSecondaryAlt,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: context.colors.backgroundModifierAccent),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 6 : 8,
          vertical: compact ? 2 : 3,
        ),
        child: Text(
          label,
          style: context.textStyles.bodySmall.copyWith(
            fontSize: compact ? 11 : 13,
            height: compact ? 1 : 1.2,
            color: textColor,
            fontWeight: compact ? FontWeight.w600 : FontWeight.w500,
            letterSpacing: compact ? 0.55 : null,
            fontFeatures: compact
                ? null
                : const <FontFeature>[FontFeature.disable('liga')],
          ),
        ),
      ),
    );
  }
}
