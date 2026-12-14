enum MessageSearchContentFilter {
  image('image'),
  video('video'),
  audio('sound'),
  file('file'),
  link('link'),
  embed('embed'),
  sticker('sticker'),
  poll('poll'),
  forward('snapshot');

  const MessageSearchContentFilter(this.hasValue);

  final String hasValue;

  static MessageSearchContentFilter? fromHasValue(String value) {
    final String normalized = value.trim().toLowerCase();
    if (normalized == 'forward') {
      return forward;
    }
    for (final MessageSearchContentFilter filter in values) {
      if (filter.hasValue == normalized) {
        return filter;
      }
    }
    return null;
  }
}
