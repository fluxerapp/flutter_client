import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/self_assignable_role_colors.dart';
import 'package:fluxer_app/features/ui/painter/dashed_border_painter.dart';
import 'package:fluxer_app/material_ui.dart';

class SelfAssignableRolesEmptyState extends StatelessWidget {
  const SelfAssignableRolesEmptyState({
    required this.message,
    this.action,
    super.key,
  });

  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final SelfAssignableRoleColors colors = SelfAssignableRoleColors.of(
      context,
    );
    return CustomPaint(
      foregroundPainter: DashedBorderPainter(
        color: colors.outline,
        shape: DashedBorderShape.roundedRectangle,
        strokeWidth: 1,
        borderRadius: context.layout.radiusXl.topLeft.x,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.textStyles.bodySmall.copyWith(
                fontSize: 14,
                height: 20 / 14,
                color: colors.meta,
              ),
            ),
            if (action case final Widget action) ...<Widget>[
              const SizedBox(height: 12),
              action,
            ],
          ],
        ),
      ),
    );
  }
}
