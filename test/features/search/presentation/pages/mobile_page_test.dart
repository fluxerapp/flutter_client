import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_preview_tile.dart';
import 'package:fluxer_app/features/members/providers/member_list_subscription_provider.dart';
import 'package:fluxer_app/features/search/domain/failure.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_page.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';
import 'package:fluxer_app/features/search/presentation/pages/mobile_page.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/query/token_field.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/row.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/group_header.dart';
import 'package:fluxer_app/features/search/providers/results_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../helpers/instance_runtime_config_override.dart';
import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/test_l10n.dart';

const String _guildId = 'guild_1';
const String _channelId = 'chan_1';

class _FakeAppearance extends AppearancePreferences {
  @override
  AppearancePreferencesState build() =>
      const AppearancePreferencesState(showFavorites: false);
}

class _SeededSearch extends SearchResults {
  @override
  SearchResultsState build(String channelId, String? guildId) {
    return SearchResultsState(
      query: MessageSearchQuery(
        channelId: channelId,
        guildId: guildId,
        rawQuery: 'hello',
      ),
      hasSearched: true,
      total: 3,
      results: <MessageSearchResultEntry>[
        for (int i = 0; i < 3; i += 1)
          MessageSearchResultEntry(
            guildId: guildId,
            channelName: i == 0 ? 'general' : null,
            message: Message(
              id: '100000000000000000$i',
              channelId: i == 0 ? 'chan_2' : channelId,
              authorId: '1000000000000000009',
              authorName: 'Author',
              content: 'hello $i',
              timestamp: DateTime.utc(2024),
            ),
          ),
      ],
    );
  }
}

class _StaticSearch extends SearchResults {
  _StaticSearch(this.seed);

  final SearchResultsState Function(String channelId, String? guildId) seed;

  @override
  SearchResultsState build(String channelId, String? guildId) =>
      seed(channelId, guildId);

  @override
  Future<void> search({MessageSearchQuery? query, String? rawQuery}) async {}
}

SearchResultsState _seededResults(String channelId, String? guildId) =>
    _SeededSearch().build(channelId, guildId);

ProviderContainer _container(
  FluxerDatabase database, {
  bool seedSearch = false,
  SearchResultsState Function(String channelId, String? guildId)? seed,
}) {
  final List<Override> overrides = <Override>[
    instanceRuntimeConfigOverride(),
    fluxerDatabaseProvider.overrideWithValue(database),
    appearancePreferencesProvider.overrideWith(_FakeAppearance.new),
    memberListDetailsSubscriptionProvider(
      _guildId,
      _channelId,
      true,
    ).overrideWith((ref) {}),
    if (seed != null)
      searchResultsProvider(
        _channelId,
        _guildId,
      ).overrideWith(() => _StaticSearch(seed))
    else if (seedSearch)
      searchResultsProvider(
        _channelId,
        _guildId,
      ).overrideWith(_SeededSearch.new),
  ];
  return ProviderContainer(overrides: overrides);
}

Widget _host(ProviderContainer container, {required Widget child}) {
  final colorTheme = buildDarkColorTheme();
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: Scaffold(body: child),
    ),
  );
}

