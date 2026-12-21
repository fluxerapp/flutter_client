import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/api_exception.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/media/fluxer_media_cdn.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/utils/media/attachment_url_refresh.dart';
import 'package:fluxer_app/features/favorites/data/items_repository.dart';
import 'package:fluxer_app/features/favorites/domain/collection.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/providers/intro_provider.dart';
import 'package:fluxer_app/features/favorites/providers/picker_request_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/favorites/utils/autofill.dart';
import 'package:fluxer_app/features/favorites/utils/file_size.dart';
import 'package:fluxer_app/features/favorites/utils/map_limited.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const Duration _kUndoTimeout = Duration(seconds: 6);
const Duration _kCacheWriteDelay = Duration(seconds: 1);
const int _kPutBackConcurrency = 4;
const int _kBulkDeleteChunk = 100;
const Duration _kUrlRefreshMinDelay = Duration(minutes: 1);

enum FavoriteRestoreOutcome { restored, unchanged, mismatch, tooLarge, failed }

class FavoriteEdit {
  const FavoriteEdit({this.name, this.altText, this.tags});

  final String? name;
  final String? Function()? altText;
  final List<String>? tags;
}

final Provider<FavoriteItemsRepository> favoriteItemsRepositoryProvider =
    Provider<FavoriteItemsRepository>(
      (Ref ref) => FavoriteItemsRepository(
        client: ref.watch(fluxerClientProvider),
        dio: ref.watch(fluxerDioProvider),
        database: ref.watch(fluxerDatabaseProvider),
      ),
    );

final NotifierProvider<FavoriteItemsNotifier, FavoritesCollection>
favoriteItemsProvider =
    NotifierProvider<FavoriteItemsNotifier, FavoritesCollection>(
      FavoriteItemsNotifier.new,
    );

class FavoriteItemsNotifier extends Notifier<FavoritesCollection> {
  int _syncGeneration = 0;
  BigInt _lastNonce = BigInt.zero;
  final Map<String, String> _optimisticByNonce = <String, String>{};
  final Set<String> _cancelledNonces = <String>{};
  Map<String, FavoriteItemWire?>? _changesDuringLoad;
  Timer? _cacheWriteTimer;
  Map<String, FavoriteItemWire>? _cachedWires;
  int _cacheEpoch = 0;
  Future<void> _cacheWrites = Future<void>.value();
  Timer? _urlRefreshTimer;
  bool _refreshingUrls = false;
  final Set<String> _forbiddenRetried = <String>{};

  FavoriteItemsRepository get _repository =>
      ref.read(favoriteItemsRepositoryProvider);

  @override
  FavoritesCollection build() {
    ref.watch(currentUserIdProvider);
    _syncGeneration++;
    _optimisticByNonce.clear();
    _cancelledNonces.clear();
    _changesDuringLoad = null;
    _cacheWriteTimer?.cancel();
    _cacheWriteTimer = null;
    _cachedWires = null;
    _cacheEpoch++;
    _urlRefreshTimer?.cancel();
    _urlRefreshTimer = null;
    _refreshingUrls = false;
    _forbiddenRetried.clear();
    ref
      ..onDispose(() {
        _cacheWriteTimer?.cancel();
        _urlRefreshTimer?.cancel();
      })
      ..listen<bool>(favoritesEnabledProvider, (bool? previous, bool next) {
        if (next && previous == false) {
          unawaited(hydrateFromCache().then((_) => ensureLoaded()));
        }
      });
    scheduleMicrotask(() {
      if (ref.mounted) {
        unawaited(hydrateFromCache());
      }
    });
    return FavoritesCollection();
  }

  bool get _enabled => ref.read(favoritesEnabledProvider);

  bool hasNonce(String nonce) => _optimisticByNonce.containsKey(nonce);

  void _setItems(
    Map<String, FavoriteItem> byId, {
    Set<String>? removedIds,
    String? version,
    FavoritesLoadStatus? status,
    bool? loadFailed,
  }) {
    state = state.copyWith(
      status: status,
      loadFailed: loadFailed,
      heldVersion: version,
      byId: byId,
      removedIds: removedIds,
    );
  }

  void _noteChange(String itemId, FavoriteItemWire? wire) {
    _changesDuringLoad?[itemId] = wire;
  }

