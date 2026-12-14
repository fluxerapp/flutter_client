import 'dart:async';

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
import 'package:fluxer_app/features/settings/utils/search_provider_launcher.dart';
import 'package:fluxer_app/features/ui/search_provider/picker_modal.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/core_test_provider_overrides.dart';
import '../../../helpers/test_l10n.dart';

class _FakeAdvancedPreferences extends AdvancedPreferences {
  _FakeAdvancedPreferences(this.initial);

  final SearchEnginesState initial;

  @override
  AdvancedPreferencesState build() =>
      AdvancedPreferencesState(searchEngines: initial);

  @override
  Future<void> setSearchProviderDefault({
    required SearchProviderMode mode,
    required String engineId,
  }) async {
    final SearchEnginesState engines = state.searchEngines;
    state = state.copyWith(
      searchEngines: engines.updateCategory(
        mode,
        engines.categoryFor(mode).setDefaultEngine(engineId),
      ),
    );
  }
}

Widget _app({
  required SearchEnginesState engines,
  required void Function(BuildContext context) onOpen,
}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: coreTestProviderOverrides(
      extra: <Override>[
        advancedPreferencesProvider.overrideWith(
          () => _FakeAdvancedPreferences(engines),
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
          builder: (BuildContext context) => Center(
            child: TextButton(
              onPressed: () => onOpen(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
}

SearchEnginesState _stateOf(WidgetTester tester) => ProviderScope.containerOf(
  tester.element(find.text('open')),
).read(advancedPreferencesProvider).searchEngines;

void main() {
  testWidgets('confirming saves the pick as the default', (tester) async {
    String? picked;
    await tester.pumpWidget(
      _app(
        engines: SearchEnginesState.defaults(),
        onOpen: (BuildContext context) => unawaited(
          showSearchProviderPickerModal(
            context,
            mode: SearchProviderMode.image,
          ).then((String? id) => picked = id),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(
      find.text(testL10n.searchProviderPickerReverseImageTitle),
      findsOneWidget,
    );
    expect(find.text('Google Lens'), findsOneWidget);

    await tester.tap(find.text(testL10n.searchProviderPickerSearchAction));
    await tester.pumpAndSettle();

    expect(picked, 'google_lens');
    expect(_stateOf(tester).reverseImageSearchEngineId, 'google_lens');
  });

  testWidgets('picking a disabled engine enables it', (tester) async {
    String? picked;
    await tester.pumpWidget(
      _app(
        engines: SearchEnginesState.defaults(),
        onOpen: (BuildContext context) => unawaited(
          showSearchProviderPickerModal(
            context,
            mode: SearchProviderMode.text,
          ).then((String? id) => picked = id),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Google'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('DuckDuckGo').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(testL10n.chatMessageSearchWeb));
    await tester.pumpAndSettle();

    expect(picked, 'duckduckgo');
    final SearchProviderCategoryState text = _stateOf(tester).textSearch;
    expect(text.defaultEngine?.id, 'duckduckgo');
  });

  testWidgets('cancelling keeps the default unset', (tester) async {
    String? picked = 'unset';
    await tester.pumpWidget(
      _app(
        engines: SearchEnginesState.defaults(),
        onOpen: (BuildContext context) => unawaited(
          showSearchProviderPickerModal(
            context,
            mode: SearchProviderMode.translate,
          ).then((String? id) => picked = id),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(
      find.text(testL10n.searchProviderPickerTranslationTitle),
      findsOneWidget,
    );
    await tester.tap(find.text(testL10n.cancel));
    await tester.pumpAndSettle();

    expect(picked, isNull);
    expect(_stateOf(tester).translatorEngineId, isNull);
  });

  testWidgets('searching without a default asks for a provider first', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        engines: SearchEnginesState.defaults(),
        onOpen: (BuildContext context) => unawaited(
          launchSearchProvider(
            context,
            mode: SearchProviderMode.text,
            query: 'hello',
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(
      find.text(testL10n.searchProviderPickerWebSearchTitle),
      findsOneWidget,
    );
    await tester.tap(find.text(testL10n.chatMessageSearchWeb));
    await tester.pumpAndSettle();

    expect(_stateOf(tester).textSearchEngineId, 'google');
    expect(find.text('https://www.google.com/search?q=hello'), findsOneWidget);
  });

  testWidgets('searching with a default skips the picker', (tester) async {
    final SearchEnginesState engines = SearchEnginesState.defaults()
        .mergeSyncedDefaults(textSearchEngineId: 'google');
    await tester.pumpWidget(
      _app(
        engines: engines,
        onOpen: (BuildContext context) => unawaited(
          launchSearchProvider(
            context,
            mode: SearchProviderMode.text,
            query: 'hello',
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(
      find.text(testL10n.searchProviderPickerWebSearchTitle),
      findsNothing,
    );
    expect(find.text('https://www.google.com/search?q=hello'), findsOneWidget);
  });
}
