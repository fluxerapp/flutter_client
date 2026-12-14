import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';
import 'package:fluxer_app/features/settings/presentation/sheets/advanced_custom_search_engine_sheet.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../helpers/core_test_provider_overrides.dart';
import '../../../../helpers/test_l10n.dart';

class _FakeAdvancedPreferences extends AdvancedPreferences {
  final List<String> added = <String>[];

  @override
  AdvancedPreferencesState build() => const AdvancedPreferencesState();

  @override
  Future<void> addCustomSearchProvider({
    required SearchProviderMode mode,
    required String name,
    required String urlTemplate,
  }) async {
    added.add(urlTemplate);
  }
}

void main() {
  late _FakeAdvancedPreferences preferences;

  Future<void> openSheet(WidgetTester tester, SearchProviderMode mode) async {
    preferences = _FakeAdvancedPreferences();
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        overrides: coreTestProviderOverrides(
          extra: <Override>[
            advancedPreferencesProvider.overrideWith(() => preferences),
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
              builder: (BuildContext context) => TextButton(
                onPressed: () => unawaited(
                  showAdvancedCustomSearchEngineSheet(context, mode: mode),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Future<void> submit(WidgetTester tester, String url) async {
    await tester.enterText(find.byType(EditableText).at(0), 'Mine');
    await tester.enterText(find.byType(EditableText).at(1), url);
    await tester.tap(
      find.text(testL10n.advancedSettingAddSearchProviderAction),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('rejects a template whose URL is not valid', (tester) async {
    await openSheet(tester, SearchProviderMode.text);
    await submit(tester, 'https://exa mple.com/search?q={query}');

    expect(
      find.text(testL10n.advancedSettingSearchProviderUrlMustBeValid),
      findsOneWidget,
    );
    expect(preferences.added, isEmpty);
  });

  testWidgets('asks for the placeholder of the mode', (tester) async {
    await openSheet(tester, SearchProviderMode.image);
    await submit(tester, 'https://example.com/search?q={query}');

    expect(
      find.text(
        testL10n.advancedSettingSearchProviderUrlMustContainUrl('{url}'),
      ),
      findsOneWidget,
    );
    expect(preferences.added, isEmpty);
  });

  testWidgets('saves a valid template', (tester) async {
    await openSheet(tester, SearchProviderMode.text);
    await submit(tester, 'https://example.com/search?q={query}');

    expect(preferences.added, <String>['https://example.com/search?q={query}']);
  });
}
