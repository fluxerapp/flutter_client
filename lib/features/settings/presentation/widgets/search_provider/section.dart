import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/category_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';
import 'package:fluxer_app/features/settings/presentation/sheets/advanced_custom_search_engine_sheet.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/search_provider/custom_engine_row.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class AdvancedSearchProviderSection extends ConsumerWidget {
  const AdvancedSearchProviderSection({
    required this.mode,
    required this.category,
    super.key,
  });

  final SearchProviderMode mode;
  final SearchProviderCategoryState category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = FluxerLocalizations.of(context);
    final _SectionStrings strings = _SectionStrings.of(l10n, mode);
    final layout = context.layout;
    final notifier = ref.read(advancedPreferencesProvider.notifier);
    final enabledEngines = category.enabledEngines;
    final defaultEngineId = category.defaultEngine?.id;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FluxerSettingsSubsection(
          title: strings.defaultTitle,
          description: strings.defaultDescription,
          children: [
            if (enabledEngines.isNotEmpty)
              FluxerSelect<String>(
                label: strings.defaultTitle,
                value: defaultEngineId,
                hint: l10n.uiSelectPlaceholder,
                items: [
                  for (final engine in enabledEngines)
                    FluxerSelectItem(value: engine.id, label: engine.name),
                ],
                onChanged: (value) => notifier.setSearchProviderDefault(
                  mode: mode,
                  engineId: value,
                ),
              )
            else
              Text(
                strings.noEnginesText,
                style: context.textStyles.bodySmall.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
          ],
        ),
        SizedBox(height: layout.s6),
        FluxerSettingsSubsection(
          title: strings.builtInTitle,
          description: strings.builtInDescription,
          children: [
            FluxerSettingsSwitchGroup(
              children: [
                for (final engine in category.builtInEngines)
                  FluxerSettingsSwitchItem.grouped(
                    label: engine.name,
                    value: engine.enabled,
                    onChanged: (value) => notifier.setSearchProviderEnabled(
                      mode: mode,
                      engineId: engine.id,
                      enabled: value,
                    ),
                  ),
              ],
            ),
          ],
        ),
        SizedBox(height: layout.s6),
        FluxerSettingsSubsection(
          title: strings.customTitle,
          description: strings.customDescription,
          children: [
            if (category.customEngines.isNotEmpty)
              FluxerSettingsSwitchGroup(
                children: [
                  for (final engine in category.customEngines)
                    AdvancedCustomSearchEngineRow(
                      engine: engine,
                      onChanged: (value) => notifier.setSearchProviderEnabled(
                        mode: mode,
                        engineId: engine.id,
                        enabled: value,
                      ),
                      onEdit: () => showAdvancedCustomSearchEngineSheet(
                        context,
                        mode: mode,
                        editingEngineId: engine.id,
                        initialName: engine.name,
                        initialUrlTemplate: engine.urlTemplate,
                      ),
                      onRemove: () async {
                        final confirmed = await showFluxerSettingsConfirmSheet(
                          context,
                          title: strings.removeConfirmTitle,
                          description: l10n
                              .advancedSettingRemoveSearchProviderConfirmDescription(
                                engine.name,
                              ),
                          confirmLabel: l10n
                              .advancedSettingRemoveSearchProviderConfirmAction,
                          isDanger: true,
                        );
                        if ((confirmed ?? false) && context.mounted) {
                          await notifier.removeCustomSearchProvider(
                            mode: mode,
                            engineId: engine.id,
                          );
                        }
                      },
                    ),
                ],
              ),
            SizedBox(height: layout.s3),
            FluxerButton.secondary(
              size: FluxerButtonSize.compact,
              fitContent: true,
              onPressed: () =>
                  showAdvancedCustomSearchEngineSheet(context, mode: mode),
              label: strings.addButtonLabel,
            ),
          ],
        ),
      ],
    );
  }
}

class _SectionStrings {
  const _SectionStrings({
    required this.defaultTitle,
    required this.defaultDescription,
    required this.builtInTitle,
    required this.builtInDescription,
    required this.customTitle,
    required this.customDescription,
    required this.addButtonLabel,
    required this.noEnginesText,
    required this.removeConfirmTitle,
  });

  factory _SectionStrings.of(
    FluxerLocalizations l10n,
    SearchProviderMode mode,
  ) => switch (mode) {
    SearchProviderMode.text => _SectionStrings(
      defaultTitle: l10n.advancedSettingDefaultSearchEngineLabel,
      defaultDescription: l10n.advancedSettingDefaultSearchEngineDescription,
      builtInTitle: l10n.advancedSettingBuiltInSearchEnginesLabel,
      builtInDescription: l10n.advancedSettingBuiltInSearchEnginesDescription,
      customTitle: l10n.advancedSettingCustomSearchEnginesLabel,
      customDescription: l10n.advancedSettingCustomSearchEnginesDescription(
        mode.placeholder,
      ),
      addButtonLabel: l10n.advancedSettingAddSearchEngineLabel,
      noEnginesText: l10n.advancedSettingEnableAtLeastOneSearchEngineLabel,
      removeConfirmTitle: l10n.advancedSettingRemoveSearchEngineLabel,
    ),
    SearchProviderMode.translate => _SectionStrings(
      defaultTitle: l10n.advancedSettingDefaultTranslatorLabel,
      defaultDescription: l10n.advancedSettingDefaultTranslatorDescription,
      builtInTitle: l10n.advancedSettingBuiltInTranslatorsLabel,
      builtInDescription: l10n.advancedSettingBuiltInTranslatorsDescription,
      customTitle: l10n.advancedSettingCustomTranslatorsLabel,
      customDescription: l10n.advancedSettingCustomTranslatorsDescription(
        mode.placeholder,
      ),
      addButtonLabel: l10n.advancedSettingAddTranslatorLabel,
      noEnginesText: l10n.advancedSettingEnableAtLeastOneTranslatorLabel,
      removeConfirmTitle: l10n.advancedSettingRemoveTranslatorLabel,
    ),
    SearchProviderMode.image => _SectionStrings(
      defaultTitle: l10n.advancedSettingDefaultReverseImageSearchLabel,
      defaultDescription:
          l10n.advancedSettingDefaultReverseImageSearchDescription,
      builtInTitle: l10n.advancedSettingBuiltInReverseImageSearchLabel,
      builtInDescription:
          l10n.advancedSettingBuiltInReverseImageSearchDescription,
      customTitle: l10n.advancedSettingCustomReverseImageSearchLabel,
      customDescription: l10n
          .advancedSettingCustomReverseImageSearchDescription(mode.placeholder),
      addButtonLabel: l10n.advancedSettingAddReverseImageSearchLabel,
      noEnginesText:
          l10n.advancedSettingEnableAtLeastOneReverseImageSearchLabel,
      removeConfirmTitle: l10n.advancedSettingRemoveReverseImageSearchLabel,
    ),
  };

  final String defaultTitle;
  final String defaultDescription;
  final String builtInTitle;
  final String builtInDescription;
  final String customTitle;
  final String customDescription;
  final String addButtonLabel;
  final String noEnginesText;
  final String removeConfirmTitle;
}
