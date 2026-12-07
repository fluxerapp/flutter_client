import 'package:fluxer_app/features/chat/providers/pickers/emoji_picker_provider.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_search.dart';

sealed class EmojiAutocompleteResult {
  const EmojiAutocompleteResult();
}

final class UnicodeEmojiResult extends EmojiAutocompleteResult {
  const UnicodeEmojiResult(this.entry);

  final EmojiEntry entry;
}

final class CustomEmojiResult extends EmojiAutocompleteResult {
  const CustomEmojiResult(this.entry);

  final GuildEmojiEntry entry;
}

List<EmojiAutocompleteResult> searchEmojiAutocomplete({
  required String matchedText,
  required List<EmojiEntry> unicode,
  required List<GuildEmojiEntry> custom,
  required int Function(String usageKey) usageScore,
  required int limit,
  Map<String, String> customDisplayNames = const {},
}) => searchEmojis<EmojiAutocompleteResult>(
  [
    for (final EmojiEntry e in unicode) UnicodeEmojiResult(e),
    for (final GuildEmojiEntry e in custom) CustomEmojiResult(e),
  ],
  query: normalizeEmojiSearchQuery(matchedText),
  names: (EmojiAutocompleteResult r) => switch (r) {
    UnicodeEmojiResult(:final entry) => entry.names,
    CustomEmojiResult(:final entry) => <String>[
      customEmojiDisplayName(entry, customDisplayNames),
    ],
  },
  namesLower: (EmojiAutocompleteResult r) => switch (r) {
    UnicodeEmojiResult(:final entry) => entry.namesLower,
    CustomEmojiResult(:final entry) => <String>[
      customEmojiDisplayName(entry, customDisplayNames).toLowerCase(),
    ],
  },
  keywordsLower: (EmojiAutocompleteResult r) => switch (r) {
    UnicodeEmojiResult(:final entry) => entry.keywordsLower,
    CustomEmojiResult() => const <String>[],
  },
  usageScore: (EmojiAutocompleteResult r) => usageScore(switch (r) {
    UnicodeEmojiResult(:final entry) => unicodeEmojiFavoriteKey(entry),
    CustomEmojiResult(:final entry) => customEmojiFavoriteKey(entry),
  }),
  limit: limit,
);