  void _replaceItems(
    List<FavoriteItemWire> wires,
    String version, {
    bool finishLoad = true,
  }) {
    final Map<String, FavoriteItem> next = <String, FavoriteItem>{
      for (final FavoriteItemWire wire in wires) wire.id: FavoriteItem(wire),
    };
    for (final String tempId in _optimisticByNonce.values) {
      final FavoriteItem? temp = state.byId[tempId];
      if (temp != null) {
        next[tempId] = temp;
      }
    }
    final Set<String> removed = <String>{};
    final Map<String, FavoriteItemWire?>? changes = _changesDuringLoad;
    if (changes != null) {
      for (final MapEntry<String, FavoriteItemWire?> entry in changes.entries) {
        final FavoriteItemWire? wire = entry.value;
        if (wire == null) {
          next.remove(entry.key);
          removed.add(entry.key);
        } else {
          next[entry.key] = FavoriteItem(wire);
        }
      }
    }
    if (finishLoad) {
      _changesDuringLoad = null;
    }
    _setItems(
      next,
      removedIds: removed,
      version: version,
      status: FavoritesLoadStatus.loaded,
      loadFailed: finishLoad ? false : null,
    );
    unawaited(_refreshExpiringUrls());
  }

  void _upsertItems(Iterable<FavoriteItemWire> wires, String? version) {
    final Map<String, FavoriteItem> next = <String, FavoriteItem>{
      ...state.byId,
    };
    Set<String>? removed;
    for (final FavoriteItemWire wire in wires) {
      next[wire.id] = FavoriteItem(wire);
      _noteChange(wire.id, wire);
      if (state.removedIds.contains(wire.id)) {
        (removed ??= <String>{...state.removedIds}).remove(wire.id);
      }
    }
    _setItems(next, removedIds: removed, version: version);
    if (_urlRefreshTimer == null && !_refreshingUrls) {
      _scheduleUrlRefresh();
    }
  }

  void _removeItems(Iterable<String> itemIds, String? version) {
    if (!ref.mounted) {
      return;
    }
    final Map<String, FavoriteItem> next = <String, FavoriteItem>{
      ...state.byId,
    };
    for (final String itemId in itemIds) {
      _noteChange(itemId, null);
      next.remove(itemId);
    }
    _setItems(
      next,
      removedIds: <String>{...state.removedIds, ...itemIds},
      version: version,
    );
  }

  void _insertOptimistic(
    Iterable<({String nonce, FavoriteItemWire wire})> entries,
  ) {
    final Map<String, FavoriteItem> next = <String, FavoriteItem>{
      ...state.byId,
    };
    for (final ({String nonce, FavoriteItemWire wire}) entry in entries) {
      _optimisticByNonce[entry.nonce] = entry.wire.id;
      next[entry.wire.id] = FavoriteItem(entry.wire, optimistic: true);
    }
    _setItems(next);
  }

  void _settleNonce(String nonce, FavoriteItemWire? wire, String? version) {
    if (!ref.mounted) {
      return;
    }
    final String? tempId = _optimisticByNonce.remove(nonce);
    final Map<String, FavoriteItem> next = <String, FavoriteItem>{
      ...state.byId,
    };
    if (tempId != null) {
      next.remove(tempId);
    }
    if (wire != null) {
      next[wire.id] = FavoriteItem(wire, renderKey: tempId ?? wire.id);
      _noteChange(wire.id, wire);
    }
    _setItems(next, version: version);
  }

  void _scheduleCacheWrite() {
    _cacheWriteTimer?.cancel();
    _cacheWriteTimer = Timer(_kCacheWriteDelay, () {
      _cacheWriteTimer = null;
      if (!ref.mounted) {
        return;
      }
      final String? userId = ref.read(currentUserIdProvider);
      final String? version = state.heldVersion;
      if (userId == null || version == null || !state.isLoaded) {
        return;
      }
      final Map<String, FavoriteItemWire> items = state.confirmedWiresById();
      final FavoriteItemsRepository repository = _repository;
      final int epoch = _cacheEpoch;
      _cacheWrites = _cacheWrites.then((_) async {
        if (epoch != _cacheEpoch) {
          return;
        }
        try {
          await repository.writeCache(
            userId: userId,
            version: version,
            items: items,
            previous: _cachedWires,
          );
          if (epoch == _cacheEpoch) {
            _cachedWires = items;
          }
        } on Object catch (error) {
          talker.warning('[Favorites] Cache write failed: $error');
          if (epoch == _cacheEpoch) {
            _cachedWires = null;
          }
        }
      });
    });
  }

