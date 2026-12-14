import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/category_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/search_provider/section.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/wide_settings_content_layout.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> showAdvancedSearchProviderSheet(
  BuildContext context,
  SearchProviderMode mode,
) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return FluxerPageSheet.showScrollable<void>(
    context,
    title: switch (mode) {
      SearchProviderMode.text => l10n.advancedSettingSearchEnginesLabel,
      SearchProviderMode.translate => l10n.advancedSettingTranslatorsLabel,
      SearchProviderMode.image => l10n.advancedSettingReverseImageSearchLabel,
    },
    builder: (sheetContext, scrollController, close) {
      return Consumer(
        builder: (context, ref, _) {
          final SearchProviderCategoryState category = ref.watch(
            advancedPreferencesProvider.select(
              (state) => state.searchEngines.categoryFor(mode),
            ),
          );
          return SingleChildScrollView(
            controller: scrollController,
            padding: settingsScrollPadding(sheetContext),
            child: AdvancedSearchProviderSection(
              mode: mode,
              category: category,
            ),
          );
        },
      );
    },
  );
}
