import 'dart:async';

import 'package:fluxer_app/core/database/daos/user_preferences_dao.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preference_field.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preferences_dirty.dart';
import 'package:fluxer_app/core/synced_preferences/usage_frecency.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'expression_usage_provider.g.dart';

const String kUnicodeEmojiUsageKeyPrefix = 'unicode:';
const String kCustomEmojiUsageKeyPrefix = 'custom:';

const List<String> kDefaultEmojiUsageKeys = [
  '${kUnicodeEmojiUsageKeyPrefix}thumbsup',
  '${kUnicodeEmojiUsageKeyPrefix}ok_hand',
  '${kUnicodeEmojiUsageKeyPrefix}tada',
  '${kUnicodeEmojiUsageKeyPrefix}heart',
];

final RegExp _digitsOnly = RegExp(r'^\d+$');

String? customEmojiIdFromUsageKey(String key) {
  if (!key.startsWith(kCustomEmojiUsageKeyPrefix)) {
    return null;
  }
  final int lastColon = key.lastIndexOf(':');
  final String emojiId = key.substring(lastColon + 1);
  return lastColon >= kCustomEmojiUsageKeyPrefix.length &&
          _digitsOnly.hasMatch(emojiId)
      ? emojiId
      : null;
}

UsageIdentity? normalizeEmojiUsageKey(String key) {
  if (!isValidUsageKey(key)) {
    return null;
  }
  if (key.startsWith(kUnicodeEmojiUsageKeyPrefix)) {
    final EmojiEntry? entry = EmojiRegistry.entryByName(
      key.substring(kUnicodeEmojiUsageKeyPrefix.length),
    );
    final String canonical = entry == null
        ? key
        : '$kUnicodeEmojiUsageKeyPrefix${entry.primaryName}';
    return (key: canonical, identity: canonical);
  }
  final String? emojiId = customEmojiIdFromUsageKey(key);
  return emojiId == null
      ? null
      : (key: key, identity: '$kCustomEmojiUsageKeyPrefix$emojiId');
}

UsageIdentity? normalizeStickerUsageKey(String key) {
  if (!isValidUsageKey(key)) {
    return null;
  }
  final String stickerId = key.substring(key.lastIndexOf(':') + 1);
  return stickerId.isEmpty ? null : (key: key, identity: stickerId);
}

enum EmojiUsageHistory { general, reaction }

const int _kUsageRankingRefreshMs = 60 * 60 * 1000;

int refreshUsageRankingHourly(Ref ref) {
  final int nowMs = DateTime.now().millisecondsSinceEpoch;
  final Timer refresh = Timer(
    Duration(
      milliseconds: _kUsageRankingRefreshMs - nowMs % _kUsageRankingRefreshMs,
    ),
    ref.invalidateSelf,
  );
  ref.onDispose(refresh.cancel);
  return nowMs;
}

enum ExpressionUsageKind {
  emoji(SyncedPreferenceField.emojiPicker),
  emojiReaction(SyncedPreferenceField.emojiPicker),
  sticker(SyncedPreferenceField.stickerPicker),
  meme(SyncedPreferenceField.memesPicker);

  const ExpressionUsageKind(this.field);

  final SyncedPreferenceField field;

  UsageKeyNormalizer get normalize => switch (this) {
    ExpressionUsageKind.emoji ||
    ExpressionUsageKind.emojiReaction => normalizeEmojiUsageKey,
    ExpressionUsageKind.sticker => normalizeStickerUsageKey,
    ExpressionUsageKind.meme => normalizePlainUsageKey,
  };

  Future<Map<String, UsageEntry>> read(UserPreferencesDao dao, String userId) =>
      switch (this) {
        ExpressionUsageKind.emoji => dao.getEmojiUsage(userId),
        ExpressionUsageKind.emojiReaction => dao.getEmojiReactionUsage(userId),
        ExpressionUsageKind.sticker => dao.getStickerUsage(userId),
        ExpressionUsageKind.meme => dao.getMemeUsage(userId),
      };

  Future<void> write(
    UserPreferencesDao dao,
    String userId,
    Map<String, UsageEntry> usage,
  ) => switch (this) {
    ExpressionUsageKind.emoji => dao.setEmojiUsage(userId, usage),
    ExpressionUsageKind.emojiReaction => dao.setEmojiReactionUsage(
      userId,
      usage,
    ),
    ExpressionUsageKind.sticker => dao.setStickerUsage(userId, usage),
    ExpressionUsageKind.meme => dao.setMemeUsage(userId, usage),
  };

  Future<List<PendingUse>> readPending(UserPreferencesDao dao, String userId) =>
      dao.getPendingExpressionUses(userId, name);

  Future<void> writePending(
    UserPreferencesDao dao,
    String userId,
    List<PendingUse> pending,
  ) => dao.setPendingExpressionUses(userId, name, pending);

  Map<String, UsageEntry> sanitize(Map<String, UsageEntry> usage, int nowMs) =>
      capUsageMap(sanitizeUsageMap(usage, nowMs, normalize));
}

@Riverpod(keepAlive: true)
class ExpressionUsage extends _$ExpressionUsage {
  @override
  Future<Map<String, UsageEntry>> build(ExpressionUsageKind kind) async {
    final String? userId = ref.watch(currentUserIdProvider);
    if (userId == null) {
      return const <String, UsageEntry>{};
    }
    return await kind.read(
      ref.read(fluxerDatabaseProvider).userPreferencesDao,
      userId,
    );
  }

  Future<void> _recording = Future<void>.value();

  Future<void> record(Iterable<String> keys) {
    final List<String> recordedKeys = keys.toList();
    if (recordedKeys.isEmpty) {
      return Future<void>.value();
    }
    return _recording = _recording
        .then<void>((_) {}, onError: (Object _) {})
        .then((_) => _record(recordedKeys));
  }

  Future<void> _record(List<String> recordedKeys) async {
    if (!ref.mounted) {
      return;
    }
    final String? userId = ref.read(currentUserIdProvider);
    if (userId == null) {
      return;
    }
    final UserPreferencesDao dao = ref
        .read(fluxerDatabaseProvider)
        .userPreferencesDao;
    Map<String, UsageEntry> usage = await future;
    final List<PendingUse> pending = await kind.readPending(dao, userId);
    if (!ref.mounted) {
      return;
    }
    if (kind == ExpressionUsageKind.emojiReaction &&
        usage.isEmpty &&
        pending.isEmpty) {
      usage = await ref.read(
        expressionUsageProvider(ExpressionUsageKind.emoji).future,
      );
    }
    final RecordedUses recorded = recordUses(
      usage,
      pending,
      recordedKeys,
      DateTime.now().millisecondsSinceEpoch,
      kind.normalize,
    );
    for (final String key in recorded.invalidKeys) {
      talker.warning('[ExpressionUsage] Ignored invalid ${kind.name} key $key');
    }
    if (recorded.invalidKeys.length == recordedKeys.length || !ref.mounted) {
      return;
    }
    final Map<String, UsageEntry> next = capUsageMap(recorded.usage);
    state = AsyncData<Map<String, UsageEntry>>(next);
    await kind.write(dao, userId, next);
    await kind.writePending(dao, userId, recorded.pending);
    if (ref.mounted) {
      ref.markSyncedDirty(kind.field);
    }
  }
}
