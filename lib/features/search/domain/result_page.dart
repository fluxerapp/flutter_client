import 'package:fluxer_app/features/search/domain/result_entry.dart';

const int kMessageSearchPageSize = 25;

const int kMessageSearchMaxPage = 400;

class MessageSearchPage {
  const MessageSearchPage({
    required this.results,
    required this.total,
    required this.page,
    required this.hitsPerPage,
    required this.indexing,
  });

  const MessageSearchPage.indexing()
    : results = const <MessageSearchResultEntry>[],
      total = 0,
      page = 1,
      hitsPerPage = kMessageSearchPageSize,
      indexing = true;

  final List<MessageSearchResultEntry> results;
  final int total;
  final int page;
  final int hitsPerPage;
  final bool indexing;

  int get totalPages => messageSearchPageCount(total, hitsPerPage).totalPages;

  bool get isPageCapped => messageSearchPageCount(total, hitsPerPage).capped;

  bool get hasMore {
    if (indexing) {
      return false;
    }
    return page < totalPages;
  }
}

({int totalPages, bool capped}) messageSearchPageCount(
  int total,
  int hitsPerPage,
) {
  final int perPage = hitsPerPage > 0 ? hitsPerPage : kMessageSearchPageSize;
  final int pages = total <= 0 ? 1 : (total + perPage - 1) ~/ perPage;
  return (
    totalPages: pages > kMessageSearchMaxPage ? kMessageSearchMaxPage : pages,
    capped: pages > kMessageSearchMaxPage,
  );
}
