import 'package:fluxer_app/features/search/domain/chip_filters.dart';
import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/parsed_params.dart';
import 'package:fluxer_app/features/search/utils/chip_filter_merge.dart';
import 'package:test/test.dart';

void main() {
  group('mergeChipFilters', () {
    test('merges authors, mentions, channels, and has values', () {
      const ParsedSearchParams parsed = ParsedSearchParams(content: 'cats');

      final ParsedSearchParams merged = parsed.mergeChipFilters(
        authorId: 'author-1',
        contentTypes: const <MessageSearchContentFilter>{
          MessageSearchContentFilter.image,
        },
        chips: const SearchChipFilters(
          mentionIds: <String>['mention-1'],
          channelIds: <String>['channel-1'],
          pinned: true,
          authorTypes: <String>['bot'],
          linkHostname: 'example.com',
          fileName: 'screenshot',
          fileExtension: 'png',
          dates: <(String, String)>[('before', '2024-01-15')],
        ),
      );

      expect(merged.content, 'cats');
      expect(merged.authorIds, contains('author-1'));
      expect(merged.mentions, contains('mention-1'));
      expect(merged.channelIds, contains('channel-1'));
      expect(merged.has, contains('image'));
      expect(merged.pinned, isTrue);
      expect(merged.authorTypes, contains('bot'));
      expect(merged.linkHostnames, contains('example.com'));
      expect(merged.attachmentFilenames, contains('screenshot'));
      expect(merged.attachmentExtensions, contains('png'));
      expect(merged.maxId, isNotNull);
    });

    test('maps forward content filter to snapshot', () {
      const ParsedSearchParams parsed = ParsedSearchParams();

      final ParsedSearchParams merged = parsed.mergeChipFilters(
        contentTypes: const <MessageSearchContentFilter>{
          MessageSearchContentFilter.forward,
        },
      );

      expect(merged.has, contains('snapshot'));
    });
  });
}
