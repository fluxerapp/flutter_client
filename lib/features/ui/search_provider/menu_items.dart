import 'dart:async';

import 'package:fluxer_app/features/settings/domain/search_provider/category_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/engine.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';
import 'package:fluxer_app/features/settings/utils/search_provider_launcher.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/search_provider/engines_sheet.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

typedef SearchProviderHostTask = Future<void> Function(BuildContext host);

typedef SearchProviderHostRunner = void Function(SearchProviderHostTask task);

List<Widget> buildSearchProviderMenuItems({
  required FluxerLocalizations l10n,
  required SearchProviderMode mode,
  required SearchProviderCategoryState category,
  required String defaultLabel,
  required IconData icon,
  required String query,
  required SearchProviderHostRunner runOnHost,
}) {
  final String trimmed = query.trim();
  if (trimmed.isEmpty || category.enabledEngines.isEmpty) {
    return const <Widget>[];
  }
  void launch([String? engineId]) => runOnHost(
    (BuildContext host) => launchSearchProvider(
      host,
      mode: mode,
      query: trimmed,
      engineId: engineId,
    ),
  );

  final SearchProviderEngine? defaultEngine = category.defaultEngine;
  final List<SearchProviderEngine> alternates = defaultEngine == null
      ? const <SearchProviderEngine>[]
      : category.nonDefaultEnabledEngines;
  if (defaultEngine == null || alternates.isEmpty) {
    return <Widget>[
      ContextMenuItem(label: defaultLabel, icon: icon, onTap: launch),
    ];
  }
  return <Widget>[
    FluxerMenuSubmenuItem(
      label: defaultLabel,
      onTriggerSelect: (_) => launch(),
      submenuBuilder: (BuildContext _) => <Widget>[
        FluxerMenuItem(
          label: defaultEngine.name,
          hint: l10n.searchProviderDefaultHint,
          onPressed: () => launch(defaultEngine.id),
        ),
        for (final SearchProviderEngine engine in alternates)
          FluxerMenuItem(
            label: engine.name,
            onPressed: () => launch(engine.id),
          ),
      ],
    ),
  ];
}

List<Widget> buildSearchProviderSheetItems({
  required SearchProviderMode mode,
  required SearchProviderCategoryState category,
  required String defaultLabel,
  required IconData icon,
  required String query,
  required SearchProviderHostRunner runOnHost,
}) {
  final String trimmed = query.trim();
  if (trimmed.isEmpty || category.enabledEngines.isEmpty) {
    return const <Widget>[];
  }
  Future<void> launch(BuildContext host, [String? engineId]) =>
      launchSearchProvider(
        host,
        mode: mode,
        query: trimmed,
        engineId: engineId,
        useRootNavigator: true,
      );

  final bool hasAlternates =
      category.defaultEngine != null &&
      category.nonDefaultEnabledEngines.isNotEmpty;
  if (!hasAlternates) {
    return <Widget>[
      FluxerBottomSheetMenuItem(
        icon: icon,
        label: defaultLabel,
        onTap: () => runOnHost(launch),
      ),
    ];
  }
  return <Widget>[
    FluxerBottomSheetSubmenuItem(
      icon: icon,
      label: defaultLabel,
      onTap: () => runOnHost(
        (BuildContext host) => showSearchProviderEnginesSheet(
          host,
          title: defaultLabel,
          category: category,
          onSelect: (String engineId) {
            if (host.mounted) {
              unawaited(launch(host, engineId));
            }
          },
        ),
      ),
    ),
  ];
}