  bool _isAttachmentUrl(String url) => isAttachmentCdnUrl(url, fluxerMediaCdn);

  Future<void> _refreshExpiringUrls() async {
    if (_refreshingUrls) {
      return;
    }
    _refreshingUrls = true;
    final int epoch = _cacheEpoch;
    final DateTime now = DateTime.now();
    try {
      await _refreshItemUrls(
        state.byId.values,
        (String url) => attachmentUrlNeedsRefresh(url, now),
      );
    } finally {
      if (ref.mounted && epoch == _cacheEpoch) {
        _refreshingUrls = false;
        _scheduleUrlRefresh();
      }
    }
  }

  void _scheduleUrlRefresh() {
    _urlRefreshTimer?.cancel();
    _urlRefreshTimer = null;
    DateTime? earliest;
    for (final FavoriteItem item in state.byId.values) {
      for (final String url in favoriteWireUrls(item.wire)) {
        final DateTime? expiry = _isAttachmentUrl(url)
            ? readAttachmentUrlExpiry(url)
            : null;
        if (expiry != null && (earliest == null || expiry.isBefore(earliest))) {
          earliest = expiry;
        }
      }
    }
    if (earliest == null) {
      return;
    }
    final Duration until = earliest
        .subtract(kAttachmentUrlRefreshMargin)
        .difference(DateTime.now());
    _urlRefreshTimer = Timer(
      until < _kUrlRefreshMinDelay ? _kUrlRefreshMinDelay : until,
      () {
        _urlRefreshTimer = null;
        if (ref.mounted) {
          unawaited(_refreshExpiringUrls());
        }
      },
    );
  }

  Future<void> _refreshItemUrls(
    Iterable<FavoriteItem> items,
    bool Function(String url) stale,
  ) async {
    final List<FavoriteItemWire> wires = <FavoriteItemWire>[
      for (final FavoriteItem item in items)
        if (!item.optimistic) item.wire,
    ];
    final Set<String> urls = <String>{
      for (final FavoriteItemWire wire in wires)
        for (final String url in favoriteWireUrls(wire))
          if (_isAttachmentUrl(url) && stale(url)) url,
    };
    if (urls.isEmpty) {
      return;
    }
    final int epoch = _cacheEpoch;
    final Map<String, String> fresh = await refreshAttachmentUrls(
      api: ref.read(fluxerClientProvider).messages,
      urls: urls,
    );
    if (!ref.mounted || epoch != _cacheEpoch || fresh.isEmpty) {
      return;
    }
    final Map<String, FavoriteItem> next = <String, FavoriteItem>{
      ...state.byId,
    };
    bool changed = false;
    for (final FavoriteItemWire wire in wires) {
      final FavoriteItem? current = next[wire.id];
      final FavoriteItemWire refreshed = favoriteWireWithUrls(wire, fresh);
      if (current == null ||
          !identical(current.wire, wire) ||
          identical(refreshed, wire)) {
        continue;
      }
      next[wire.id] = FavoriteItem(refreshed, renderKey: current.renderKey);
      changed = true;
    }
    if (!changed) {
      return;
    }
    _setItems(next);
    _scheduleCacheWrite();
  }

  Future<void> refreshForbiddenUrls(String itemId) async {
    final FavoriteItem? item = state.get(itemId);
    if (item == null || !_forbiddenRetried.add(itemId)) {
      return;
    }
    await _refreshItemUrls(<FavoriteItem>[item], (String _) => true);
  }

