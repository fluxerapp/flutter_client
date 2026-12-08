import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_search.dart';

typedef _Emoji = ({String name, List<String> keywords});

List<String> _search(
  List<_Emoji> emojis,
  String query, {
  Map<String, int> usage = const {},
}) => searchEmojis<_Emoji>(
  emojis,
  query: query,
  names: (e) => [e.name],
  namesLower: (e) => [e.name.toLowerCase()],
  keywordsLower: (e) => e.keywords,
  usageScore: (e) => usage[e.name] ?? 0,
).map((e) => e.name).toList();

_Emoji _e(String name, [List<String> keywords = const []]) =>
    (name: name, keywords: keywords);

void main() {
  group('emojiMatchesQuery', () {
    bool matches(
      List<String> names,
      String query, [
      List<String> kw = const [],
    ]) => emojiMatchesQuery(namesLower: names, keywordsLower: kw, query: query);

    test('ignores underscores and spaces in names and keywords', () {
      expect(matches(['foo_bar'], 'foobar'), isTrue);
      expect(matches(['big_foo_bar'], 'foo_bar'), isTrue);
      expect(matches(['smile'], 'sm', ['happy face']), isTrue);
      expect(matches(['grin'], 'happyface', ['happy face']), isTrue);
      expect(matches(['x-ray'], 'xray'), isFalse);
    });

    test('only matches dash-led queries by exact name', () {
      expect(matches(['-1'], '-1'), isTrue);
      expect(matches(['-10'], '-1'), isFalse);
    });
  });

  group('emojiHasWholeWordMatch', () {
    test('matches whole words split by underscores or capitals', () {
      expect(
        emojiHasWholeWordMatch('sweat_smile', 'sweat_smile', 'smile'),
        isTrue,
      );
      expect(emojiHasWholeWordMatch('catSmile', 'catsmile', 'smile'), isTrue);
      expect(emojiHasWholeWordMatch('catsmile', 'catsmile', 'smile'), isFalse);
    });

    test('allows a trailing plural s only at a word end', () {
      expect(
        emojiHasWholeWordMatch('cat_smiles', 'cat_smiles', 'smile'),
        isTrue,
      );
      expect(
        emojiHasWholeWordMatch('catsmiles', 'catsmiles', 'smile'),
        isFalse,
      );
    });
  });

  group('searchEmojis', () {
    test(
      'scores exact names, whole words, then prefixes above plain matches',
      () {
        expect(
          _search([
            _e('grimacing_smile_x'),
            _e('smiley'),
            _e('sweat_smile'),
            _e('smile'),
            _e('xsmilex'),
          ], 'smile'),
          ['smile', 'grimacing_smile_x', 'sweat_smile', 'smiley', 'xsmilex'],
        );
      },
    );

    test('boosts heavily used emoji by their usage score', () {
      expect(
        _search(
          [_e('smile'), _e('xsmilex')],
          'smile',
          usage: {'xsmilex': 1000},
        ),
        ['xsmilex', 'smile'],
      );
      expect(
        _search([_e('smile'), _e('xsmilex')], 'smile', usage: {'xsmilex': 100}),
        ['smile', 'xsmilex'],
      );
    });

    test('matches keywords and respects the limit', () {
      expect(
        searchEmojis<_Emoji>(
          [
            _e('grin', ['happy']),
            _e('happy_face'),
            _e('cry'),
          ],
          query: 'happy',
          names: (e) => [e.name],
          namesLower: (e) => [e.name],
          keywordsLower: (e) => e.keywords,
          limit: 1,
        ).map((e) => e.name),
        ['happy_face'],
      );
    });
  });

  group('normalizeEmojiSearchQuery', () {
    test('maps punctuation aliases', () {
      expect(normalizeEmojiSearchQuery('+1'), 'thumbsup');
      expect(normalizeEmojiSearchQuery('-1'), 'thumbsdown');
      expect(normalizeEmojiSearchQuery('?'), 'question');
      expect(normalizeEmojiSearchQuery('!'), 'exclamation');
      expect(normalizeEmojiSearchQuery('!!'), 'bangbang');
      expect(normalizeEmojiSearchQuery('!?'), 'interrobang');
    });

    test('strips wrapping colons', () {
      expect(normalizeEmojiSearchQuery(':smile:'), 'smile');
      expect(normalizeEmojiSearchQuery('::smile::'), 'smile');
    });

    test('converts spaces to underscores', () {
      expect(normalizeEmojiSearchQuery('thumbs up'), 'thumbs_up');
    });

    test('trims and lowercases', () {
      expect(normalizeEmojiSearchQuery('  SMILE  '), 'smile');
    });

    test('returns empty for a colon-only query', () {
      expect(normalizeEmojiSearchQuery('::'), '');
    });
  });
}
