import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/search/data/search_repository.dart';
import 'package:fluxer_app/features/search/domain/failure.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_page.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';
import 'package:fluxer_app/features/search/providers/context_cache_provider.dart';
import 'package:fluxer_app/features/search/providers/repositories_provider.dart';
import 'package:fluxer_app/features/search/providers/results_provider.dart';

import '../../../helpers/open_test_database.dart';

const String _channelId = 'chan_1';

class _ScriptedSearchRepository implements MessageSearchRepository {
  _ScriptedSearchRepository(this.respond);

  final Future<MessageSearchPage> Function(MessageSearchQuery query) respond;
  final List<MessageSearchQuery> queries = <MessageSearchQuery>[];

  @override
  Future<MessageSearchPage> searchMessages(MessageSearchQuery query) {
    queries.add(query);
    return respond(query);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

MessageSearchPage _page({required int page, required int total}) =>
    MessageSearchPage(
      results: <MessageSearchResultEntry>[
        MessageSearchResultEntry(
          message: Message(
            id: '10000000000000000$page',
            channelId: _channelId,
            authorId: '1000000000000000009',
            authorName: 'Author',
            content: 'hello',
            timestamp: DateTime.utc(2024),
          ),
        ),
      ],
      total: total,
      page: page,
      hitsPerPage: 1,
      indexing: false,
    );

DioException _apiError(String message) {
  final RequestOptions options = RequestOptions(path: '/search/messages');
  return DioException(
    requestOptions: options,
    response: Response<Object?>(
      requestOptions: options,
      statusCode: 400,
      data: <String, Object?>{'code': 'INVALID_FORM_BODY', 'message': message},
    ),
    type: DioExceptionType.badResponse,
  );
}

({ProviderContainer container, SearchResultsProvider provider}) _setUp(
  MessageSearchRepository repository,
) {
  final FluxerDatabase database = openTestDatabase();
  addTearDown(database.close);
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(database),
      messageSearchRepositoryProvider.overrideWithValue(repository),
      shouldShowMatureContentGateProvider(
        _channelId,
      ).overrideWith((Ref ref) => Future<bool>.value(false)),
    ],
  );
  addTearDown(container.dispose);
  final SearchResultsProvider provider = searchResultsProvider(
    _channelId,
    null,
  );
  final ProviderSubscription<SearchResultsState> subscription = container
      .listen(provider, (_, _) {});
  addTearDown(subscription.close);
  return (container: container, provider: provider);
}

