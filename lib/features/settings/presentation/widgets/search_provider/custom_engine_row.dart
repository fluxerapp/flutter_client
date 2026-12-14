import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/engine.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class AdvancedCustomSearchEngineRow extends StatelessWidget {
  const AdvancedCustomSearchEngineRow({
    required this.engine,
    required this.onChanged,
    required this.onEdit,
    required this.onRemove,
    super.key,
  });

  final SearchProviderEngine engine;
  final ValueChanged<bool> onChanged;
  final VoidCallback onEdit;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final colors = context.colors;
    final textStyles = context.textStyles;
    final minHeight = layout.settingsSwitchGroupedRowMinHeight;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: layout.s3, vertical: layout.s1),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: minHeight),
        child: Row(
          children: [
            Expanded(
              child: FluxerTappable(
                onTap: () => onChanged(!engine.enabled),
                semanticLabel: engine.name,
                toggled: engine.enabled,
                builder: (context, states) {
                  return Row(
                    children: [
                      Expanded(
                        child: Text(
                          engine.name,
                          style: textStyles.bodySmall.copyWith(
                            color: colors.textPrimary,
                            fontWeight: FontWeight.w500,
                            height: 1.4,
                          ),
                        ),
                      ),
                      FluxerSwitchControl(value: engine.enabled),
                    ],
                  );
                },
              ),
            ),
            SizedBox(width: layout.s3),
            FluxerButton.secondary(
              size: FluxerButtonSize.compact,
              fitContent: true,
              onPressed: onEdit,
              label: l10n.advancedSettingEditSearchProviderAction,
            ),
            SizedBox(width: layout.s2),
            FluxerButton.secondary(
              size: FluxerButtonSize.compact,
              fitContent: true,
              onPressed: onRemove,
              icon: PhosphorIconsBold.trash,
              semanticLabel:
                  l10n.advancedSettingRemoveSearchProviderConfirmAction,
            ),
          ],
        ),
      ),
    );
  }
}
