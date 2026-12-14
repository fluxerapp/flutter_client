import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class PremiumStoreTextButton extends StatefulWidget {
  const PremiumStoreTextButton({
    required this.label,
    required this.onPressed,
    this.icon,
    super.key,
  });

  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;

  @override
  State<PremiumStoreTextButton> createState() => _PremiumStoreTextButtonState();
}

class _PremiumStoreTextButtonState extends State<PremiumStoreTextButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final Color color = _hovered
        ? context.colors.textPrimary
        : context.colors.textSecondary;
    return Semantics(
      button: true,
      enabled: widget.onPressed != null,
      label: widget.label,
      excludeSemantics: true,
      onTap: widget.onPressed,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onPressed,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.icon != null) ...[
                  PhosphorIcon(
                    widget.icon!,
                    size: 18,
                    color: PremiumStorePageScope.iconColorOf(context),
                  ),
                  const SizedBox(width: 6),
                ],
                Flexible(
                  child: Text(
                    widget.label,
                    style: context.textStyles.display
                        .copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: color,
                        )
                        .copyWith(
                          decoration: TextDecoration.underline,
                          decorationColor: _hovered
                              ? color
                              : color.withValues(alpha: 0),
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
