import 'dart:async';

import 'package:flutter/services.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/category_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/engine.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/engines_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/url_template.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/external_links/external_link_handler.dart';
import 'package:fluxer_app/shared/markdown/selection_text_registry.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

FluxerSelectionContextMenuBuilder createSearchSelectionContextMenuBuilder({
  required SearchEnginesState searchEngines,
}) {
  return (BuildContext context, SelectableRegionState state) {
    return AdaptiveTextSelectionToolbar.buttonItems(
      anchors: state.contextMenuAnchors,
      buttonItems: <ContextMenuButtonItem>[
        ...state.contextMenuButtonItems,
        ..._searchContextMenuItems(
          context: context,
          state: state,
          searchEngines: searchEngines,
        ),
      ],
    );
  };
}

List<ContextMenuButtonItem> _searchContextMenuItems({
  required BuildContext context,
  required SelectableRegionState state,
  required SearchEnginesState searchEngines,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <ContextMenuButtonItem>[
    ..._categorySearchItems(
      context: context,
      state: state,
      category: searchEngines.textSearch,
      actionLabel: (SearchProviderEngine engine) =>
          l10n.searchProviderSearchWith(engine.name),
    ),
    ..._categorySearchItems(
      context: context,
      state: state,
      category: searchEngines.translators,
      actionLabel: (SearchProviderEngine engine) =>
          l10n.searchProviderTranslateWith(engine.name),
    ),
  ];
}

List<ContextMenuButtonItem> _categorySearchItems({
  required BuildContext context,
  required SelectableRegionState state,
  required SearchProviderCategoryState category,
  required String Function(SearchProviderEngine engine) actionLabel,
}) {
  final items = <ContextMenuButtonItem>[];
  for (final engine in category.enabledEngines) {
    items.add(
      ContextMenuButtonItem(
        label: actionLabel(engine),
        onPressed: () {
          ContextMenuController.removeAny();
          unawaited(() async {
            final String? selectedText = await _readSelectedText(state);
            if (!context.mounted ||
                selectedText == null ||
                selectedText.trim().isEmpty) {
              return;
            }
            final url = buildSearchProviderUrl(
              urlTemplate: engine.urlTemplate,
              value: selectedText.trim(),
            );
            await handleExternalLinkTap(context, url);
          }());
        },
      ),
    );
  }
  return items;
}

Future<String?> _readSelectedText(SelectableRegionState state) async {
  final String? recorded = selectableRegionText(state)?.trim();
  if (recorded != null && recorded.isNotEmpty) {
    return recorded;
  }
  final ClipboardData? previous = await Clipboard.getData(Clipboard.kTextPlain);
  // No public non-deprecated API reads selection text from SelectableRegionState.
  // ignore: deprecated_member_use
  state.copySelection(SelectionChangedCause.toolbar);
  final ClipboardData? data = await Clipboard.getData(Clipboard.kTextPlain);
  final String? previousText = previous?.text;
  if (previousText != null) {
    await Clipboard.setData(ClipboardData(text: previousText));
  }
  final String? text = data?.text?.trim();
  if (text == null || text.isEmpty) {
    return null;
  }
  return text;
}
