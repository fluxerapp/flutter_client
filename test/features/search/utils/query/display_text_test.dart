import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/domain/segment.dart';
import 'package:fluxer_app/features/search/utils/query/display_text.dart';

void main() {
  group('parseSearchDisplayText', () {
    test('parses plain text', () {
      final segments = parseSearchDisplayText('hello world');
      expect(segments, hasLength(1));
      expect(segments.first.type, SearchSegmentType.text);
      expect(segments.first.display, 'hello world');
    });

    test('parses from filter', () {
      final segments = parseSearchDisplayText('from:alice');
      expect(segments.any((SearchSegment s) => s.filterKey == 'from'), isTrue);
    });

    test('parses author-type and date filters', () {
      final segments = parseSearchDisplayText('author-type:bot on:2024-01-15');
      expect(
        segments.any((SearchSegment s) => s.filterKey == 'author-type'),
        isTrue,
      );
      expect(segments.any((SearchSegment s) => s.filterKey == 'on'), isTrue);
    });

    test('keeps upstream key names and unquotes values', () {
      final segments = parseSearchDisplayText(
        'link:example.com -in:"general chat"',
      );
      expect(segments.any((SearchSegment s) => s.filterKey == 'link'), isTrue);
      final SearchSegment channel = segments.last;
      expect(channel.type, SearchSegmentType.channel);
      expect(channel.filterKey, '-in');
      expect(channel.display, 'general chat');
    });
  });
}
