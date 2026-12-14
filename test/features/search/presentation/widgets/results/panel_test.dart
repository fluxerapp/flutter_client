import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/search/domain/context_cache.dart';
import 'package:fluxer_app/features/search/domain/failure.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_page.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/group_header.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/panel.dart';
import 'package:fluxer_app/features/search/providers/context_cache_provider.dart';
import 'package:fluxer_app/features/search/providers/results_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/input_modality_override.dart';
import '../../../../../helpers/instance_runtime_config_override.dart';
import '../../../../../helpers/message_item_test_overrides.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/test_l10n.dart';

const String _channelId = 'chan_a';
const String _guildId = 'guild_1';
const String _blockedUserId = '123456789012345678';

class _StaticSearch extends SearchResults {
  _StaticSearch(this.seed, this.searched);

  final SearchResultsState seed;
  final List<MessageSearchQuery> searched;

  @override
  SearchResultsState build(String channelId, String? guildId) => seed;

  @override
  Future<void> search({MessageSearchQuery? query, String? rawQuery}) async {
    if (query != null) {
      searched.add(query);
    }
  }
}

MessageSearchResultEntry _entry(
  String id,
  String channelId, {
  String authorId = '100000000000000009',
  String content = 'hello world',
}) => MessageSearchResultEntry(
  guildId: _guildId,
  message: Message(
    id: id,
    channelId: channelId,
    authorId: authorId,
    authorName: 'Author',
    content: content,
    timestamp: DateTime(2026, 1, 1, 12),
  ),
);

SearchResultsState _state({
  List<MessageSearchResultEntry> results = const <MessageSearchResultEntry>[],
  int? total,
  int hitsPerPage = kMessageSearchPageSize,
  String rawQuery = 'hello',
  String unsearchable = '',
  SearchFailure? failure,
}) => SearchResultsState(
  query: MessageSearchQuery.build(
    channelId: _channelId,
    guildId: _guildId,
    rawQuery: rawQuery,
  ),
  results: results,
  total: total ?? results.length,
  hitsPerPage: hitsPerPage,
  hasSearched: true,
  unsearchableQuery: unsearchable,
  failure: failure,
);

List<Override> _overrides(
  SearchResultsState seed, {
  SearchContextCache? cache,
  List<MessageSearchQuery>? searched,
}) => <Override>[
  if (cache != null) searchContextCacheProvider.overrideWithValue(cache),
  inputModalityOverride(touch: false),
  fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
  instanceRuntimeConfigOverride(),
  ...messageItemTestProviderOverrides(),
  use12HourTimeFormatProvider.overrideWithValue(false),
  currentUserIdProvider.overrideWithValue('100000000000000001'),
  blockedUserIdsProvider.overrideWithValue(const <String>{_blockedUserId}),
  searchResultsProvider(
    _channelId,
    _guildId,
  ).overrideWith(() => _StaticSearch(seed, searched ?? <MessageSearchQuery>[])),
];

Future<void> _pump(
  WidgetTester tester,
  SearchResultsState seed, {
  SearchContextCache? cache,
  List<MessageSearchQuery>? searched,
}) async {
  final colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      overrides: _overrides(seed, cache: cache, searched: searched),
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Scaffold(
          body: Row(
            children: <Widget>[
              const Spacer(),
              ChannelSearchResultsPanel(
                channelId: _channelId,
                guildId: _guildId,
                onClose: () {},
              ),
            ],
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));
}

bool _hasHighlightedSpan(WidgetTester tester, String text) {
  for (final RenderParagraph paragraph
      in tester.allRenderObjects.whereType<RenderParagraph>()) {
    bool found = false;
    paragraph.text.visitChildren((InlineSpan span) {
      if (span is TextSpan &&
          span.text == text &&
          span.style?.backgroundColor != null) {
        found = true;
      }
      return !found;
    });
    if (found) {
      return true;
    }
  }
  return false;
}