void main() {
  test('a failed search keeps the server message', () async {
    final setup = _setUp(
      _ScriptedSearchRepository(
        (MessageSearchQuery query) =>
            Future<MessageSearchPage>.error(_apiError('Query too complex')),
      ),
    );

    await setup.container
        .read(setup.provider.notifier)
        .search(rawQuery: 'hello');

    final SearchFailure? failure = setup.container.read(setup.provider).failure;
    expect(failure?.kind, SearchFailureKind.search);
    expect(failure?.serverMessage, 'Query too complex');
  });

  test('a failed search without a server message has no message', () async {
    final setup = _setUp(
      _ScriptedSearchRepository(
        (MessageSearchQuery query) =>
            Future<MessageSearchPage>.error(Exception('offline')),
      ),
    );

    await setup.container
        .read(setup.provider.notifier)
        .search(rawQuery: 'hello');

    final SearchFailure? failure = setup.container.read(setup.provider).failure;
    expect(failure, isNotNull);
    expect(failure?.serverMessage, isNull);
  });

  test('a query with nothing searchable is reported, not sent', () async {
    final _ScriptedSearchRepository repository = _ScriptedSearchRepository(
      (MessageSearchQuery query) async => _page(page: 1, total: 1),
    );
    final setup = _setUp(repository);

    await setup.container
        .read(setup.provider.notifier)
        .search(rawQuery: 'from:');

    final SearchResultsState state = setup.container.read(setup.provider);
    expect(state.isUnsearchable, isTrue);
    expect(state.unsearchableQuery, 'from:');
    expect(state.hasSearched, isTrue);
    expect(repository.queries, isEmpty);
  });

  test('clearing the query resets without an unsearchable state', () async {
    final setup = _setUp(
      _ScriptedSearchRepository(
        (MessageSearchQuery query) async => _page(page: 1, total: 1),
      ),
    );

    await setup.container.read(setup.provider.notifier).search(rawQuery: '');

    final SearchResultsState state = setup.container.read(setup.provider);
    expect(state.isUnsearchable, isFalse);
    expect(state.hasSearched, isFalse);
  });

  test('infinite scroll stops at the API page limit', () async {
    final _ScriptedSearchRepository repository = _ScriptedSearchRepository(
      (MessageSearchQuery query) async =>
          _page(page: query.page, total: kMessageSearchMaxPage + 10),
    );
    final setup = _setUp(repository);
    final SearchResults notifier = setup.container.read(
      setup.provider.notifier,
    );

    await notifier.search(rawQuery: 'hello');
    await notifier.goToPage(kMessageSearchMaxPage - 1);
    expect(setup.container.read(setup.provider).hasMore, isTrue);

    await notifier.loadMore();
    final SearchResultsState state = setup.container.read(setup.provider);
    expect(state.query.page, kMessageSearchMaxPage);
    expect(state.hasMore, isFalse);
    expect(state.reachedPageCap, isTrue);

    await notifier.loadMore();
    expect(repository.queries.last.page, kMessageSearchMaxPage);
  });

  test('pages use the hits per page from the response', () async {
    final setup = _setUp(
      _ScriptedSearchRepository(
        (MessageSearchQuery query) async => _page(page: 1, total: 3),
      ),
    );

    await setup.container
        .read(setup.provider.notifier)
        .search(rawQuery: 'hello');

    final SearchResultsState state = setup.container.read(setup.provider);
    expect(state.hitsPerPage, 1);
    expect(state.totalPages, 3);
  });

  test(
    'a failed page load keeps results and reports a load more failure',
    () async {
      int calls = 0;
      final setup = _setUp(
        _ScriptedSearchRepository((MessageSearchQuery query) {
          calls += 1;
          if (calls == 1) {
            return Future<MessageSearchPage>.value(_page(page: 1, total: 5));
          }
          return Future<MessageSearchPage>.error(_apiError('Try later'));
        }),
      );
      final SearchResults notifier = setup.container.read(
        setup.provider.notifier,
      );

      await notifier.search(rawQuery: 'hello');
      await notifier.loadMore();

      final SearchResultsState state = setup.container.read(setup.provider);
      expect(state.results, hasLength(1));
      expect(state.failure?.kind, SearchFailureKind.loadMore);
      expect(state.failure?.serverMessage, 'Try later');
    },
  );

  test('retrying a failed page load clears the old failure', () async {
    int calls = 0;
    final Completer<MessageSearchPage> retry = Completer<MessageSearchPage>();
    final setup = _setUp(
      _ScriptedSearchRepository((MessageSearchQuery query) {
        calls += 1;
        return switch (calls) {
          1 => Future<MessageSearchPage>.value(_page(page: 1, total: 5)),
          2 => Future<MessageSearchPage>.error(_apiError('Try later')),
          _ => retry.future,
        };
      }),
    );
    final SearchResults notifier = setup.container.read(
      setup.provider.notifier,
    );

    await notifier.search(rawQuery: 'hello');
    await notifier.loadMore();
    final Future<void> retrying = notifier.loadMore();
    await Future<void>.delayed(Duration.zero);

    final SearchResultsState loading = setup.container.read(setup.provider);
    expect(loading.isLoadingMore, isTrue);
    expect(loading.failure, isNull);

    retry.complete(_page(page: 2, total: 5));
    await retrying;
    expect(setup.container.read(setup.provider).failure, isNull);
  });

  test('removing a result drops it from the list and the total', () async {
    final setup = _setUp(
      _ScriptedSearchRepository(
        (MessageSearchQuery query) async => _page(page: 1, total: 1),
      ),
    );
    final SearchResults notifier = setup.container.read(
      setup.provider.notifier,
    );
    await notifier.search(rawQuery: 'hello');

    notifier.removeResult('100000000000000001');

    final SearchResultsState state = setup.container.read(setup.provider);
    expect(state.results, isEmpty);
    expect(state.total, 0);
  });

  test(
    'results are cached per guild and restored on another channel',
    () async {
      final _ScriptedSearchRepository repository = _ScriptedSearchRepository(
        (MessageSearchQuery query) async => _page(page: 1, total: 1),
      );
      final FluxerDatabase database = openTestDatabase();
      addTearDown(database.close);
      final ProviderContainer container = ProviderContainer(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(database),
          messageSearchRepositoryProvider.overrideWithValue(repository),
          shouldShowMatureContentGateProvider(
            _channelId,
          ).overrideWith((Ref ref) => Future<bool>.value(false)),
        ],
      );
      addTearDown(container.dispose);
      final SearchResultsProvider first = searchResultsProvider(
        _channelId,
        'g1',
      );
      final ProviderSubscription<SearchResultsState> firstSub = container
          .listen(first, (_, _) {});
      await container.read(first.notifier).search(rawQuery: 'hello');
      container
          .read(searchContextCacheProvider)
          .storeScrollOffset('guild:g1', 240);
      firstSub.close();

      final SearchResultsState restored = container.read(
        searchResultsProvider('chan_2', 'g1'),
      );
      expect(restored.results, hasLength(1));
      expect(restored.query.rawQuery, 'hello');
      expect(restored.query.channelId, 'chan_2');
      expect(repository.queries, hasLength(1));
      expect(
        container
            .read(searchContextCacheProvider)
            .snapshotFor('guild:g1')
            ?.scrollOffset,
        240,
      );

      expect(
        container.read(searchResultsProvider('chan_3', 'g2')).hasSearched,
        isFalse,
      );
    },
  );

  test('clearing a search drops the cached context', () async {
    final setup = _setUp(
      _ScriptedSearchRepository(
        (MessageSearchQuery query) async => _page(page: 1, total: 1),
      ),
    );
    final SearchResults notifier = setup.container.read(
      setup.provider.notifier,
    );
    await notifier.search(rawQuery: 'hello');
    expect(
      setup.container
          .read(searchContextCacheProvider)
          .snapshotFor('dm:$_channelId'),
      isNotNull,
    );

    await notifier.search(rawQuery: '');

    expect(
      setup.container
          .read(searchContextCacheProvider)
          .snapshotFor('dm:$_channelId'),
      isNull,
    );
  });
}
