import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/domain/active_filter.dart';
import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/utils/autocomplete.dart';
import 'package:fluxer_app/features/search/utils/date_format.dart';
import 'package:fluxer_app/features/search/utils/tokens.dart';

TextEditingValue _value(String text, [int? cursor]) => TextEditingValue(
  text: text,
  selection: TextSelection.collapsed(offset: cursor ?? text.length),
);

const SearchToken _from = SearchToken(
  kind: SearchTokenKind.from,
  value: '1130650140000000000',
  label: 'Hampus',
);

void main() {
  group('searchActiveFilter', () {
    test('finds the filter word under the cursor', () {
      final SearchActiveFilter? active = searchActiveFilter(
        _value('cats from:ham'),
        isGuildChannel: true,
      );
      expect(active?.kind, SearchTokenKind.from);
      expect(active?.query, 'ham');
      expect(active?.start, 5);
      expect(active?.end, 13);
    });

    test('opens on a bare key and maps on to during', () {
      expect(
        searchActiveFilter(_value('has:'), isGuildChannel: true)?.kind,
        SearchTokenKind.has,
      );
      expect(
        searchActiveFilter(_value('on:2024'), isGuildChannel: true)?.kind,
        SearchTokenKind.during,
      );
    });

    test('ignores plain words, unknown keys and in: outside a guild', () {
      expect(searchActiveFilter(_value('hello'), isGuildChannel: true), isNull);
      expect(
        searchActiveFilter(_value('link:x.com'), isGuildChannel: true),
        isNull,
      );
      expect(
        searchActiveFilter(_value('in:gen'), isGuildChannel: false)?.kind,
        SearchTokenKind.channel,
      );
      expect(
        searchActiveFilter(
          _value('in:gen'),
          isGuildChannel: false,
          hidePersonalInformation: true,
        ),
        isNull,
      );
      expect(
        searchActiveFilter(_value('from:ham cats'), isGuildChannel: true),
        isNull,
      );
    });

    test('uses the word at the cursor, not the last word', () {
      final SearchActiveFilter? active = searchActiveFilter(
        _value('from:ham cats', 7),
        isGuildChannel: true,
      );
      expect(active?.kind, SearchTokenKind.from);
      expect(active?.query, 'ham');
    });
  });

  group('text edits', () {
    test('removing the filter word keeps the rest of the query', () {
      final TextEditingValue next = removeSearchRange(
        _value('cats from:ham dogs'),
        5,
        13,
      );
      expect(next.text, 'cats dogs');
      expect(next.selection.baseOffset, 5);
    });

    test('inserting a filter adds a separating space', () {
      final TextEditingValue next = insertSearchFilterPrefix(
        _value('cats'),
        SearchTokenKind.mentions,
      );
      expect(next.text, 'cats mentions:');
      expect(next.selection.baseOffset, next.text.length);
    });

    test('inserting a filter replaces a half typed one', () {
      final TextEditingValue next = insertSearchFilterPrefix(
        _value('cats from:ha'),
        SearchTokenKind.has,
      );
      expect(next.text, 'cats has:');
    });
  });

  group('tokens', () {
    test('adding a token dedupes and replaces single value filters', () {
      List<SearchToken> tokens = addSearchToken(const <SearchToken>[], _from);
      tokens = addSearchToken(tokens, _from);
      tokens = addSearchToken(
        tokens,
        const SearchToken(kind: SearchTokenKind.before, value: '2024-01-01'),
      );
      tokens = addSearchToken(
        tokens,
        const SearchToken(kind: SearchTokenKind.before, value: '2024-02-01'),
      );
      tokens = addSearchToken(
        tokens,
        const SearchToken(kind: SearchTokenKind.after, value: '2023-12-01'),
      );

      expect(tokens.map((SearchToken t) => t.signature), <String>[
        'from:1130650140000000000',
        'before:2024-02-01',
        'after:2023-12-01',
      ]);
    });

    test('tokens and a tab filter build one API query', () {
      final MessageSearchQuery query = MessageSearchQuery.build(
        channelId: 'c1',
        rawQuery: 'cats',
        chipFilters: searchChipFiltersForTokens(
          const <SearchToken>[
            _from,
            SearchToken(kind: SearchTokenKind.has, value: 'sound'),
            SearchToken(kind: SearchTokenKind.before, value: '2024-02-01'),
            SearchToken(kind: SearchTokenKind.after, value: '2023-12-01'),
          ],
          extra: const <SearchToken>[
            SearchToken(kind: SearchTokenKind.pinned, value: 'true'),
          ],
        ),
      );

      expect(query.parsed.content, 'cats');
      expect(query.parsed.authorIds, <String>['1130650140000000000']);
      expect(query.parsed.has, <String>['sound']);
      expect(query.parsed.pinned, isTrue);
      expect(query.parsed.minId, isNotNull);
      expect(query.parsed.maxId, isNotNull);
    });

    test('serialises tokens for the text based search field', () {
      expect(
        serializeSearchQuery(
          text: 'cats',
          tokens: const <SearchToken>[
            _from,
            SearchToken(
              kind: SearchTokenKind.channel,
              value: 'c2',
              label: 'off topic',
            ),
          ],
        ),
        'from:Hampus in:"off topic" cats',
      );
    });
  });

  group('suggestions', () {
    test('has suggestions match labels and API values', () {
      List<MessageSearchContentFilter> match(String query) =>
          searchHasSuggestions(
            query,
            (MessageSearchContentFilter filter) => filter.name,
          );
      expect(match('').length, MessageSearchContentFilter.values.length);
      expect(match('sound'), <MessageSearchContentFilter>[
        MessageSearchContentFilter.audio,
      ]);
      expect(match('vid'), <MessageSearchContentFilter>[
        MessageSearchContentFilter.video,
      ]);
    });

    test('value suggestions cover pinned and author type', () {
      expect(searchValueSuggestions(SearchTokenKind.pinned, ''), <String>[
        'true',
        'false',
      ]);
      expect(searchValueSuggestions(SearchTokenKind.authorType, 'bo'), <String>[
        'bot',
      ]);
    });

    test('dates parse strictly', () {
      expect(parseSearchDate('2024-2-9'), DateTime(2024, 2, 9));
      expect(parseSearchDate('2024-02-30'), isNull);
      expect(parseSearchDate('yesterday'), isNull);
    });
  });
}
