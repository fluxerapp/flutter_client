import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/daos/user_preferences_dao.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_field_adapter.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preference_field.dart';
import 'package:fluxer_app/core/synced_preferences/fields/expression_picker_sync_helpers.dart';
import 'package:fluxer_app/core/synced_preferences/generated/fluxer/user/preferences/v1/pickers.pb.dart'
    as pickers_pb;
import 'package:fluxer_app/core/synced_preferences/generated/fluxer/user/preferences/v1/preferences.pb.dart'
    as pb;
import 'package:fluxer_app/core/synced_preferences/usage_frecency.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_picker_preferences_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_usage_provider.dart';
import 'package:protobuf/protobuf.dart' as $pb;

const Duration kExpressionPickerPushDebounce = Duration(milliseconds: 1500);

class ExpressionPickerSyncedLocalState {
  const ExpressionPickerSyncedLocalState({
    required this.favoriteKeys,
    required this.collapsedCategoryIds,
    this.usage = const <String, UsageEntry>{},
    this.reactionUsage = const <String, UsageEntry>{},
    this.pendingUses = const <PendingUse>[],
    this.pendingReactionUses = const <PendingUse>[],
  });

  final List<String> favoriteKeys;
  final List<String> collapsedCategoryIds;
  final Map<String, UsageEntry> usage;
  final Map<String, UsageEntry> reactionUsage;
  final List<PendingUse> pendingUses;
  final List<PendingUse> pendingReactionUses;

  ExpressionPickerSyncedLocalState copyWith({
    List<String>? favoriteKeys,
    List<String>? collapsedCategoryIds,
    Map<String, UsageEntry>? usage,
    Map<String, UsageEntry>? reactionUsage,
  }) => ExpressionPickerSyncedLocalState(
    favoriteKeys: favoriteKeys ?? this.favoriteKeys,
    collapsedCategoryIds: collapsedCategoryIds ?? this.collapsedCategoryIds,
    usage: usage ?? this.usage,
    reactionUsage: reactionUsage ?? this.reactionUsage,
    pendingUses: pendingUses,
    pendingReactionUses: pendingReactionUses,
  );

  static const empty = ExpressionPickerSyncedLocalState(
    favoriteKeys: [],
    collapsedCategoryIds: [],
  );
}

class _ExpressionPickerPersistence {
  const _ExpressionPickerPersistence({
    required this.readFavoriteKeys,
    required this.writeFavoriteKeys,
    required this.readCollapsedCategories,
    required this.writeCollapsedCategories,
    required this.invalidateProviders,
  });

  final Future<List<String>> Function(UserPreferencesDao dao, String userId)
  readFavoriteKeys;
  final Future<void> Function(
    UserPreferencesDao dao,
    String userId,
    List<String> keys,
  )
  writeFavoriteKeys;
  final Future<List<String>> Function(UserPreferencesDao dao, String userId)
  readCollapsedCategories;
  final Future<void> Function(
    UserPreferencesDao dao,
    String userId,
    List<String> categories,
  )
  writeCollapsedCategories;
  final void Function(Ref ref) invalidateProviders;
}

typedef _ProtoLists = ({
  List<String> favorites,
  List<String> collapsed,
  Map<String, pickers_pb.UsageStat> usage,
  Map<String, pickers_pb.UsageStat>? reactionUsage,
});

class _ExpressionPickerWireCodec {
  const _ExpressionPickerWireCodec({
    required this.hasField,
    required this.read,
    required this.create,
    required this.lists,
  });

  final bool Function(pb.SyncedPreferences wire) hasField;
  final $pb.GeneratedMessage Function(pb.SyncedPreferences wire) read;
  final $pb.GeneratedMessage Function() create;
  final _ProtoLists Function($pb.GeneratedMessage proto) lists;
}

