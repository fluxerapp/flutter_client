import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/shared/utils/search_text_matching.dart';
import 'package:fluxer_app/shared/utils/unicode_confusables.dart';
import 'package:fluxer_app/shared/utils/unicode_normalization.dart';

void main() {
  group('UnicodeNormalization', () {
    const cases = [
      ('\u{c5}ngstr\u{f6}m', 'A\u{30a}ngstro\u{308}m', '\u{c5}ngstr\u{f6}m'),
      ('\u{fb01}anc\u{e9}', '\u{fb01}ance\u{301}', '\u{fb01}anc\u{e9}'),
      (
        '\u{d55c}\u{ad6d}\u{c5b4}',
        '\u{1112}\u{1161}\u{11ab}\u{1100}\u{116e}\u{11a8}\u{110b}\u{1165}',
        '\u{d55c}\u{ad6d}\u{c5b4}',
      ),
      ('e\u{301}\u{323}', 'e\u{323}\u{301}', '\u{1eb9}\u{301}'),
      ('\u{1e16}', 'E\u{304}\u{301}', '\u{1e16}'),
      ('\u{1c5}', '\u{1c5}', '\u{1c5}'),
      ('a\u{324}\u{300}', 'a\u{324}\u{300}', '\u{e0}\u{324}'),
      ('\u{2126}', '\u{3a9}', '\u{3a9}'),
      ('\u{1e9b}\u{323}', '\u{17f}\u{323}\u{307}', '\u{1e9b}\u{323}'),
      ('\u{915}\u{93c}', '\u{915}\u{93c}', '\u{915}\u{93c}'),
    ];

    for (final (input, nfd, nfc) in cases) {
      test('normalizes $input', () {
        expect(unicodeNfd(input), nfd);
        expect(unicodeNfc(input), nfc);
      });
    }
  });

  group('search text matching', () {
    test('ranks suggestions by exact, prefix, word start and fuzzy tiers', () {
      expect(
        rankSearchSuggestions(
          ['general', 'gen-chat', 'off-topic', 'Genesis', 'agent', 'x'],
          'gen',
          (item) => [item],
        ),
        ['general', 'gen-chat', 'Genesis', 'agent'],
      );
    });

    test('ranks name matches before detail matches', () {
      final items = [('alice', 'wonder land'), ('bob', 'land'), ('lan', null)];
      expect(
        rankSearchSuggestions(
          items,
          'lan',
          (item) => [item.$1],
          getDetails: (item) => [?item.$2],
        ).map((item) => item.$1),
        ['lan', 'alice', 'bob'],
      );
    });

    test('returns every item for an empty term', () {
      expect(rankSearchSuggestions(['b', 'a'], '  ', (item) => [item]), [
        'b',
        'a',
      ]);
    });

    test('scores search terms', () {
      expect(scoreSearchTerm('General', SearchTerm('general')), 10);
      expect(scoreSearchTerm('General chat', SearchTerm('gen')), 7);
      expect(scoreSearchTerm('my general', SearchTerm('gen')), 5);
      expect(scoreSearchTerm('chat, general', SearchTerm('general,chat')), 3);
      expect(scoreSearchTerm('gxexn', SearchTerm('gen')), 1);
      expect(scoreSearchTerm('gxexn', SearchTerm('gen'), fuzzy: false), 0);
    });

    test('consumes whole query terms', () {
      final terms = buildSearchTerms('off topic');
      expect(terms, hasLength(3));
      expect(consumeBestSearchTerm('off-topic', terms, fuzzy: true), 7);
      expect(terms, isEmpty);
    });

    test('builds confusable skeletons and strips diacritics', () {
      expect(
        toConfusableSkeleton('\u{210c}ello \u{216c}', unicodeConfusables),
        'hello l',
      );
      expect(
        toConfusableSkeleton('\u{13aa}dmin', unicodeConfusables),
        'adrnin',
      );
      expect(
        toConfusableSkeleton(
          '\u{440}\u{430}\u{443}\u{440}\u{430}l',
          unicodeConfusables,
        ),
        'paypal',
      );
      expect(
        stripCombiningMarks('Cr\u{e8}me Br\u{fb}l\u{e9}e'),
        'Creme Brulee',
      );
    });

    test('fuzzy search keeps character order', () {
      expect(fuzzySearch('abc', 'aXbXc'), isTrue);
      expect(fuzzySearch('abc', 'acb'), isFalse);
    });
  });
}
