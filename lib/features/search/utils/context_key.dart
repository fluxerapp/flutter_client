final RegExp _legacyGuildContextPattern = RegExp(r'^guild:([^:]+):channel:.+$');

String searchContextKey({required String channelId, String? guildId}) {
  if (guildId != null && guildId.isNotEmpty) {
    return 'guild:$guildId';
  }
  return 'dm:$channelId';
}

String normalizeSearchContextKey(String key) {
  final RegExpMatch? legacy = _legacyGuildContextPattern.firstMatch(key);
  return legacy == null ? key : 'guild:${legacy.group(1)}';
}
