import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/entry.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class HeaderSearchSectionHeader extends StatelessWidget {
  const HeaderSearchSectionHeader({required this.entry, super.key});

  final HeaderSearchSuggestion entry;

  @override
  Widget build(BuildContext context) {
    final Color muted = context.colors.textPrimaryMuted;
    final IconData? icon = entry.icon;
    final String? actionLabel = entry.sectionActionLabel;
    final VoidCallback? onAction = entry.onSectionAction;
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
      child: Row(
        children: <Widget>[
          if (icon != null) ...<Widget>[
            PhosphorIcon(icon, size: 12, color: muted),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                entry.label,
                style: context.textStyles.bodySmall.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: muted,
                ),
              ),
            ),
          ),
          if (actionLabel != null && onAction != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                minimumSize: Size.zero,
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: VisualDensity.compact,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  PhosphorIcon(PhosphorIconsFill.trash, size: 10, color: muted),
                  const SizedBox(width: 4),
                  Text(
                    actionLabel,
                    style: context.textStyles.bodySmall.copyWith(
                      fontSize: 12,
                      color: muted,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
