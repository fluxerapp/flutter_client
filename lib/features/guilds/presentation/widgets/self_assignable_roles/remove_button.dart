import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/self_assignable_role_colors.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class SelfAssignableRemoveButton extends StatelessWidget {
  const SelfAssignableRemoveButton({
    required this.semanticLabel,
    required this.onPressed,
    this.enabled = true,
    super.key,
  });

  static const double _kPointerSize = 24;
  static const double _kTouchSize = 36;

  final String semanticLabel;
  final VoidCallback onPressed;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final SelfAssignableRoleColors colors = SelfAssignableRoleColors.of(
      context,
    );
    final double size = usesDesktopPointerUi(context)
        ? _kPointerSize
        : _kTouchSize;
    return FluxerTappable(
      onTap: onPressed,
      enabled: enabled,
      semanticLabel: semanticLabel,
      excludeChildSemantics: true,
      minSize: Size(size, size),
      focusRingRadius: BorderRadius.circular(4),
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool active =
            enabled &&
            (states.contains(WidgetState.hovered) ||
                states.contains(WidgetState.pressed));
        return Opacity(
          opacity: enabled ? 1 : 0.4,
          child: Container(
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: active ? colors.rowHover : Colors.transparent,
              borderRadius: BorderRadius.circular(4),
            ),
            child: PhosphorIcon(
              PhosphorIconsBold.x,
              size: 12,
              color: active
                  ? context.colors.textPrimary
                  : context.colors.textTertiary,
            ),
          ),
        );
      },
    );
  }
}
