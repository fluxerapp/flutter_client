import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/emoji_picker_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_usage_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/sticker_picker_provider.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sent_expression_usage_provider.g.dart';

final RegExp _messageCodePattern = RegExp(r'```[\s\S]*?```|`[^`\n]*`');
final RegExp _messageCustomEmojiPattern = RegExp(r'<a?:[\w~+-]+:(\d+)>');
final RegExp _messageEmojiShortcodePattern = RegExp(
  r':([^\s:]+):(?::skin-tone-[1-5]:)?',
);

typedef SentMessageEmojis = ({
  List<String> unicodeUsageKeys,
  List<String> customEmojiIds,
});

String? _unicodeEmojiUsageKeyForName(String name) =>
    switch (EmojiRegistry.entryByName(name)) {
      final EmojiEntry entry => unicodeEmojiFavoriteKey(entry),
      null => null,
    };

String? unicodeEmojiUsageKeyForSurrogates(String surrogates) =>
    switch (EmojiRegistry.entryBySurrogates(surrogates) ??
    EmojiRegistry.entryBySurrogates('$surrogates️')) {
      final EmojiEntry entry => unicodeEmojiFavoriteKey(entry),
      null => null,
    };

SentMessageEmojis sentMessageEmojis(String content) {
  final customEmojiIds = <String>[];
  final unicodeUsageKeys = <String>[];
  final String text = content
      .replaceAll(_messageCodePattern, ' ')
      .replaceAllMapped(_messageCustomEmojiPattern, (Match match) {
        customEmojiIds.add(match.group(1)!);
        return ' ';
      });
  final pieces = <String>[];
  var pieceStart = 0;
  var searchFrom = 0;
  while (searchFrom <= text.length) {
    final RegExpMatch? match = _messageEmojiShortcodePattern
        .allMatches(text, searchFrom)
        .firstOrNull;
    if (match == null) {
      break;
    }
    final String name = match.group(1)!;
    final String? key = _unicodeEmojiUsageKeyForName(name);
    if (key == null) {
      searchFrom = match.start + name.length + 1;
      continue;
    }
    unicodeUsageKeys.add(key);
    pieces.add(text.substring(pieceStart, match.start));
    pieceStart = searchFrom = match.end;
  }
  pieces.add(text.substring(pieceStart));
  final String remaining = pieces.join(' ');
  final UnicodeEmojiMatcher? matcher = EmojiRegistry.unicodeEmojiMatcherSync;
  if (matcher != null) {
    for (final (:int start, :int end) in matcher.matches(remaining)) {
      final String? key = unicodeEmojiUsageKeyForSurrogates(
        remaining.substring(start, end),
      );
      if (key != null) {
        unicodeUsageKeys.add(key);
      }
    }
  }
  return (unicodeUsageKeys: unicodeUsageKeys, customEmojiIds: customEmojiIds);
}

@Riverpod(keepAlive: true)
SentExpressionUsage sentExpressionUsage(Ref ref) => SentExpressionUsage(ref);

class SentExpressionUsage {
  SentExpressionUsage(this._ref);

  final Ref _ref;

  Future<void> recordMessage({
    required String content,
    List<String> stickerIds = const <String>[],
    String? favoriteMemeId,
  }) async {
    if (content.isNotEmpty) {
      await EmojiRegistry.ensureLoaded();
      final SentMessageEmojis emojis = sentMessageEmojis(content);
      final List<String?> customKeys = await Future.wait(
        emojis.customEmojiIds.map(_customEmojiUsageKey),
      );
      await _record(ExpressionUsageKind.emoji, [
        ...customKeys.nonNulls,
        ...emojis.unicodeUsageKeys,
      ]);
    }
    final List<String?> stickerKeys = await Future.wait(
      stickerIds.map(_stickerUsageKey),
    );
    await _record(ExpressionUsageKind.sticker, stickerKeys.nonNulls);
    if (favoriteMemeId != null && favoriteMemeId.isNotEmpty) {
      await _record(ExpressionUsageKind.meme, [favoriteMemeId]);
    }
  }

  Future<void> recordReaction({required String name, String? emojiId}) async {
    final String? key;
    if (emojiId != null && emojiId.isNotEmpty) {
      key = await _customEmojiUsageKey(emojiId);
    } else {
      await EmojiRegistry.ensureLoaded();
      key = unicodeEmojiUsageKeyForSurrogates(name);
    }
    if (key == null) {
      return;
    }
    await _record(ExpressionUsageKind.emojiReaction, [key]);
    await _record(ExpressionUsageKind.emoji, [key]);
  }

  Future<String?> _customEmojiUsageKey(String emojiId) async {
    if (!_ref.mounted) {
      return null;
    }
    final GuildEmoji? row = await _ref
        .read(fluxerDatabaseProvider)
        .guildEmojiDao
        .getById(emojiId);
    return row == null
        ? null
        : customEmojiFavoriteKey(GuildEmojiEntry.fromRow(row));
  }

  Future<String?> _stickerUsageKey(String stickerId) async {
    if (!_ref.mounted) {
      return null;
    }
    final GuildSticker? row = await _ref
        .read(fluxerDatabaseProvider)
        .guildStickerDao
        .getById(stickerId);
    return row == null ? null : stickerFavoriteKey(StickerEntry.fromRow(row));
  }

  Future<void> _record(ExpressionUsageKind kind, Iterable<String> keys) =>
      _ref.mounted
      ? _ref.read(expressionUsageProvider(kind).notifier).record(keys)
      : Future<void>.value();
}
