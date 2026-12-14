import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/data/history_repository.dart';
import 'package:fluxer_app/features/search/domain/history_entry.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/utils/context_key.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SearchHistoryRepository', () {
    test('stores and reads entries per context', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final SearchHistoryRepository repository = SearchHistoryRepository(prefs);

      await repository.addEntry(
        const SearchHistoryEntry(
          contextKey: 'guild:g1:channel:c1',
          displayText: 'cats',
          authorId: '',
          scopeIndex: 0,
          sortIndex: 0,
          contentTypeIndices: <int>[],
          timestampMs: 1,
        ),
      );

      expect(
        repository.readForContext('guild:g1:channel:c1').single.displayText,
        'cats',
      );
      expect(repository.readForContext('dm:c9'), isEmpty);
    });
  });

  group('structured recents', () {
    const String context = 'guild:g1:channel:c1';
    const String userId = '1130650140000000000';

    SearchHistoryEntry entryFor(List<SearchToken> tokens, {String text = ''}) =>
        SearchHistoryEntry.fromQuery(
          contextKey: context,
          text: text,
          tokens: tokens,
          scopeIndex: 0,
          sortIndex: 0,
          timestampMs: 1,
        );

    test(
      'keeps distinct filter-only searches and dedupes equal ones',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        final SearchHistoryRepository repository = SearchHistoryRepository(
          await SharedPreferences.getInstance(),
        );

        await repository.addEntry(
          entryFor(<SearchToken>[
            const SearchToken(kind: SearchTokenKind.from, value: userId),
          ]),
        );
        await repository.addEntry(
          entryFor(<SearchToken>[
            const SearchToken(kind: SearchTokenKind.has, value: 'file'),
          ]),
        );
        await repository.addEntry(
          entryFor(<SearchToken>[
            const SearchToken(
              kind: SearchTokenKind.from,
              value: userId,
              label: 'Hampus',
            ),
          ]),
        );
        await repository.addEntry(entryFor(const <SearchToken>[]));

        final List<SearchHistoryEntry> entries = repository.readForContext(
          context,
        );
        expect(entries, hasLength(2));
        expect(entries.first.query.tokens.single.label, 'Hampus');
        expect(entries.last.query.tokens.single.kind, SearchTokenKind.has);

        await repository.removeEntry(entries.first);
        expect(
          repository.readForContext(context).single.query.tokens.single.value,
          'file',
        );
      },
    );

    test(
      'a refinement replaces the entry it narrows and nothing else',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        final SearchHistoryRepository repository = SearchHistoryRepository(
          await SharedPreferences.getInstance(),
        );
        const SearchToken from = SearchToken(
          kind: SearchTokenKind.from,
          value: userId,
        );
        const SearchToken link = SearchToken(
          kind: SearchTokenKind.has,
          value: 'link',
        );
        final SearchHistoryEntry older = entryFor(
          const <SearchToken>[],
          text: 'release',
        );
        final SearchHistoryEntry first = entryFor(const <SearchToken>[from]);
        final SearchHistoryEntry refined = entryFor(const <SearchToken>[
          from,
          link,
        ], text: 'cats');
        final SearchHistoryEntry unrelated = entryFor(const <SearchToken>[
          link,
        ]);

        await repository.addEntry(older);
        await repository.addEntry(first);
        await repository.addEntry(refined, replacing: first);
        expect(
          repository.readForContext(context).map((e) => e.signature),
          <String>[refined.signature, older.signature],
        );

        await repository.addEntry(unrelated, replacing: refined);
        expect(
          repository.readForContext(context).map((e) => e.signature),
          <String>[unrelated.signature, refined.signature, older.signature],
        );
      },
    );

    test('keeps ten entries per context and shares guild history', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final SearchHistoryRepository repository = SearchHistoryRepository(
        await SharedPreferences.getInstance(),
      );
      for (int index = 0; index < 12; index++) {
        await repository.addEntry(
          SearchHistoryEntry.fromQuery(
            contextKey: searchContextKey(
              channelId: 'c${index % 2}',
              guildId: 'g1',
            ),
            text: 'query $index',
            tokens: const <SearchToken>[],
            scopeIndex: 0,
            sortIndex: 0,
            timestampMs: index,
          ),
        );
      }
      await repository.addEntry(
        SearchHistoryEntry.fromQuery(
          contextKey: searchContextKey(channelId: 'dm1'),
          text: 'dm query',
          tokens: const <SearchToken>[],
          scopeIndex: 0,
          sortIndex: 0,
          timestampMs: 99,
        ),
      );

      final List<SearchHistoryEntry> guildEntries = repository.readForContext(
        searchContextKey(channelId: 'c5', guildId: 'g1'),
      );
      expect(guildEntries, hasLength(kSearchHistoryLimit));
      expect(guildEntries.first.query.text, 'query 11');
      expect(guildEntries.last.query.text, 'query 2');
      expect(
        repository
            .readForContext(searchContextKey(channelId: 'dm1'))
            .single
            .query
            .text,
        'dm query',
      );
    });

    test('moves legacy per channel guild entries to the guild', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'channel_search_history_v1':
            '[{"contextKey":"guild:g1:channel:c1","displayText":"cats",'
            '"authorId":"","scopeIndex":0,"sortIndex":0,'
            '"contentTypeIndices":[],"timestampMs":1}]',
      });
      final SearchHistoryRepository repository = SearchHistoryRepository(
        await SharedPreferences.getInstance(),
      );

      expect(
        repository
            .readForContext(searchContextKey(channelId: 'c2', guildId: 'g1'))
            .single
            .displayText,
        'cats',
      );
    });
  });
}
