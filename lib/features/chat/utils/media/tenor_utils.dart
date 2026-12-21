String buildTenorShareUrl(String tenorSlugId) {
  final normalized = _normalizeTenorSlugId(tenorSlugId) ?? tenorSlugId.trim();
  final path = normalized.startsWith('/')
      ? normalized.substring(1)
      : normalized;
  return 'https://tenor.com/$path';
}

String? extractTenorSlugId(String url) {
  final trimmed = url.trim();
  if (trimmed.isEmpty) {
    return null;
  }

  final parsed = Uri.tryParse(trimmed);
  final host = parsed?.host.toLowerCase();
  if (host == 'tenor.com' || host == 'www.tenor.com') {
    final match = RegExp(
      '^/(?:[a-z]{2}(?:-[a-z]{2})?/)?view/([^/]+)',
      caseSensitive: false,
    ).firstMatch(parsed?.path ?? '');
    final rawSlug = match?.group(1);
    if (rawSlug != null) {
      final slugId = Uri.decodeComponent(rawSlug).trim();
      if (slugId.isNotEmpty) {
        return 'view/$slugId';
      }
    }
    return null;
  }

  return _normalizeTenorSlugId(trimmed);
}

String? _normalizeTenorSlugId(String value) {
  final trimmed = value.trim();
  if (trimmed.isEmpty) {
    return null;
  }

  final withoutLeadingSlash = trimmed.startsWith('/')
      ? trimmed.substring(1)
      : trimmed;
  if (withoutLeadingSlash.toLowerCase().startsWith('view/')) {
    return withoutLeadingSlash.replaceAll(RegExp(r'/+$'), '');
  }

  if (!withoutLeadingSlash.contains('/')) {
    return 'view/${withoutLeadingSlash.replaceAll(RegExp(r'/+$'), '')}';
  }

  return null;
}
