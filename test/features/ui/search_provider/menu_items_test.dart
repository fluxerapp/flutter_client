import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/category_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/engines_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/search_provider/menu_items.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/core_test_provider_overrides.dart';
import '../../../helpers/test_l10n.dart';

const String _kImageUrl = 'https://example.com/cat.png';

SearchProviderCategoryState _withDefaultAndAlternate() =>
    SearchEnginesState.defaults().reverseImage
        .setEngineEnabled(engineId: 'bing', enabled: true)
        .setDefaultEngine('google_lens');

List<Widget> _menuItems(SearchProviderCategoryState category) =>
    buildSearchProviderMenuItems(
      l10n: testL10n,
      mode: SearchProviderMode.image,
      category: category,
      defaultLabel: testL10n.chatMediaReverseImageSearch,
      icon: PhosphorIconsBold.magnifyingGlass,
      query: _kImageUrl,
      runOnHost: (_) {},
    );

List<Widget> _sheetItems(
  SearchProviderCategoryState category,
  SearchProviderHostRunner runOnHost,
) => buildSearchProviderSheetItems(
  mode: SearchProviderMode.image,
  category: category,
  defaultLabel: testL10n.chatMediaReverseImageSearch,
  icon: PhosphorIconsBold.magnifyingGlass,
  query: _kImageUrl,
  runOnHost: runOnHost,
);

class _FakeAdvancedPreferences extends AdvancedPreferences {
  _FakeAdvancedPreferences(this.reverseImage);

  final SearchProviderCategoryState reverseImage;

  @override
  AdvancedPreferencesState build() => AdvancedPreferencesState(
    searchEngines: SearchEnginesState(reverseImage: reverseImage),
  );
}

void main() {
  group('desktop menu', () {
    test('shows one entry while no default is chosen', () {
      final List<Widget> items = _menuItems(
        SearchEnginesState.defaults().reverseImage.setEngineEnabled(
          engineId: 'bing',
          enabled: true,
        ),
      );
      expect(items, hasLength(1));
      expect(items.single, isA<ContextMenuItem>());
    });

    test('offers other engines next to the default', () {
      final List<Widget> items = _menuItems(_withDefaultAndAlternate());
      expect(items.single, isA<FluxerMenuSubmenuItem>());
    });

    test('is empty when every engine is disabled', () {
      final SearchProviderCategoryState none = SearchEnginesState.defaults()
          .reverseImage
          .setEngineEnabled(engineId: 'google_lens', enabled: false);
      expect(_menuItems(none), isEmpty);
    });
  });

  group('mobile sheet', () {
    test('uses a plain row without other engines', () {
      final List<Widget> items = _sheetItems(
        SearchEnginesState.defaults().reverseImage,
        (_) {},
      );
      expect(items.single, isA<FluxerBottomSheetMenuItem>());
    });

    testWidgets('opens the other engines from the default row', (tester) async {
      final SearchProviderCategoryState category = _withDefaultAndAlternate();
      final colorTheme = buildDarkColorTheme();
      await tester.pumpWidget(
        ProviderScope(
          overrides: coreTestProviderOverrides(
            extra: <Override>[
              advancedPreferencesProvider.overrideWith(
                () => _FakeAdvancedPreferences(category),
              ),
            ],
          ),
          child: MaterialApp(
            navigatorKey: rootNavigatorKey,
            locale: kTestLocale,
            theme: buildFluxerTheme(
              colorTheme: colorTheme,
              textTheme: FluxerTextTheme.fromColors(colorTheme),
              layoutTheme: FluxerLayoutTheme.scaled(),
            ),
            localizationsDelegates: fluxerLocalizationsDelegates,
            supportedLocales: FluxerLocalizations.supportedLocales,
            home: Scaffold(
              body: Builder(
                builder: (BuildContext host) => FluxerMenuGroup(
                  children: _sheetItems(
                    category,
                    (SearchProviderHostTask task) => task(host),
                  ),
                ),
              ),
            ),
          ),
        ),
      );

      expect(find.byType(FluxerBottomSheetSubmenuItem), findsOneWidget);
      await tester.tap(find.text(testL10n.chatMediaReverseImageSearch));
      await tester.pumpAndSettle();

      expect(find.text('Google Lens'), findsOneWidget);
      expect(find.text(testL10n.searchProviderDefaultHint), findsOneWidget);
      await tester.tap(find.text('Bing'));
      await tester.pumpAndSettle();

      expect(
        find.text(
          'https://www.bing.com/images/searchbyimage?cbir=sbi&imgurl=${Uri.encodeComponent(_kImageUrl)}',
        ),
        findsOneWidget,
      );
    });
  });
}
