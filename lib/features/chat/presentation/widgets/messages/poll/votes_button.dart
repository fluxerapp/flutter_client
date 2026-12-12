import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class PollVotesButton extends StatelessWidget {
  const PollVotesButton({
    required this.label,
    required this.style,
    this.semanticLabel,
    this.hoverColor,
    this.touchHeight,
    this.onTap,
    super.key,
  });

  final String label;
  final TextStyle style;
  final String? semanticLabel;
  final Color? hoverColor;
  final double? touchHeight;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final VoidCallback? onTap = this.onTap;
    if (onTap == null) {
      return Text(label, style: style);
    }
    final double? minHeight = usesDesktopPointerUi(context)
        ? null
        : touchHeight;
    return FluxerTappable(
      onTap: onTap,
      semanticLabel: semanticLabel ?? label,
      excludeChildSemantics: true,
      focusRingRadius: context.layout.radiusSm,
      minSize: minHeight == null ? null : Size(0, minHeight),
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool hovered = states.contains(WidgetState.hovered);
        final Widget text = Text(
          label,
          style: hovered
              ? style.copyWith(
                  color: hoverColor,
                  decoration: TextDecoration.underline,
                  decorationColor: hoverColor ?? style.color,
                )
              : style,
        );
        return minHeight == null
            ? text
            : Align(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: 1,
                heightFactor: 1,
                child: text,
              );
      },
    );
  }
}