Future<void> _openPage(WidgetTester tester, ProviderContainer container) async {
  await tester.pumpWidget(
    _host(
      container,
      child: Builder(
        builder: (BuildContext context) => ElevatedButton(
          onPressed: () => showChannelSearchPage(
            context,
            channelId: _channelId,
            guildId: _guildId,
          ),
          child: const Text('Open'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('Open'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('search opens as a full page without a sheet handle', (
    tester,
  ) async {
    final FluxerDatabase database = openTestDatabase();
    final ProviderContainer container = _container(database);
    addTearDown(container.dispose);

    await _openPage(tester, container);

    expect(find.byType(ChannelSearchPage), findsOneWidget);
    expect(find.byType(FluxerDraggableScrollableSheet), findsNothing);
    expect(find.byType(FluxerBottomSheetDragHandle), findsNothing);

    final FluxerLocalizations l10n = FluxerLocalizations.of(
      tester.element(find.byType(ChannelSearchPage)),
    );
    expect(find.byType(AppBar), findsNothing);
    expect(find.byType(ChannelSearchField), findsOneWidget);
    expect(find.text(l10n.channelHeaderSearchFiltersTitle), findsOneWidget);
  });

  testWidgets('search back button pops the page', (tester) async {
    final FluxerDatabase database = openTestDatabase();
    final ProviderContainer container = _container(database);
    addTearDown(container.dispose);

    await _openPage(tester, container);
    expect(find.byType(ChannelSearchPage), findsOneWidget);

    final FluxerLocalizations l10n = FluxerLocalizations.of(
      tester.element(find.byType(ChannelSearchPage)),
    );
    await tester.tap(find.byTooltip(l10n.back));
    await tester.pumpAndSettle();

    expect(find.byType(ChannelSearchPage), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('search results fill a body list view', (tester) async {
    final FluxerDatabase database = openTestDatabase();
    final ProviderContainer container = _container(database, seedSearch: true);
    addTearDown(container.dispose);

    await _openPage(tester, container);

    expect(find.byType(MessagePreviewTile), findsWidgets);
    expect(find.byType(ListView), findsWidgets);
    expect(find.byType(FluxerDraggableScrollableSheet), findsNothing);
  });

  testWidgets('results from several channels get channel headers', (
    tester,
  ) async {
    final FluxerDatabase database = openTestDatabase();
    final ProviderContainer container = _container(database, seedSearch: true);
    addTearDown(container.dispose);

    await _openPage(tester, container);

    final List<String?> labels = tester
        .widgetList<MessagePreviewTile>(find.byType(MessagePreviewTile))
        .map((MessagePreviewTile tile) => tile.label)
        .toList();
    expect(labels, <String?>[null, null, null]);
    expect(
      tester
          .widgetList<ChannelSearchResultGroupHeader>(
            find.byType(ChannelSearchResultGroupHeader, skipOffstage: false),
          )
          .map((ChannelSearchResultGroupHeader header) => header.channelId),
      <String>['chan_2', _channelId],
    );
  });

  testWidgets('a query with nothing to search for explains why', (
    tester,
  ) async {
    final FluxerDatabase database = openTestDatabase();
    final ProviderContainer container = _container(
      database,
      seed: (String channelId, String? guildId) => SearchResultsState(
        query: MessageSearchQuery(
          channelId: channelId,
          guildId: guildId,
          rawQuery: 'zz',
        ),
        hasSearched: true,
        unsearchableQuery: 'zz',
      ),
    );
    addTearDown(container.dispose);

    await _openPage(tester, container);
    await tester.enterText(find.byType(EditableText), 'zz');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(
      find.text(testL10n.channelSearchNothingToSearchTitle),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.channelSearchNothingToSearchBody('zz')),
      findsOneWidget,
    );
  });

  testWidgets('failed searches show the server message', (tester) async {
    final FluxerDatabase database = openTestDatabase();
    final ProviderContainer container = _container(
      database,
      seed: (String channelId, String? guildId) => SearchResultsState(
        query: MessageSearchQuery(
          channelId: channelId,
          guildId: guildId,
          rawQuery: 'zz',
        ),
        hasSearched: true,
        failure: const SearchFailure(
          kind: SearchFailureKind.search,
          serverMessage: 'Slow down',
        ),
      ),
    );
    addTearDown(container.dispose);

    await _openPage(tester, container);
    await tester.enterText(find.byType(EditableText), 'zz');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.channelSearchErrorTitle), findsOneWidget);
    expect(find.text('Slow down'), findsOneWidget);
    expect(find.text(testL10n.channelSearchTryAgain), findsOneWidget);
  });

  testWidgets('failed searches without a server message use the fallback', (
    tester,
  ) async {
    final FluxerDatabase database = openTestDatabase();
    final ProviderContainer container = _container(
      database,
      seed: (String channelId, String? guildId) => SearchResultsState(
        query: MessageSearchQuery(
          channelId: channelId,
          guildId: guildId,
          rawQuery: 'zz',
        ),
        hasSearched: true,
        failure: const SearchFailure(kind: SearchFailureKind.search),
      ),
    );
    addTearDown(container.dispose);

    await _openPage(tester, container);
    await tester.enterText(find.byType(EditableText), 'zz');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.channelSearchErrorFallback), findsOneWidget);
  });

  testWidgets('the last reachable page shows the page limit notice', (
    tester,
  ) async {
    final FluxerDatabase database = openTestDatabase();
    final ProviderContainer container = _container(
      database,
      seed: (String channelId, String? guildId) {
        final SearchResultsState seeded = _seededResults(channelId, guildId);
        return seeded.copyWith(
          query: seeded.query.copyWith(
            rawQuery: 'zz',
            page: kMessageSearchMaxPage,
          ),
          total: kMessageSearchPageSize * (kMessageSearchMaxPage + 5),
          hasMore: false,
        );
      },
    );
    addTearDown(container.dispose);

    await _openPage(tester, container);
    await tester.enterText(find.byType(EditableText), 'zz');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(
      find.text(testL10n.channelSearchPageLimitNotice(kMessageSearchMaxPage)),
      findsOneWidget,
    );
  });

  testWidgets('filter rows inset their icon and modifier evenly', (
    tester,
  ) async {
    final FluxerDatabase database = openTestDatabase();
    final ProviderContainer container = _container(database);
    addTearDown(container.dispose);

    await _openPage(tester, container);

    final double width = tester.getSize(find.byType(ChannelSearchPage)).width;
    final Finder rows = find.byWidgetPredicate(
      (Widget widget) => widget is ChannelSearchSuggestionRow,
    );
    expect(rows, findsWidgets);
    for (final Element row in rows.evaluate()) {
      final Finder rowFinder = find.byWidget(row.widget);
      final Rect icon = tester.getRect(
        find
            .descendant(of: rowFinder, matching: find.byType(PhosphorIcon))
            .first,
      );
      final Rect modifier = tester.getRect(
        find.descendant(of: rowFinder, matching: find.byType(Text)).last,
      );
      expect(width - modifier.right, moreOrLessEquals(icon.left));
    }
  });
}
