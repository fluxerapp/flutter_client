import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_markdown/src/utils/search_term_highlight.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('finds case-insensitive matches for every term', () {
    expect(
      searchHighlightRanges('Hello hello HELLO', <String>['hello']),
      <({int start, int end})>[
        (start: 0, end: 5),
        (start: 6, end: 11),
        (start: 12, end: 17),
      ],
    );
  });

  test('merges overlapping matches from different terms', () {
    expect(
      searchHighlightRanges('search results', <String>['sear', 'arch res']),
      <({int start, int end})>[(start: 0, end: 10)],
    );
  });

  test('ignores blank terms', () {
    expect(searchHighlightRanges('anything', <String>[' ', '']), isEmpty);
  });

  test('wraps matches in highlighted spans', () {
    const Color color = Color(0x40FFE600);
    final InlineSpan span = highlightSearchTermsSpan(
      'say Hi there',
      const TextStyle(),
      terms: const <String>['hi'],
      backgroundColor: color,
    );
    final List<InlineSpan> children = (span as TextSpan).children!;
    expect(children, hasLength(3));
    expect((children[1] as TextSpan).text, 'Hi');
    expect((children[1] as TextSpan).style?.backgroundColor, color);
    expect((children[0] as TextSpan).style, isNull);
  });

  test('returns a plain span when nothing matches', () {
    expect(
      highlightSearchTermsSpan(
        'nothing',
        const TextStyle(),
        terms: const <String>['xyz'],
        backgroundColor: const Color(0x40FFE600),
      ),
      isA<TextSpan>().having((TextSpan s) => s.text, 'text', 'nothing'),
    );
  });
}
