import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';

const int kMaxFavoriteLinksPerAdd = 100;

final RegExp _kScheme = RegExp('https?://', caseSensitive: false);
final RegExp _kSeparatorBeforeScheme = RegExp(
  r'''[,;<>()[\]{}"'`|]+(?=https?://)''',
  caseSensitive: false,
);
final RegExp _kWhitespace = RegExp(r'\s+');
const Set<String> _kTrailing = <String>{
  '.',
  ',',
  ';',
  ':',
  '!',
  '?',
  '"',
  "'",
  '*',
  '_',
  '~',
  '`',
};
const Map<String, String> _kClosers = <String, String>{
  ')': '(',
  ']': '[',
  '}': '{',
  '>': '<',
};

int _count(String text, String char) => char.allMatches(text).length;

String _trimTrailing(String candidate) {
  String text = candidate;
  while (text.isNotEmpty) {
    final String last = text[text.length - 1];
    final String? opener = _kClosers[last];
    if (_kTrailing.contains(last) ||
        (opener != null && _count(text, opener) < _count(text, last))) {
      text = text.substring(0, text.length - 1);
      continue;
    }
    break;
  }
  return text;
}

String? _normalize(String candidate) {
  final Uri? uri = Uri.tryParse(candidate);
  if (uri == null ||
      (uri.scheme != 'http' && uri.scheme != 'https') ||
      uri.host.isEmpty) {
    return null;
  }
  return uri.toString();
}

List<String> parseFavoriteLinks(String text) {
  final Set<String> links = <String>{};
  for (final String token in text.split(_kWhitespace)) {
    for (final String piece in token.split(_kSeparatorBeforeScheme)) {
      final int start = piece.indexOf(_kScheme);
      if (start < 0) {
        continue;
      }
      final String? link = _normalize(_trimTrailing(piece.substring(start)));
      if (link != null) {
        links.add(link);
      }
    }
  }
  return links.toList(growable: false);
}

FavoriteTarget favoriteLinkTarget(String url) => FavoriteTarget(
  source: const FavoriteUrlSource(),
  url: url,
  proxyUrl: url,
  width: 0,
  height: 0,
  contentType: '',
  name: filenameFromUrl(url) ?? '',
  nameGenerated: true,
  isGifv: false,
);