class _ExpressionPickerSyncedField
    extends SyncedFieldAdapter<ExpressionPickerSyncedLocalState> {
  _ExpressionPickerSyncedField(
    this._ref, {
    required this.usageKind,
    required this._favoriteKeyNormalizer,
    required this._persistence,
    required this._wireCodec,
    this.reactionUsageKind,
  });

  final Ref _ref;
  final ExpressionUsageKind usageKind;
  final ExpressionUsageKind? reactionUsageKind;
  final List<String> Function(Iterable<String> keys) _favoriteKeyNormalizer;
  final _ExpressionPickerPersistence _persistence;
  final _ExpressionPickerWireCodec _wireCodec;

  @override
  SyncedPreferenceField get field => usageKind.field;

  @override
  Duration get pushDebounce => kExpressionPickerPushDebounce;

  @override
  bool get keepsUnpushedEditsAcrossLaunches => true;

  @override
  ExpressionPickerSyncedLocalState readLocal() {
    throw UnsupportedError('Use readLocalValue for expression pickers');
  }

  @override
  Future<ExpressionPickerSyncedLocalState> readLocalValue() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) {
      return ExpressionPickerSyncedLocalState.empty;
    }
    final dao = _ref.read(fluxerDatabaseProvider).userPreferencesDao;
    final ExpressionUsageKind? reactionKind = reactionUsageKind;
    return _normalize(
      ExpressionPickerSyncedLocalState(
        favoriteKeys: await _persistence.readFavoriteKeys(dao, userId),
        collapsedCategoryIds: await _persistence.readCollapsedCategories(
          dao,
          userId,
        ),
        usage: await usageKind.read(dao, userId),
        reactionUsage: reactionKind == null
            ? const <String, UsageEntry>{}
            : await reactionKind.read(dao, userId),
        pendingUses: await usageKind.readPending(dao, userId),
        pendingReactionUses: reactionKind == null
            ? const <PendingUse>[]
            : await reactionKind.readPending(dao, userId),
      ),
    );
  }

  @override
  Future<void> applyRemote(ExpressionPickerSyncedLocalState value) async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) {
      return;
    }
    final normalized = _normalize(value);
    final dao = _ref.read(fluxerDatabaseProvider).userPreferencesDao;
    await _persistence.writeFavoriteKeys(dao, userId, normalized.favoriteKeys);
    await _persistence.writeCollapsedCategories(
      dao,
      userId,
      normalized.collapsedCategoryIds,
    );
    await usageKind.write(dao, userId, normalized.usage);
    _ref.invalidate(expressionUsageProvider(usageKind));
    final ExpressionUsageKind? reactionKind = reactionUsageKind;
    if (reactionKind != null) {
      await reactionKind.write(dao, userId, normalized.reactionUsage);
      _ref.invalidate(expressionUsageProvider(reactionKind));
    }
    _persistence.invalidateProviders(_ref);
  }

  @override
  Future<bool> didLoadServerCopy() async {
    final ExpressionUsageKind? reactionKind = reactionUsageKind;
    final userId = _ref.read(currentUserIdProvider);
    if (reactionKind == null || userId == null) {
      return false;
    }
    final dao = _ref.read(fluxerDatabaseProvider).userPreferencesDao;
    var changed = false;
    Map<String, UsageEntry> usage = await usageKind.read(dao, userId);
    if (usage.isEmpty && (await usageKind.readPending(dao, userId)).isEmpty) {
      usage = recordUses(
        const {},
        const [],
        kDefaultEmojiUsageKeys,
        DateTime.now().millisecondsSinceEpoch,
        usageKind.normalize,
      ).usage;
      await usageKind.write(dao, userId, usage);
      _ref.invalidate(expressionUsageProvider(usageKind));
      changed = true;
    }
    if ((await reactionKind.read(dao, userId)).isEmpty &&
        (await reactionKind.readPending(dao, userId)).isEmpty &&
        usage.isNotEmpty) {
      await reactionKind.write(dao, userId, usage);
      _ref.invalidate(expressionUsageProvider(reactionKind));
      changed = true;
    }
    return changed;
  }

  @override
  Future<void> didPush(pb.SyncedPreferences pushed) async {
    final userId = _ref.read(currentUserIdProvider);
    final ExpressionPickerSyncedLocalState? remote = readFromProto(pushed);
    if (userId == null || remote == null) {
      return;
    }
    final dao = _ref.read(fluxerDatabaseProvider).userPreferencesDao;
    Future<void> prune(
      ExpressionUsageKind kind,
      Map<String, UsageEntry> pushedUsage,
    ) async {
      final List<PendingUse> pending = await kind.readPending(dao, userId);
      if (pending.isEmpty) {
        return;
      }
      await kind.writePending(
        dao,
        userId,
        prunePushedUses(pending, pushedUsage, kind.normalize),
      );
    }

    await prune(usageKind, remote.usage);
    final ExpressionUsageKind? reactionKind = reactionUsageKind;
    if (reactionKind != null) {
      await prune(reactionKind, remote.reactionUsage);
    }
  }

  @override
  ExpressionPickerSyncedLocalState? readFromProto(
    pb.SyncedPreferences message,
  ) {
    if (!_wireCodec.hasField(message)) {
      return null;
    }
    return _fromProto(_wireCodec.read(message));
  }

  @override
  $pb.GeneratedMessage? readWireSubMessage(pb.SyncedPreferences wire) {
    return _wireCodec.hasField(wire) ? _wireCodec.read(wire) : null;
  }

  @override
  $pb.GeneratedMessage toProtoMessage(ExpressionPickerSyncedLocalState local) {
    return _toProto(_normalize(local), _wireCodec.create());
  }

  @override
  $pb.GeneratedMessage toProtoMessageForPush(
    ExpressionPickerSyncedLocalState local, {
    $pb.GeneratedMessage? wireSubMessage,
  }) {
    final proto = _wireCodec.create();
    if (wireSubMessage != null) {
      proto.mergeFromMessage(wireSubMessage);
    }
    return _toProto(_normalize(local), proto);
  }

  @override
  bool statesEqual(
    ExpressionPickerSyncedLocalState a,
    ExpressionPickerSyncedLocalState b,
  ) {
    final int nowMs = DateTime.now().millisecondsSinceEpoch;
    final left = _normalize(a, nowMs: nowMs);
    final right = _normalize(b, nowMs: nowMs);
    return expressionPickerStringListsEqual(
          left.favoriteKeys,
          right.favoriteKeys,
        ) &&
        expressionPickerStringListsEqual(
          left.collapsedCategoryIds,
          right.collapsedCategoryIds,
        ) &&
        usageMapsEqual(left.usage, right.usage) &&
        usageMapsEqual(left.reactionUsage, right.reactionUsage);
  }

  @override
  ExpressionPickerSyncedLocalState mergeRemote({
    required ExpressionPickerSyncedLocalState local,
    required ExpressionPickerSyncedLocalState remote,
  }) => _rebaseUsage(local, remote);

  @override
  ExpressionPickerSyncedLocalState mergeForMigration({
    required ExpressionPickerSyncedLocalState local,
    required ExpressionPickerSyncedLocalState remote,
  }) {
    return _normalize(
      local.copyWith(
        usage: mergeSavedUsage(local.usage, remote.usage, usageKind.normalize),
        reactionUsage: mergeSavedUsage(
          local.reactionUsage,
          remote.reactionUsage,
          usageKind.normalize,
        ),
      ),
    );
  }

  @override
  ExpressionPickerSyncedLocalState mergeProtectedInbound({
    required ExpressionPickerSyncedLocalState local,
    required ExpressionPickerSyncedLocalState remote,
    required ExpressionPickerSyncedLocalState? baseline,
  }) {
    final ExpressionPickerSyncedLocalState base =
        baseline ?? ExpressionPickerSyncedLocalState.empty;
    return _rebaseUsage(local, remote).copyWith(
      favoriteKeys: mergeExpressionPickerListsThreeWay(
        local: local.favoriteKeys,
        remote: remote.favoriteKeys,
        baseline: base.favoriteKeys,
      ),
      collapsedCategoryIds: mergeExpressionPickerListsThreeWay(
        local: local.collapsedCategoryIds,
        remote: remote.collapsedCategoryIds,
        baseline: base.collapsedCategoryIds,
      ),
    );
  }

  @override
  bool hasInboundUpdatesWhileProtected(
    ExpressionPickerSyncedLocalState local,
    ExpressionPickerSyncedLocalState remote,
  ) => true;

  @override
  bool verifyRoundtrip(ExpressionPickerSyncedLocalState candidate) {
    final normalized = _normalize(candidate);
    return statesEqual(
      normalized,
      _fromProto(_toProto(normalized, _wireCodec.create())),
    );
  }

  @override
  bool hasLocalData(ExpressionPickerSyncedLocalState local) {
    final normalized = _normalize(local);
    return normalized.favoriteKeys.isNotEmpty ||
        normalized.collapsedCategoryIds.isNotEmpty ||
        normalized.usage.isNotEmpty ||
        normalized.reactionUsage.isNotEmpty;
  }

  @override
  ExpressionPickerSyncedLocalState? clearedRemoteValue() {
    return ExpressionPickerSyncedLocalState.empty;
  }

  ExpressionPickerSyncedLocalState _rebaseUsage(
    ExpressionPickerSyncedLocalState local,
    ExpressionPickerSyncedLocalState remote,
  ) => _normalize(
    local.copyWith(
      favoriteKeys: remote.favoriteKeys,
      collapsedCategoryIds: remote.collapsedCategoryIds,
      usage: replayPendingUses(
        remote.usage,
        local.pendingUses,
        usageKind.normalize,
      ),
      reactionUsage: reactionUsageKind == null
          ? const <String, UsageEntry>{}
          : replayPendingUses(
              remote.reactionUsage,
              local.pendingReactionUses,
              usageKind.normalize,
            ),
    ),
  );

  ExpressionPickerSyncedLocalState _normalize(
    ExpressionPickerSyncedLocalState state, {
    int? nowMs,
  }) {
    final int now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
    final Map<String, UsageEntry> usage = usageKind.sanitize(state.usage, now);
    return ExpressionPickerSyncedLocalState(
      favoriteKeys: _favoriteKeyNormalizer(state.favoriteKeys),
      collapsedCategoryIds: normalizeCollapsedPickerCategoryIds(
        state.collapsedCategoryIds,
      ),
      usage: usage,
      reactionUsage: reactionUsageKind == null
          ? const <String, UsageEntry>{}
          : state.reactionUsage.isEmpty
          ? usage
          : usageKind.sanitize(state.reactionUsage, now),
      pendingUses: state.pendingUses,
      pendingReactionUses: state.pendingReactionUses,
    );
  }

  ExpressionPickerSyncedLocalState _fromProto($pb.GeneratedMessage proto) {
    final lists = _wireCodec.lists(proto);
    final int nowMs = DateTime.now().millisecondsSinceEpoch;
    final Map<String, UsageEntry> usage = readUsageMap(
      lists.usage,
      nowMs,
      usageKind.normalize,
    );
    final Map<String, pickers_pb.UsageStat>? reactionWire = lists.reactionUsage;
    return _normalize(
      ExpressionPickerSyncedLocalState(
        favoriteKeys: lists.favorites,
        collapsedCategoryIds: lists.collapsed,
        usage: usage,
        reactionUsage: reactionWire == null
            ? const <String, UsageEntry>{}
            : readUsageMap(reactionWire, nowMs, usageKind.normalize),
      ),
      nowMs: nowMs,
    );
  }

  $pb.GeneratedMessage _toProto(
    ExpressionPickerSyncedLocalState local,
    $pb.GeneratedMessage proto,
  ) {
    final lists = _wireCodec.lists(proto);
    lists.favorites
      ..clear()
      ..addAll(local.favoriteKeys);
    lists.collapsed
      ..clear()
      ..addAll(local.collapsedCategoryIds);
    writeUsageMapToWire(lists.usage, local.usage);
    final Map<String, pickers_pb.UsageStat>? reactionWire = lists.reactionUsage;
    if (reactionWire != null) {
      writeUsageMapToWire(reactionWire, local.reactionUsage);
    }
    return proto;
  }
}

