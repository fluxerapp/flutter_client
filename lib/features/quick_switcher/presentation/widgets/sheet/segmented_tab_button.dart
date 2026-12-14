import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/material_ui.dart';

class QuickSwitcherSegmentedTabButton extends StatelessWidget {
  const QuickSwitcherSegmentedTabButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final motion = context.motion;
    return FluxerTappable(
      onTap: onTap,
      selected: isSelected,
      semanticLabel: label,
      excludeChildSemantics: true,
      builder: (BuildContext context, Set<WidgetState> states) {
        return AnimatedDefaultTextStyle(
          duration: motion.normal,
          curve: motion.curve,
          style: context.textStyles.categoryName.copyWith(
            height: 18 / 14,
            color: isSelected ? colors.textPrimary : colors.textSecondary,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            child: Center(child: Text(label)),
          ),
        );
      },
    );
  }
}