  Future<void> _syncCollection(
    sdk.FavoritesStateResponse remote, {
    bool force = false,
  }) async {
    if (!ref.mounted) {
      return;
    }
    final int generation = ++_syncGeneration;
    state = state.copyWith(state: () => remote);
    if (!remote.ready) {
      if (state.status == FavoritesLoadStatus.idle) {
        state = state.copyWith(status: FavoritesLoadStatus.loading);
      }
      state = state.copyWith(loadFailed: false);
      return;
    }
    if (!force && state.isLoaded && state.heldVersion == remote.version) {
      return;
    }
    final String? userId = ref.read(currentUserIdProvider);
    if (!force && userId != null && !state.isLoaded) {
      final FavoritesCacheSnapshot? cached = await _readCache(userId);
      if (!ref.mounted || generation != _syncGeneration) {
        return;
      }
      if (cached != null && cached.version == remote.version) {
        _replaceItems(cached.items, cached.version);
        return;
      }
    }
    if (state.status == FavoritesLoadStatus.idle) {
      state = state.copyWith(status: FavoritesLoadStatus.loading);
    }
    _changesDuringLoad = <String, FavoriteItemWire?>{};
    try {
      final List<FavoriteItemWire> items = await _repository.fetchBootItems();
      if (!ref.mounted || generation != _syncGeneration) {
        return;
      }
      _replaceItems(items, remote.version);
      _scheduleCacheWrite();
    } on Object catch (error, stackTrace) {
      talker.error('[Favorites] Failed to load favorites', error, stackTrace);
      if (!ref.mounted || generation != _syncGeneration) {
        return;
      }
      _changesDuringLoad = null;
      state = state.copyWith(
        status: state.status == FavoritesLoadStatus.loading
            ? FavoritesLoadStatus.idle
            : null,
        loadFailed: true,
      );
    }
  }

  Future<FavoritesCacheSnapshot?> _readCache(String userId) async {
    try {
      return await _repository.readCache(userId);
    } on Object catch (error) {
      talker.warning('[Favorites] Cache read failed: $error');
      return null;
    }
  }

  Future<void> ensureLoaded() async {
    if (!_enabled || state.state != null) {
      return;
    }
    final int generation = _syncGeneration;
    try {
      final sdk.FavoritesStateResponse remote = await _repository.fetchState();
      if (!ref.mounted || generation != _syncGeneration) {
        return;
      }
      await _syncCollection(remote);
    } on Object catch (error, stackTrace) {
      talker.error('[Favorites] Failed to load the state', error, stackTrace);
      if (ref.mounted && generation == _syncGeneration) {
        state = state.copyWith(loadFailed: true);
      }
    }
  }

  Future<void> retryLoad() async {
    final sdk.FavoritesStateResponse? current = state.state;
    if (current == null) {
      await ensureLoaded();
    } else {
      await _syncCollection(current, force: true);
    }
  }

  Future<void> hydrateFromCache() async {
    final String? userId = ref.read(currentUserIdProvider);
    if (!_enabled || userId == null || state.isLoaded) {
      return;
    }
    final int generation = _syncGeneration;
    final FavoritesCacheSnapshot? cached = await _readCache(userId);
    if (cached == null ||
        !ref.mounted ||
        generation != _syncGeneration ||
        state.isLoaded) {
      return;
    }
    _replaceItems(cached.items, cached.version, finishLoad: false);
  }

  void handleReady(sdk.FavoritesStateResponse? remote) {
    if (!_enabled) {
      return;
    }
    if (remote != null) {
      unawaited(_syncCollection(remote));
      return;
    }
    _syncGeneration++;
    state = state.copyWith(state: () => null);
    unawaited(hydrateFromCache().then((_) => ensureLoaded()));
  }

  void handleItemCreate(FavoriteItemWire item, String? version, String? nonce) {
    if (nonce != null && _cancelledNonces.contains(nonce)) {
      return;
    }
    if (nonce != null && hasNonce(nonce)) {
      _settleNonce(nonce, item, version);
    } else {
      _upsertItems(<FavoriteItemWire>[item], version);
    }
    _scheduleCacheWrite();
  }

  void handleItemsUpdate(List<FavoriteItemWire> items, String? version) {
    _upsertItems(items, version);
    _scheduleCacheWrite();
  }

  void handleItemDelete(List<String> itemIds, String? version) {
    _removeItems(itemIds, version);
    ref.read(favoritesIntroProvider.notifier).noteRemoved(itemIds);
    _scheduleCacheWrite();
  }

  void handleStateUpdate(
    sdk.FavoritesStateResponse remote, {
    required bool resync,
  }) {
    if (resync || !state.isLoaded) {
      unawaited(_syncCollection(remote, force: resync));
      return;
    }
    state = state.copyWith(state: () => remote);
  }

  String _newNonce() {
    final BigInt candidate = BigInt.parse(
      snowflakeFromDateTime(DateTime.now()),
    );
    _lastNonce = candidate > _lastNonce ? candidate : _lastNonce + BigInt.one;
    return _lastNonce.toString();
  }