class EmojiPickerSyncedField extends _ExpressionPickerSyncedField {
  EmojiPickerSyncedField(super._ref)
    : super(
        usageKind: ExpressionUsageKind.emoji,
        reactionUsageKind: ExpressionUsageKind.emojiReaction,
        favoriteKeyNormalizer: normalizeExpressionPickerStringList,
        persistence: _ExpressionPickerPersistence(
          readFavoriteKeys: (dao, userId) => dao.getFavoriteEmojiKeys(userId),
          writeFavoriteKeys: (dao, userId, keys) =>
              dao.setFavoriteEmojiKeys(userId, keys),
          readCollapsedCategories: (dao, userId) =>
              dao.getCollapsedEmojiPickerCategories(userId),
          writeCollapsedCategories: (dao, userId, categories) =>
              dao.setCollapsedEmojiPickerCategories(userId, categories),
          invalidateProviders: (ref) => ref
            ..invalidate(favoriteEmojiKeysProvider)
            ..invalidate(collapsedEmojiPickerCategoriesProvider),
        ),
        wireCodec: _ExpressionPickerWireCodec(
          hasField: (wire) => wire.hasEmojiPicker(),
          read: (wire) => wire.emojiPicker,
          create: pickers_pb.EmojiPickerState.new,
          lists: (proto) => switch (proto as pickers_pb.EmojiPickerState) {
            final state => (
              favorites: state.favoriteEmojiIds,
              collapsed: state.collapsedCategoryIds,
              usage: state.usage,
              reactionUsage: state.reactionUsage,
            ),
          },
        ),
      );
}

