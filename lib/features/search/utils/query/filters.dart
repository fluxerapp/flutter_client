const Set<String> kSearchKnownKeys = <String>{
  'from',
  '-from',
  'mentions',
  '-mentions',
  'in',
  '-in',
  'before',
  'during',
  'on',
  'after',
  'has',
  '-has',
  'pinned',
  'author-type',
  'sort',
  'order',
  'mature',
  'embed-type',
  '-embed-type',
  'embed-provider',
  '-embed-provider',
  'link',
  '-link',
  'filename',
  '-filename',
  'ext',
  '-ext',
  'last',
  'beforeid',
  'afterid',
  'any',
  'scope',
};

const Set<String> _hasValues = <String>{
  'image',
  'sound',
  'video',
  'file',
  'sticker',
  'embed',
  'link',
  'poll',
  'snapshot',
};

const Map<String, String> _hasValueAliases = <String, String>{
  'forward': 'snapshot',
};

const List<String> kSearchAuthorTypeValues = <String>['user', 'bot', 'webhook'];

const Set<String> kSearchEmbedTypeValues = <String>{
  'image',
  'video',
  'sound',
  'article',
};

const Set<String> kSearchSortFields = <String>{'timestamp', 'relevance'};

const Set<String> kSearchSortOrders = <String>{'asc', 'desc'};

const Set<String> _truthyValues = <String>{'true', 'yes', '1'};

const Set<String> _booleanValues = <String>{
  ..._truthyValues,
  'false',
  'no',
  '0',
};

final RegExp _urlScheme = RegExp('^[a-z][a-z0-9+.-]*://', caseSensitive: false);

final RegExp _durationPattern = RegExp(
  r'^(\d+)(ms|s|m|h|d|w)$',
  caseSensitive: false,
);

String normalizeSearchFilterKey(String key) =>
    key.startsWith('-') ? key.substring(1) : key;

String canonicalSearchFilterKey(String key) {
  final String stripped = normalizeSearchFilterKey(key);
  return stripped == 'on' ? 'during' : stripped;
}

bool isDateFilterKey(String key) => switch (normalizeSearchFilterKey(key)) {
  'before' || 'after' || 'on' || 'during' => true,
  _ => false,
};

bool isUserFilterKey(String key) => switch (normalizeSearchFilterKey(key)) {
  'from' || 'mentions' => true,
  _ => false,
};

String normalizeSearchToken(String value) => value.trim().toLowerCase();

String? normalizeSearchHasValue(String value) {
  final String lowered = value.toLowerCase();
  final String? alias = _hasValueAliases[lowered];
  if (alias != null) {
    return alias;
  }
  return _hasValues.contains(lowered) ? lowered : null;
}

bool? parseSearchBoolean(String value) {
  final String normalized = normalizeSearchToken(value);
  if (!_booleanValues.contains(normalized)) {
    return null;
  }
  return _truthyValues.contains(normalized);
}

bool? parseSearchStrictBoolean(String value) =>
    switch (normalizeSearchToken(value)) {
      'true' => true,
      'false' => false,
      _ => null,
    };

String? normalizeSearchHostname(String input) {
  final String trimmed = input.trim();
  if (trimmed.isEmpty) {
    return null;
  }
  final String candidate = _urlScheme.hasMatch(trimmed)
      ? trimmed
      : 'https://$trimmed';
  final String? hostname = Uri.tryParse(candidate)?.host.trim().toLowerCase();
  if (hostname != null && hostname.isNotEmpty) {
    return hostname;
  }
  final String fallback = trimmed
      .replaceFirst(_urlScheme, '')
      .split(RegExp('[/?#]'))
      .first
      .trim()
      .toLowerCase();
  return fallback.isEmpty ? null : fallback;
}

String? normalizeSearchExtension(String input) {
  final String normalized = input
      .trim()
      .replaceFirst(RegExp(r'^\.+'), '')
      .toLowerCase();
  return normalized.isEmpty ? null : normalized;
}

Duration? parseSearchDuration(String input) {
  final RegExpMatch? match = _durationPattern.firstMatch(input.trim());
  if (match == null) {
    return null;
  }
  final int amount = int.parse(match.group(1)!);
  return switch (match.group(2)!.toLowerCase()) {
    'ms' => Duration(milliseconds: amount),
    's' => Duration(seconds: amount),
    'm' => Duration(minutes: amount),
    'h' => Duration(hours: amount),
    'd' => Duration(days: amount),
    'w' => Duration(days: amount * 7),
    _ => null,
  };
}
