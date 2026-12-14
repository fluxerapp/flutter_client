import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_page.dart';

void main() {
  group('page count', () {
    test('caps the page count at the API maximum', () {
      final ({int totalPages, bool capped}) count = messageSearchPageCount(
        25 * 500,
        25,
      );

      expect(count.totalPages, kMessageSearchMaxPage);
      expect(count.capped, isTrue);
    });

    test('uses the hits per page from the response', () {
      expect(messageSearchPageCount(30, 10).totalPages, 3);
      expect(messageSearchPageCount(0, 25).totalPages, 1);
    });

    test('stops paging at the API maximum', () {
      const MessageSearchPage page = MessageSearchPage(
        results: <MessageSearchResultEntry>[],
        total: 25 * 500,
        page: kMessageSearchMaxPage,
        hitsPerPage: 25,
        indexing: false,
      );

      expect(page.hasMore, isFalse);
      expect(page.isPageCapped, isTrue);
    });
  });
}