class StickerPickerSyncedField extends _ExpressionPickerSyncedField {
  StickerPickerSyncedField(super._ref)
    : super(
        usageKind: ExpressionUsageKind.sticker,
        favoriteKeyNormalizer: normalizeStickerFavoriteKeys,
        persistence: _ExpressionPickerPersistence(
          readFavoriteKeys: (dao, userId) => dao.getFavoriteStickerKeys(userId),
          writeFavoriteKeys: (dao, userId, keys) =>
              dao.setFavoriteStickerKeys(userId, keys),
          readCollapsedCategories: (dao, userId) =>
              dao.getCollapsedStickerPickerCategories(userId),
          writeCollapsedCategories: (dao, userId, categories) =>
              dao.setCollapsedStickerPickerCategories(userId, categories),
          invalidateProviders: (ref) => ref
            ..invalidate(favoriteStickerKeysProvider)
            ..invalidate(collapsedStickerPickerCategoriesProvider),
        ),
        wireCodec: _ExpressionPickerWireCodec(
          hasField: (wire) => wire.hasStickerPicker(),
          read: (wire) => wire.stickerPicker,
          create: pickers_pb.StickerPickerState.new,
          lists: (proto) => switch (proto as pickers_pb.StickerPickerState) {
            final state => (
              favorites: state.favoriteStickerIds,
              collapsed: state.collapsedCategoryIds,
              usage: state.usage,
              reactionUsage: null,
            ),
          },
        ),
      );
}