  void _showToast(FluxerToast toast) {
    if (ref.mounted) {
      ref.read(toastProvider.notifier).show(toast);
    }
  }

  void _showError(String message) => _showToast(
    FluxerToast(message: message, variant: FluxerToastVariant.danger),
  );

  void _showUndo(
    String label,
    FluxerLocalizations l10n,
    void Function() undo,
  ) => _showToast(
    FluxerToast(
      message: label,
      variant: FluxerToastVariant.success,
      duration: _kUndoTimeout,
      action: FluxerToastAction(label: l10n.favoriteItemsUndo, onPressed: undo),
    ),
  );

  Future<FavoriteItem?> favorite(
    FluxerLocalizations l10n,
    FavoriteTarget target, {
    DateTime? favoritedAt,
    bool quiet = false,
    String? nonce,
  }) async {
    final String resolvedNonce = nonce ?? _newNonce();
    final FavoritesIntroNotifier intro = ref.read(
      favoritesIntroProvider.notifier,
    );
    final bool first =
        !quiet && !intro.seen && state.isLoaded && state.total == 0;
    if (nonce == null) {
      _insertOptimistic(<({String nonce, FavoriteItemWire wire})>[
        (
          nonce: resolvedNonce,
          wire: buildOptimisticWire(
            target,
            resolvedNonce,
            favoritedAt ?? DateTime.now(),
          ),
        ),
      ]);
    }
    if (!quiet && !first) {
      _showToast(
        FluxerToast(
          message: l10n.favoriteItemsAddedToast,
          variant: FluxerToastVariant.success,
          action: FluxerToastAction(
            label: l10n.favoriteItemsOpenAction,
            onPressed: () => ref
                .read(chatPanesProvider.notifier)
                .focused
                .read(favoritesPickerRequestProvider.notifier)
                .request(),
          ),
        ),
      );
    }
    try {
      final FavoriteItemWire response = await _repository.favorite(
        target,
        resolvedNonce,
        favoritedAt: favoritedAt,
      );
      if (!ref.mounted) {
        return null;
      }
      if (_cancelledNonces.contains(resolvedNonce)) {
        _removeItems(<String>[response.id], null);
        await _repository.unfavorite(response.id);
        return null;
      }
      if (hasNonce(resolvedNonce)) {
        _settleNonce(resolvedNonce, response, null);
      }
      _scheduleCacheWrite();
      if (first) {
        intro.noteConfirmedAdd(response.id);
      }
      return state.get(response.id);
    } on Object catch (error, stackTrace) {
      talker.error('[Favorites] Failed to favorite an item', error, stackTrace);
      if (!ref.mounted) {
        return null;
      }
      _settleNonce(resolvedNonce, null, null);
      if (!_cancelledNonces.contains(resolvedNonce)) {
        _showError(l10n.favoriteItemsCouldNotAdd);
      }
      return null;
    }
  }

  Future<void> _putBack(
    FluxerLocalizations l10n,
    FavoriteItem item,
    String nonce,
  ) async {
    final FavoriteItem? restored = await favorite(
      l10n,
      favoriteTargetFromItem(item.wire),
      favoritedAt: item.wire.favoritedAt,
      quiet: true,
      nonce: nonce,
    );
    if (restored == null) {
      return;
    }
    if (item.name == restored.name &&
        item.altText == restored.altText &&
        sameFavoriteTags(item.tags, restored.tags)) {
      return;
    }
    await edit(
      l10n,
      restored,
      FavoriteEdit(
        name: item.name,
        altText: () => item.altText,
        tags: item.tags,
      ),
    );
  }

  Future<void> _putBackMany(
    FluxerLocalizations l10n,
    List<FavoriteItem> items,
  ) async {
    final List<({FavoriteItem item, String nonce})> pending =
        <({FavoriteItem item, String nonce})>[
          for (final FavoriteItem item in items)
            (item: item, nonce: _newNonce()),
        ];
    _insertOptimistic(<({String nonce, FavoriteItemWire wire})>[
      for (final ({FavoriteItem item, String nonce}) entry in pending)
        (
          nonce: entry.nonce,
          wire: favoriteWireWith(entry.item.wire, id: entry.nonce),
        ),
    ]);
    await mapLimited(
      pending,
      _kPutBackConcurrency,
      (({FavoriteItem item, String nonce}) entry) =>
          _putBack(l10n, entry.item, entry.nonce),
    );
  }

