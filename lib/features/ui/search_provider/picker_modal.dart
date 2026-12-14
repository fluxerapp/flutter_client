import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/category_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/engine.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/features/ui/select/fluxer_select.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_autofocus.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<String?> showSearchProviderPickerModal(
  BuildContext context, {
  required SearchProviderMode mode,
}) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final ProviderContainer container = ProviderScope.containerOf(
    context,
    listen: false,
  );
  final SearchProviderCategoryState category = container
      .read(advancedPreferencesProvider)
      .searchEngines
      .categoryFor(mode);
  if (category.engines.isEmpty) {
    return null;
  }
  final ValueNotifier<String?> selection = ValueNotifier<String?>(
    category.defaultEngine?.id ??
        category.effectiveDefaultEngine?.id ??
        category.engines.first.id,
  );
  final ValueNotifier<bool> submitting = ValueNotifier<bool>(false);
  final _PickerStrings strings = _PickerStrings.of(l10n, mode);
  try {
    return await FluxerModal.show<String>(
      context,
      title: strings.title,
      centered: true,
      useRootNavigator: true,
      builder: (BuildContext dialogContext, VoidCallback _) => _PickerBody(
        mode: mode,
        engines: category.engines,
        selection: selection,
      ),
      actionsBuilder: (void Function([String? result]) pop) => <Widget>[
        FluxerAutofocus(
          child: _ConfirmButton(
            label: strings.confirm,
            selection: selection,
            submitting: submitting,
            engines: category.engines,
            onConfirm: (String engineId) async {
              submitting.value = true;
              try {
                await container
                    .read(advancedPreferencesProvider.notifier)
                    .setSearchProviderDefault(mode: mode, engineId: engineId);
              } finally {
                submitting.value = false;
              }
              pop(engineId);
            },
          ),
        ),
        const SizedBox(height: 8),
        FluxerButton.secondary(onPressed: () => pop(), label: l10n.cancel),
      ],
    );
  } finally {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      selection.dispose();
      submitting.dispose();
    });
  }
}

class _PickerBody extends ConsumerWidget {
  const _PickerBody({
    required this.mode,
    required this.engines,
    required this.selection,
  });

  final SearchProviderMode mode;
  final List<SearchProviderEngine> engines;
  final ValueNotifier<String?> selection;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final _PickerStrings strings = _PickerStrings.of(l10n, mode);
    final String settingsPath = l10n.searchProviderPickerSettingsPath(
      l10n.userSettingsTitle,
      l10n.userSettingsNavAdvanced,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          strings.description(productName, settingsPath),
          style: context.textStyles.bodySmall.copyWith(
            color: context.colors.textSecondary,
            height: 1.4,
          ),
        ),
        SizedBox(height: context.layout.s4),
        ValueListenableBuilder<String?>(
          valueListenable: selection,
          builder: (BuildContext context, String? value, Widget? _) =>
              FluxerSelect<String>(
                label: strings.selectLabel,
                sheetTitle: strings.selectLabel,
                value: value,
                hint: l10n.uiSelectPlaceholder,
                stretch: true,
                useRootNavigator: true,
                items: <FluxerSelectItem<String>>[
                  for (final SearchProviderEngine engine in engines)
                    FluxerSelectItem<String>(
                      value: engine.id,
                      label: engine.name,
                    ),
                ],
                onChanged: (String engineId) => selection.value = engineId,
              ),
        ),
      ],
    );
  }
}

class _ConfirmButton extends StatelessWidget {
  const _ConfirmButton({
    required this.label,
    required this.selection,
    required this.submitting,
    required this.engines,
    required this.onConfirm,
  });

  final String label;
  final ValueNotifier<String?> selection;
  final ValueNotifier<bool> submitting;
  final List<SearchProviderEngine> engines;
  final Future<void> Function(String engineId) onConfirm;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge(<Listenable>[selection, submitting]),
      builder: (BuildContext context, Widget? _) {
        final String? engineId = selection.value;
        final bool known =
            engineId != null &&
            engines.any((SearchProviderEngine engine) => engine.id == engineId);
        return FluxerButton.primary(
          label: label,
          isLoading: submitting.value,
          onPressed: known && !submitting.value
              ? () => unawaited(onConfirm(engineId))
              : null,
        );
      },
    );
  }
}

class _PickerStrings {
  const _PickerStrings({
    required this.title,
    required this.selectLabel,
    required this.confirm,
    required this.description,
  });

  factory _PickerStrings.of(FluxerLocalizations l10n, SearchProviderMode mode) {
    return switch (mode) {
      SearchProviderMode.text => _PickerStrings(
        title: l10n.searchProviderPickerWebSearchTitle,
        selectLabel: l10n.searchProviderPickerWebSearchLabel,
        confirm: l10n.chatMessageSearchWeb,
        description: l10n.searchProviderPickerWebSearchDescription,
      ),
      SearchProviderMode.image => _PickerStrings(
        title: l10n.searchProviderPickerReverseImageTitle,
        selectLabel: l10n.searchProviderPickerReverseImageLabel,
        confirm: l10n.searchProviderPickerSearchAction,
        description: l10n.searchProviderPickerReverseImageDescription,
      ),
      SearchProviderMode.translate => _PickerStrings(
        title: l10n.searchProviderPickerTranslationTitle,
        selectLabel: l10n.searchProviderPickerTranslationLabel,
        confirm: l10n.chatMessageTranslate,
        description: l10n.searchProviderPickerTranslationDescription,
      ),
    };
  }

  final String title;
  final String selectLabel;
  final String confirm;
  final String Function(String productName, String settingsPath) description;
}
