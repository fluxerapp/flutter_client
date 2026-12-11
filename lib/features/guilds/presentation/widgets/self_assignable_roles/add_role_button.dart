import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/self_assignable_role_colors.dart';
import 'package:fluxer_app/features/ui/painter/dashed_border_painter.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class SelfAssignableAddRoleButton extends StatelessWidget {
  const SelfAssignableAddRoleButton({
    required this.semanticLabel,
    required this.onPressed,
    this.enabled = true,
    super.key,
  });

  final String semanticLabel;
  final ValueChanged<Rect> onPressed;
  final bool enabled;

  void _open(BuildContext context) {
    final RenderBox? box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) {
      return;
    }
    onPressed(box.localToGlobal(Offset.zero) & box.size);
  }

  @override
  Widget build(BuildContext context) {
    final SelfAssignableRoleColors colors = SelfAssignableRoleColors.of(
      context,
    );
    final String label = FluxerLocalizations.of(
      context,
    ).selfAssignableRolesAddRole;
    final bool touch = !usesDesktopPointerUi(context);
    return Builder(
      builder: (BuildContext anchorContext) => FluxerTappable(
        onTap: () => _open(anchorContext),
        enabled: enabled,
        semanticLabel: semanticLabel,
        excludeChildSemantics: true,
        focusRingRadius: context.layout.radiusSm,
        builder: (BuildContext context, Set<WidgetState> states) {
          final bool active =
              enabled &&
              (states.contains(WidgetState.hovered) ||
                  states.contains(WidgetState.pressed));
          final Color foreground = active
              ? context.colors.textPrimary
              : colors.meta;
          return Opacity(
            opacity: enabled ? 1 : 0.6,
            child: CustomPaint(
              foregroundPainter: DashedBorderPainter(
                color: active ? colors.ring : colors.outline,
                shape: DashedBorderShape.roundedRectangle,
                strokeWidth: 1,
                borderRadius: touch ? 8 : 4,
              ),
              child: Container(
                constraints: BoxConstraints(minHeight: touch ? 44 : 28),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: active ? colors.rowHover : Colors.transparent,
                  borderRadius: BorderRadius.circular(touch ? 8 : 4),
                ),
                child: Row(
                  mainAxisSize: touch ? MainAxisSize.max : MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    PhosphorIcon(
                      PhosphorIconsBold.plus,
                      size: touch ? 16 : 14,
                      color: foreground,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      label,
                      style: context.textStyles.bodySmall.copyWith(
                        fontSize: touch ? 14 : 13,
                        fontWeight: FontWeight.w500,
                        color: foreground,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
