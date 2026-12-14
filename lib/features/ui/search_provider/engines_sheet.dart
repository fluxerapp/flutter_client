import 'package:fluxer_app/features/settings/domain/search_provider/category_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/engine.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> showSearchProviderEnginesSheet(
  BuildContext context, {
  required String title,
  required SearchProviderCategoryState category,
  required ValueChanged<String> onSelect,
}) {
  final SearchProviderEngine? defaultEngine = category.defaultEngine;
  final List<SearchProviderEngine> engines = <SearchProviderEngine>[
    ?defaultEngine,
    ...category.nonDefaultEnabledEngines,
  ];
  return FluxerBottomSheet.show<void>(
    context,
    title: title,
    useRootNavigator: true,
    variant: FluxerBottomSheetVariant.menu,
    builder: (BuildContext sheetContext, VoidCallback close) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(sheetContext);
      return FluxerBottomSheetContent(
        child: FluxerMenuGroup(
          children: <Widget>[
            for (final SearchProviderEngine engine in engines)
              FluxerBottomSheetMenuItem(
                label: engine.name,
                hint: engine.id == defaultEngine?.id
                    ? l10n.searchProviderDefaultHint
                    : null,
                onTap: () {
                  close();
                  onSelect(engine.id);
                },
              ),
          ],
        ),
      );
    },
  );
}