  Future<void> unfavorite(FluxerLocalizations l10n, FavoriteItem item) async {
    if (item.optimistic) {
      _cancelledNonces.add(item.id);
      _settleNonce(item.id, null, null);
      return;
    }
    _removeItems(<String>[item.id], null);
    ref.read(favoritesIntroProvider.notifier).noteRemoved(<String>[item.id]);
    try {
      await _repository.unfavorite(item.id);
      _scheduleCacheWrite();
    } on Object catch (error, stackTrace) {
      talker.error('[Favorites] Failed to unfavorite', error, stackTrace);
      if (!ref.mounted) {
        return;
      }
      _upsertItems(<FavoriteItemWire>[item.wire], null);
      _showError(l10n.favoriteItemsCouldNotRemove);
      return;
    }
    if (!_canPutBack(item)) {
      _showToast(
        FluxerToast(
          message: l10n.favoriteItemsRemovedToast,
          variant: FluxerToastVariant.success,
        ),
      );
      return;
    }
    _showUndo(
      l10n.favoriteItemsRemovedToast,
      l10n,
      () => unawaited(_putBackMany(l10n, <FavoriteItem>[item])),
    );
  }

  bool _canPutBack(FavoriteItem item) =>
      item.wire.source.type != sdk.FavoriteItemResponseSourceTypeType.upload;

  void applyUploaded(FavoriteItemWire wire) {
    _upsertItems(<FavoriteItemWire>[wire], null);
    _scheduleCacheWrite();
  }

  Future<List<String>> unfavoriteMany(
    FluxerLocalizations l10n,
    List<FavoriteItem> items,
  ) async {
    final List<FavoriteItem> confirmed = <FavoriteItem>[
      for (final FavoriteItem item in items)
        if (!item.optimistic) item,
    ];
    for (final FavoriteItem item in items) {
      if (item.optimistic) {
        await unfavorite(l10n, item);
      }
    }
    if (confirmed.isEmpty) {
      return const <String>[];
    }
    final List<String> ids = <String>[
      for (final FavoriteItem item in confirmed) item.id,
    ];
    _removeItems(ids, null);
    ref.read(favoritesIntroProvider.notifier).noteRemoved(ids);
    final List<FavoriteItem> failed = <FavoriteItem>[];
    for (int index = 0; index < confirmed.length; index += _kBulkDeleteChunk) {
      final int end = index + _kBulkDeleteChunk > confirmed.length
          ? confirmed.length
          : index + _kBulkDeleteChunk;
      final List<FavoriteItem> chunk = confirmed.sublist(index, end);
      try {
        await _repository.bulkUnfavorite(<String>[
          for (final FavoriteItem item in chunk) item.id,
        ]);
      } on Object catch (error, stackTrace) {
        talker.error('[Favorites] Bulk unfavorite failed', error, stackTrace);
        failed.addAll(chunk);
      }
    }
    if (!ref.mounted) {
      return const <String>[];
    }
    _scheduleCacheWrite();
    if (failed.isNotEmpty) {
      _upsertItems(<FavoriteItemWire>[
        for (final FavoriteItem item in failed) item.wire,
      ], null);
      _showError(l10n.favoriteItemsCouldNotRemoveMany(failed.length));
    }
    final List<FavoriteItem> removed = <FavoriteItem>[
      for (final FavoriteItem item in confirmed)
        if (!failed.contains(item)) item,
    ];
    final List<FavoriteItem> restorable = removed.where(_canPutBack).toList();
    if (removed.isNotEmpty && restorable.isEmpty) {
      _showToast(
        FluxerToast(
          message: l10n.favoriteItemsRemovedManyToast(removed.length),
          variant: FluxerToastVariant.success,
        ),
      );
    } else if (removed.isNotEmpty) {
      _showUndo(
        l10n.favoriteItemsRemovedManyToast(removed.length),
        l10n,
        () => unawaited(_putBackMany(l10n, restorable)),
      );
    }
    return <String>[for (final FavoriteItem item in failed) item.id];
  }