class MemesPickerSyncedField extends _ExpressionPickerSyncedField {
  MemesPickerSyncedField(super._ref)
    : super(
        usageKind: ExpressionUsageKind.meme,
        favoriteKeyNormalizer: normalizeExpressionPickerStringList,
        persistence: _ExpressionPickerPersistence(
          readFavoriteKeys: (dao, userId) => dao.getFavoriteMemeIds(userId),
          writeFavoriteKeys: (dao, userId, ids) =>
              dao.setFavoriteMemeIds(userId, ids),
          readCollapsedCategories: (dao, userId) =>
              dao.getCollapsedMemePickerCategories(userId),
          writeCollapsedCategories: (dao, userId, categories) =>
              dao.setCollapsedMemePickerCategories(userId, categories),
          invalidateProviders: (_) {},
        ),
        wireCodec: _ExpressionPickerWireCodec(
          hasField: (wire) => wire.hasMemesPicker(),
          read: (wire) => wire.memesPicker,
          create: pickers_pb.MemesPickerState.new,
          lists: (proto) => switch (proto as pickers_pb.MemesPickerState) {
            final state => (
              favorites: state.favoriteMemeIds,
              collapsed: state.collapsedCategoryIds,
              usage: state.usage,
              reactionUsage: null,
            ),
          },
        ),
      );
}
