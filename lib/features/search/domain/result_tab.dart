import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';

enum SearchResultTab {
  messages(null),
  images(SearchToken(kind: SearchTokenKind.has, value: 'image')),
  pins(SearchToken(kind: SearchTokenKind.pinned, value: 'true')),
  links(SearchToken(kind: SearchTokenKind.has, value: 'link')),
  files(SearchToken(kind: SearchTokenKind.has, value: 'file'));

  const SearchResultTab(this.filter);

  final SearchToken? filter;
}
