import 'package:fluxer_app/core/api/api_exception.dart';

enum SearchFailureKind { search, loadMore }

class SearchFailure {
  const SearchFailure({required this.kind, this.serverMessage});

  factory SearchFailure.from(
    Object error, {
    SearchFailureKind kind = SearchFailureKind.search,
  }) {
    final String? message = ApiException.from(error).message?.trim();
    return SearchFailure(
      kind: kind,
      serverMessage: message == null || message.isEmpty ? null : message,
    );
  }

  final SearchFailureKind kind;
  final String? serverMessage;
}
