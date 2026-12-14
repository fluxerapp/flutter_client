import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/domain/history_entry.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SearchHistoryEntry', () {
    test('falls back to defaults for out-of-range scope and sort', () {
      final SearchHistoryEntry entry =
          SearchHistoryEntry.fromJson(<String, dynamic>{
            'contextKey': 'guild:g1',
            'displayText': 'cats',
            'scopeIndex': 99,
            'sortIndex': -1,
          });
      expect(entry.scope, MessageSearchScopeFilter.current);
      expect(entry.sort, MessageSearchSortFilter.newest);
    });

    test('round-trips extended fields and legacy entries default safely', () {
      const SearchHistoryEntry entry = SearchHistoryEntry(
        contextKey: 'guild:g1:channel:c1',
        displayText: 'from:alice has:image',
        authorId: '1',
        scopeIndex: 2,
        sortIndex: 1,
        contentTypeIndices: <int>[0],
        timestampMs: 123,
        channelIds: <String>['c2'],
        mentionIds: <String>['m1'],
        pinned: true,
        authorTypes: <String>['bot'],
        linkHostname: 'example.com',
        fileName: 'shot',
        fileExtension: 'png',
        dateFilterKey: 'before',
        dateValue: '2024-01-01',
        usersByTag: <String, String>{'alice': '1'},
        channelsByName: <String, String>{'general': 'c2'},
      );

      final SearchHistoryEntry restored = SearchHistoryEntry.fromJson(
        entry.toJson(),
      );

      expect(restored.channelIds, entry.channelIds);
      expect(restored.usersByTag, entry.usersByTag);
      expect(restored.channelsByName, entry.channelsByName);
      expect(restored.pinned, isTrue);

      final SearchHistoryEntry legacy =
          SearchHistoryEntry.fromJson(const <String, dynamic>{
            'contextKey': 'dm:c1',
            'displayText': 'hello',
            'authorId': '',
            'scopeIndex': 0,
            'sortIndex': 0,
            'contentTypeIndices': <int>[],
            'timestampMs': 1,
          });

      expect(legacy.channelIds, isEmpty);
      expect(legacy.usersByTag, isEmpty);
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

    test('round-trips tokens with a display snapshot', () {
      final SearchHistoryEntry entry = entryFor(<SearchToken>[
        const SearchToken(
          kind: SearchTokenKind.from,
          value: userId,
          label: 'Hampus K',
        ),
        const SearchToken(kind: SearchTokenKind.has, value: 'image'),
      ], text: 'cats');

      final SearchHistoryEntry restored = SearchHistoryEntry.fromJson(
        entry.toJson(),
      );

      expect(restored.query.text, 'cats');
      expect(restored.query.tokens, entry.tokens);
      expect(restored.query.tokens.first.label, 'Hampus K');
      expect(restored.displayText, 'from:"Hampus K" has:image cats');
      expect(restored.usersByTag, <String, String>{'Hampus K': userId});
    });

    test('reads a legacy filter-only entry as a user token, not text', () {
      final SearchHistoryEntry legacy =
          SearchHistoryEntry.fromJson(const <String, dynamic>{
            'contextKey': context,
            'displayText': '',
            'authorId': userId,
            'scopeIndex': 0,
            'sortIndex': 0,
            'contentTypeIndices': <int>[],
            'timestampMs': 1,
          });

      expect(legacy.isEmpty, isFalse);
      expect(legacy.query.text, isEmpty);
      expect(legacy.query.tokens, const <SearchToken>[
        SearchToken(kind: SearchTokenKind.from, value: userId),
      ]);
    });

    test('reads typed legacy filters through their hints', () {
      const SearchHistoryEntry legacy = SearchHistoryEntry(
        contextKey: context,
        displayText: 'from:alice in:general has:sound hello link:x.com',
        authorId: '',
        scopeIndex: 0,
        sortIndex: 0,
        contentTypeIndices: <int>[],
        timestampMs: 1,
        usersByTag: <String, String>{'alice': '1'},
        channelsByName: <String, String>{'general': 'c2'},
      );

      final ({String text, List<SearchToken> tokens}) query = legacy.query;

      expect(query.tokens, const <SearchToken>[
        SearchToken(kind: SearchTokenKind.from, value: '1'),
        SearchToken(kind: SearchTokenKind.channel, value: 'c2'),
        SearchToken(kind: SearchTokenKind.has, value: 'sound'),
      ]);
      expect(query.tokens.first.label, 'alice');
      expect(query.text, 'hello link:x.com');
    });
  });
}