void main() {
  messageItemTestWidgets('results only group consecutive runs per channel', (
    tester,
  ) async {
    await _pump(
      tester,
      _state(
        results: <MessageSearchResultEntry>[
          _entry('100000000000000101', 'chan_a'),
          _entry('100000000000000102', 'chan_b'),
          _entry('100000000000000103', 'chan_a'),
        ],
      ),
    );

    expect(
      tester
          .widgetList<ChannelSearchResultGroupHeader>(
            find.byType(ChannelSearchResultGroupHeader, skipOffstage: false),
          )
          .map((ChannelSearchResultGroupHeader header) => header.channelId),
      <String>['chan_a', 'chan_b', 'chan_a'],
    );
  });

  messageItemTestWidgets('blocked results collapse until revealed', (
    tester,
  ) async {
    await _pump(
      tester,
      _state(
        results: <MessageSearchResultEntry>[
          _entry(
            '100000000000000101',
            _channelId,
            authorId: _blockedUserId,
            content: 'hidden one',
          ),
          _entry(
            '100000000000000102',
            _channelId,
            authorId: _blockedUserId,
            content: 'hidden two',
          ),
        ],
      ),
    );

    expect(find.text(testL10n.chatBlockedMessagesCollapsed(2)), findsOneWidget);
    expect(find.textContaining('hidden one'), findsNothing);

    await tester.tap(find.text(testL10n.chatBlockedMessagesCollapsed(2)));
    await tester.pump();

    expect(
      find.textContaining('hidden one', findRichText: true),
      findsOneWidget,
    );
  });

  messageItemTestWidgets('matching words are highlighted in results', (
    tester,
  ) async {
    await _pump(
      tester,
      _state(
        rawQuery: 'world',
        results: <MessageSearchResultEntry>[
          _entry('100000000000000101', _channelId, content: 'greetings world'),
        ],
      ),
    );

    expect(_hasHighlightedSpan(tester, 'world'), isTrue);
    expect(_hasHighlightedSpan(tester, 'greetings '), isFalse);
  });

  messageItemTestWidgets('header buttons announce the current scope and sort', (
    tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await _pump(
      tester,
      _state(
        results: <MessageSearchResultEntry>[
          _entry('100000000000000101', _channelId),
        ],
      ),
    );

    expect(
      find.bySemanticsLabel(
        testL10n.channelSearchSortStatus(
          testL10n.channelDetailsSearchSortNewest,
        ),
      ),
      findsOneWidget,
    );
    expect(
      find.bySemanticsLabel(
        RegExp('^${RegExp.escape(testL10n.channelSearchScopeStatus(''))}'),
      ),
      findsOneWidget,
    );
    semantics.dispose();
  });

  messageItemTestWidgets('picking a sort reruns the search from page one', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1600, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final List<MessageSearchQuery> searched = <MessageSearchQuery>[];
    await _pump(
      tester,
      _state(
        results: <MessageSearchResultEntry>[
          _entry('100000000000000101', _channelId),
        ],
      ),
      searched: searched,
    );

    await tester.tap(
      find.bySemanticsLabel(
        testL10n.channelSearchSortStatus(
          testL10n.channelDetailsSearchSortNewest,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(testL10n.channelDetailsSearchSortOldest));
    await tester.pumpAndSettle();

    expect(searched.single.uiSort, MessageSearchSortFilter.oldest);
    expect(searched.single.page, 1);
  });

  messageItemTestWidgets(
    'pagination uses the hits per page from the response',
    (tester) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await _pump(
        tester,
        _state(
          total: 30,
          hitsPerPage: 10,
          results: <MessageSearchResultEntry>[
            _entry('100000000000000101', _channelId),
          ],
        ),
      );

      expect(
        find.bySemanticsLabel(testL10n.uiPaginationGoToPage(3)),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(testL10n.uiPaginationGoToPage(4)),
        findsNothing,
      );
      semantics.dispose();
    },
  );

  messageItemTestWidgets('a query with nothing to search for explains why', (
    tester,
  ) async {
    await _pump(tester, _state(rawQuery: 'from:', unsearchable: 'from:'));

    expect(
      find.text(testL10n.channelSearchNothingToSearchTitle),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.channelSearchNothingToSearchBody('from:')),
      findsOneWidget,
    );
  });

  messageItemTestWidgets('search errors show the server message', (
    tester,
  ) async {
    await _pump(
      tester,
      _state(
        failure: const SearchFailure(
          kind: SearchFailureKind.search,
          serverMessage: 'Query too complex',
        ),
      ),
    );

    expect(find.text(testL10n.channelSearchErrorTitle), findsOneWidget);
    expect(find.text('Query too complex'), findsOneWidget);
    expect(find.text(testL10n.channelSearchTryAgain), findsOneWidget);
  });

  messageItemTestWidgets('reopening a search restores its scroll position', (
    tester,
  ) async {
    final SearchResultsState seed = _state(
      results: <MessageSearchResultEntry>[
        for (int i = 10; i < 40; i++) _entry('1000000000000001$i', _channelId),
      ],
    );
    final SearchContextCache cache = SearchContextCache()
      ..storeState('guild:$_guildId', seed)
      ..storeScrollOffset('guild:$_guildId', 120);

    await _pump(tester, seed, cache: cache);

    final ScrollableState scrollable = tester.state<ScrollableState>(
      find.byType(Scrollable).first,
    );
    expect(scrollable.position.pixels, 120);

    scrollable.position.jumpTo(300);
    await tester.pump();
    expect(cache.snapshotFor('guild:$_guildId')?.scrollOffset, 300);
  });
}
