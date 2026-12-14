import 'package:fluxer_app/features/search/domain/token_kind.dart';

class SearchActiveFilter {
  const SearchActiveFilter({
    required this.kind,
    required this.query,
    required this.start,
    required this.end,
  });

  final SearchTokenKind kind;
  final String query;
  final int start;
  final int end;
}