  Future<bool> edit(
    FluxerLocalizations l10n,
    FavoriteItem item,
    FavoriteEdit changes,
  ) async {
    _upsertItems(<FavoriteItemWire>[
      favoriteWireWith(
        item.wire,
        name: changes.name,
        altText: changes.altText,
        tags: changes.tags,
      ),
    ], null);
    try {
      final FavoriteItemWire response = await _repository.edit(
        item.id,
        name: changes.name,
        altText: changes.altText,
        tags: changes.tags,
      );
      if (!ref.mounted) {
        return true;
      }
      _upsertItems(<FavoriteItemWire>[response], null);
      _scheduleCacheWrite();
      return true;
    } on Object catch (error, stackTrace) {
      talker.error('[Favorites] Failed to edit ${item.id}', error, stackTrace);
      if (!ref.mounted) {
        return false;
      }
      _upsertItems(<FavoriteItemWire>[item.wire], null);
      _showError(l10n.favoriteItemsCouldNotSave);
      return false;
    }
  }

  Future<FavoriteRestoreOutcome> restoreFile(
    FluxerLocalizations l10n,
    FavoriteItem item, {
    required Uint8List data,
    required String filename,
    required String contentType,
    required int maxBytes,
    bool quiet = false,
    bool phone = false,
  }) async {
    final FavoriteRestoreOutcome outcome = await _uploadRestore(
      item,
      data: data,
      filename: filename,
      contentType: contentType,
      maxBytes: maxBytes,
    );
    if (!quiet) {
      notifyRestore(l10n, outcome, item.name, maxBytes, phone: phone);
    }
    return outcome;
  }

  Future<FavoriteRestoreOutcome> _uploadRestore(
    FavoriteItem item, {
    required Uint8List data,
    required String filename,
    required String contentType,
    required int maxBytes,
  }) async {
    if (data.length > maxBytes) {
      return FavoriteRestoreOutcome.tooLarge;
    }
    try {
      final FavoriteItemWire response = await _repository.restoreFile(
        item.id,
        data: data,
        contentType: contentType.isEmpty
            ? 'application/octet-stream'
            : contentType,
        filename: filename,
      );
      if (!ref.mounted) {
        return FavoriteRestoreOutcome.failed;
      }
      _upsertItems(<FavoriteItemWire>[response], null);
      _scheduleCacheWrite();
      return response.stored
          ? FavoriteRestoreOutcome.restored
          : FavoriteRestoreOutcome.unchanged;
    } on Object catch (error, stackTrace) {
      talker.error(
        '[Favorites] Restore of ${item.id} failed',
        error,
        stackTrace,
      );
      final String? code = ApiException.from(error).code;
      final sdk.ApiErrorCode? known = code == null
          ? null
          : sdk.ApiErrorCode.fromJson(code);
      if (known == sdk.ApiErrorCode.favoriteFileMismatch) {
        return FavoriteRestoreOutcome.mismatch;
      }
      if (known == sdk.ApiErrorCode.fileSizeTooLarge) {
        return FavoriteRestoreOutcome.tooLarge;
      }
      return FavoriteRestoreOutcome.failed;
    }
  }

  void notifyRestore(
    FluxerLocalizations l10n,
    FavoriteRestoreOutcome outcome,
    String name,
    int maxBytes, {
    bool phone = false,
  }) {
    switch (outcome) {
      case FavoriteRestoreOutcome.restored:
        _showToast(
          FluxerToast(
            message: l10n.favoriteItemsRestoredToast(name),
            variant: FluxerToastVariant.success,
          ),
        );
      case FavoriteRestoreOutcome.mismatch:
        _showError(
          phone
              ? l10n.favoriteItemsRestoreMismatchPhone(name)
              : l10n.favoriteItemsRestoreMismatch(name),
        );
      case FavoriteRestoreOutcome.tooLarge:
        _showError(
          l10n.favoriteItemsRestoreTooLarge(
            name,
            favoriteFileSize(l10n, maxBytes),
          ),
        );
      case FavoriteRestoreOutcome.failed:
        _showError(l10n.favoriteItemsRestoreFailed(name));
      case FavoriteRestoreOutcome.unchanged:
        break;
    }
  }

  Future<List<FavoriteItemWire>> fetchAllWires() async {
    if (state.isComplete && state.isLoaded) {
      return state.confirmedWires();
    }
    return await _repository.fetchAll();
  }
}
