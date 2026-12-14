import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/domain/chip_filters.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';

void main() {
  group('MessageSearchQuery.build', () {
    test('sort and scope alone do not create search terms', () {
      final MessageSearchQuery query = MessageSearchQuery.build(
        channelId: 'channel-1',
        rawQuery: '',
        uiScope: MessageSearchScopeFilter.all,
        uiSort: MessageSearchSortFilter.oldest,
      );

      expect(query.hasSearchTerms, isFalse);
    });

    test('chip filters create search terms without text', () {
      final MessageSearchQuery query = MessageSearchQuery.build(
        channelId: 'channel-1',
        rawQuery: '',
        chipFilters: const SearchChipFilters(channelIds: <String>['channel-2']),
      );

      expect(query.hasSearchTerms, isTrue);
      expect(query.parsed.channelIds, contains('channel-2'));
    });
  });

  group('highlight terms', () {
    test('collects free text words and exact phrases', () {
      final MessageSearchQuery query = MessageSearchQuery.build(
        channelId: 'channel-1',
        rawQuery: 'hello  world "exact phrase" has:image',
      );

      expect(
        query.highlightTerms,
        containsAll(<String>['hello', 'world', 'exact phrase']),
      );
      expect(query.highlightTerms, isNot(contains('has:image')));
    });
  });
}
