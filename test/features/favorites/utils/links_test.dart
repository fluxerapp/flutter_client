import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/utils/links.dart';

void main() {
  test('finds links on separate lines, after commas and in text', () {
    expect(
      parseFavoriteLinks(
        'https://a.example/one.gif\n'
        'see https://b.example/two.png, https://c.example/three\n'
        'https://a.example/one.gif',
      ),
      <String>[
        'https://a.example/one.gif',
        'https://b.example/two.png',
        'https://c.example/three',
      ],
    );
  });

  test('splits links glued together by separators', () {
    expect(
      parseFavoriteLinks('https://a.example/1;https://b.example/2'),
      <String>['https://a.example/1', 'https://b.example/2'],
    );
  });

  test('drops trailing punctuation and unbalanced closers', () {
    expect(
      parseFavoriteLinks('(https://a.example/x). https://b.example/(y)'),
      <String>['https://a.example/x', 'https://b.example/(y)'],
    );
  });

  test('ignores text without a web address', () {
    expect(parseFavoriteLinks('ftp://a.example/x and words'), isEmpty);
    expect(parseFavoriteLinks('https://'), isEmpty);
  });

  test('builds a link target named after the file', () {
    expect(
      favoriteLinkTarget('https://a.example/cats/wave.gif').name,
      'wave.gif',
    );
  });
}
