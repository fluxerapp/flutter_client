import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class GiftPickerField extends StatelessWidget {
  const GiftPickerField({
    required this.label,
    required this.placeholder,
    required this.onTap,
    this.value,
    this.enabled = true,
    super.key,
  });

  static const double _kMinHeight = 44;
  static const double _kCaretBox = 28;

  final String label;
  final String placeholder;
  final String? value;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    final TextStyle textStyle = textStyles.bodySmall.copyWith(
      fontSize: 14,
      height: 20 / 14,
      color: colors.textPrimary,
    );
    final Widget trigger = FluxerTappable(
      enabled: enabled,
      onTap: onTap,
      semanticLabel: label,
      semanticValue: value ?? placeholder,
      excludeChildSemantics: true,
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool hovered = enabled && states.contains(WidgetState.hovered);
        return Container(
          constraints: const BoxConstraints(minHeight: _kMinHeight),
          padding: const EdgeInsetsDirectional.only(start: 17, end: 7),
          decoration: BoxDecoration(
            color: fluxerFormSurfaceBackground(context),
            borderRadius: layout.radiusLg,
            border: Border.all(color: colors.backgroundModifierAccent),
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  child: Text(
                    value ?? placeholder,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: value == null
                        ? textStyle.copyWith(color: colors.textTertiary)
                        : textStyle,
                  ),
                ),
              ),
              SizedBox(width: layout.s2),
              Container(
                width: _kCaretBox,
                height: _kCaretBox,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: hovered
                      ? colors.backgroundModifierHover
                      : Colors.transparent,
                  borderRadius: layout.radiusMd,
                ),
                child: Icon(
                  PhosphorIconsBold.caretDown,
                  size: 16,
                  color: hovered ? colors.textPrimary : colors.textTertiary,
                ),
              ),
            ],
          ),
        );
      },
    );
    return Opacity(opacity: enabled ? 1 : 0.5, child: trigger);
  }
}
