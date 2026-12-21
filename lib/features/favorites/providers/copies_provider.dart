import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderFamily;
import 'package:fluxer_app/core/desktop/downloads/desktop_file_actions.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/gateway/reconnect_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/favorites/domain/collection.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/services/copier.dart';
import 'package:fluxer_app/features/favorites/services/file_fetch.dart';
import 'package:fluxer_app/features/favorites/utils/files.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/constants.dart' show LimitKeys;
import 'package:fluxer_dart/export.dart' as sdk;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

export 'package:fluxer_app/features/favorites/services/copier.dart'
    show FavoritesCopiesError;

const Duration _kSyncDelay = Duration(milliseconds: 1500);
const String _kFolderName = 'Favorites';

enum FavoritesCopiesPhase { off, copying, upToDate, paused, offline, error }

class FavoritesCopiesPlatform {
  const FavoritesCopiesPlatform();

  bool get available => isFluxerDesktopClassOs || isFluxerNativeMobileOs;

  bool get phone => isFluxerMobileOs;

  bool get canUseFolders => isFluxerDesktopClassOs;

  Future<String> defaultFolder(String accountId) async {
    final Directory base = await _defaultBase();
    return p.join(base.path, _kFolderName, accountId);
  }

  Future<Directory> _defaultBase() async {
    if (Platform.isIOS) {
      return await getApplicationDocumentsDirectory();
    }
    if (Platform.isAndroid) {
      return await getExternalStorageDirectory() ??
          await getApplicationDocumentsDirectory();
    }
    return await getApplicationSupportDirectory();
  }

  Future<String?> chooseFolder(String? dialogTitle) async {
    final String? folder = await FilePicker.getDirectoryPath(
      dialogTitle: dialogTitle,
    );
    if (folder == null || folder.isEmpty) {
      return null;
    }
    try {
      return await Directory(folder).resolveSymbolicLinks();
    } on Object {
      return folder;
    }
  }

  Future<void> openFolder(String folder) async {
    try {
      await Directory(folder).create(recursive: true);
    } on Object catch (error) {
      talker.warning('[Favorites] Could not create the copies folder: $error');
    }
    await openDesktopFile(folder);
  }

  Future<void> reveal(String path) => revealDesktopFile(path);

  FavoritesCopier createCopier(
    void Function(FavoritesCopierStatus status) onStatus,
    FavoritesFileFetcher fetcher,
  ) => FavoritesCopier(
    onStatus: onStatus,
    download: (String url, String targetPath) async {
      await fetcher.dio.download(
        url,
        targetPath,
        options: Options(receiveTimeout: const Duration(minutes: 2)),
      );
    },
  );
}

final Provider<FavoritesCopiesPlatform> favoritesCopiesPlatformProvider =
    Provider<FavoritesCopiesPlatform>(
      (Ref ref) => const FavoritesCopiesPlatform(),
    );

class FavoritesCopiesConfig {
  const FavoritesCopiesConfig({
    this.enabled = false,
    this.folder,
    this.paused = false,
  });

  factory FavoritesCopiesConfig.fromJson(LocalSettingJson json) {
    final Object? folder = json['folder'];
    return FavoritesCopiesConfig(
      enabled: json['enabled'] == true,
      folder: folder is String && folder.isNotEmpty ? folder : null,
      paused: json['paused'] == true,
    );
  }

  final bool enabled;
  final String? folder;
  final bool paused;

  FavoritesCopiesConfig copyWith({
    bool? enabled,
    String? Function()? folder,
    bool? paused,
  }) => FavoritesCopiesConfig(
    enabled: enabled ?? this.enabled,
    folder: folder == null ? this.folder : folder(),
    paused: paused ?? this.paused,
  );

  LocalSettingJson toJson() => <String, Object?>{
    'enabled': enabled,
    'folder': folder,
    'paused': paused,
  };
}

class FavoritesCopiesState {
  const FavoritesCopiesState({
    this.available = false,
    this.phone = false,
    this.canUseFolders = true,
    this.config = const FavoritesCopiesConfig(),
    this.defaultFolder,
    this.phase = FavoritesCopiesPhase.off,
    this.done = 0,
    this.total = 0,
    this.files = 0,
    this.bytes = 0,
    this.lastSyncedAt,
    this.error,
    this.statusFolder,
    this.localIds = const <String>{},
    this.failedIds = const <String>{},
    this.restoreFailedIds = const <String>{},
    this.restoring,
  });

  final bool available;
  final bool phone;
  final bool canUseFolders;
  final FavoritesCopiesConfig config;
  final String? defaultFolder;
  final FavoritesCopiesPhase phase;
  final int done;
  final int total;
  final int files;
  final int bytes;
  final DateTime? lastSyncedAt;
  final FavoritesCopiesError? error;
  final String? statusFolder;
  final Set<String> localIds;
  final Set<String> failedIds;
  final Set<String> restoreFailedIds;
  final ({int done, int total})? restoring;

  bool get enabled => config.enabled;

  bool get paused => config.paused;

  String? get folder => statusFolder ?? config.folder ?? defaultFolder;

  bool get showsStatus => config.enabled && phase != FavoritesCopiesPhase.off;

  bool hasLocalCopy(String itemId) => available && localIds.contains(itemId);

  bool canRestore(FavoriteItem item) =>
      item.isUnavailable &&
      hasLocalCopy(item.id) &&
      !restoreFailedIds.contains(item.id);

  bool canUploadAgain(FavoriteItem item) =>
      item.isUnavailable &&
      item.kind != sdk.FavoriteKind.link &&
      (!hasLocalCopy(item.id) || restoreFailedIds.contains(item.id));

  List<FavoriteItem> missingWithCopy(Iterable<FavoriteItem> items) =>
      <FavoriteItem>[
        for (final FavoriteItem item in items)
          if (canRestore(item)) item,
      ];

  FavoritesCopiesState copyWith({
    bool? available,
    FavoritesCopiesConfig? config,
    String? Function()? defaultFolder,
    FavoritesCopierStatus? status,
    Set<String>? restoreFailedIds,
    ({int done, int total})? Function()? restoring,
  }) {
    final FavoritesCopierStatus? next = status;
    return FavoritesCopiesState(
      available: available ?? this.available,
      phone: phone,
      canUseFolders: canUseFolders,
      config: config ?? this.config,
      defaultFolder: defaultFolder == null
          ? this.defaultFolder
          : defaultFolder(),
      phase: next == null ? phase : _phaseOf(next.state),
      done: next?.done ?? done,
      total: next?.total ?? total,
      files: next?.files ?? files,
      bytes: next?.bytes ?? bytes,
      lastSyncedAt: next == null
          ? lastSyncedAt
          : next.lastSyncedAt == null
          ? null
          : DateTime.tryParse(next.lastSyncedAt!)?.toLocal(),
      error: next == null ? error : next.error,
      statusFolder: next == null ? statusFolder : next.folder,
      localIds: next == null || setEquals(next.localIds, localIds)
          ? localIds
          : next.localIds,
      failedIds: next == null || setEquals(next.failedIds, failedIds)
          ? failedIds
          : next.failedIds,
      restoreFailedIds: restoreFailedIds ?? this.restoreFailedIds,
      restoring: restoring == null ? this.restoring : restoring(),
    );
  }
}

FavoritesCopiesPhase _phaseOf(FavoritesCopierState state) => switch (state) {
  FavoritesCopierState.off => FavoritesCopiesPhase.off,
  FavoritesCopierState.copying => FavoritesCopiesPhase.copying,
  FavoritesCopierState.idle => FavoritesCopiesPhase.upToDate,
  FavoritesCopierState.paused => FavoritesCopiesPhase.paused,
  FavoritesCopierState.offline => FavoritesCopiesPhase.offline,
  FavoritesCopierState.error => FavoritesCopiesPhase.error,
};

final NotifierProvider<FavoritesCopiesNotifier, FavoritesCopiesState>
favoritesCopiesProvider =
    NotifierProvider<FavoritesCopiesNotifier, FavoritesCopiesState>(
      FavoritesCopiesNotifier.new,
    );

final Provider<List<FavoriteItem>> favoritesMissingWithCopyProvider =
    Provider<List<FavoriteItem>>((Ref ref) {
      final ({bool available, Set<String> localIds}) copies = ref.watch(
        favoritesCopiesProvider.select(
          (FavoritesCopiesState state) =>
              (available: state.available, localIds: state.localIds),
        ),
      );
      if (!copies.available || copies.localIds.isEmpty) {
        return const <FavoriteItem>[];
      }
      return <FavoriteItem>[
        for (final FavoriteItem item in ref.watch(
          favoriteItemsProvider.select(
            (FavoritesCollection collection) => collection.items,
          ),
        ))
          if (item.isUnavailable && copies.localIds.contains(item.id)) item,
      ];
    });

bool favoritesCopiesShowsStatusStrip(
  FavoritesCopiesState state, {
  required bool mobile,
}) =>
    state.showsStatus && (!mobile || state.phase == FavoritesCopiesPhase.error);

final ProviderFamily<bool, bool> favoritesCopiesHasNoticesProvider =
    Provider.family<bool, bool>((Ref ref, bool mobile) {
      final FavoritesCopiesState state = ref.watch(favoritesCopiesProvider);
      final bool missing = ref
          .watch(favoritesMissingWithCopyProvider)
          .isNotEmpty;
      return state.available &&
          (favoritesCopiesShowsStatusStrip(state, mobile: mobile) ||
              missing ||
              state.restoring != null);
    });

class FavoritesCopiesNotifier extends Notifier<FavoritesCopiesState> {
  FavoritesCopier? _copier;
  String? _accountId;
  Timer? _syncTimer;
  int _syncGeneration = 0;
  int _restoreGeneration = 0;

  FavoritesCopiesPlatform get _platform =>
      ref.read(favoritesCopiesPlatformProvider);

  @override
  FavoritesCopiesState build() {
    final String? userId = ref.watch(currentUserIdProvider);
    final FavoritesCopiesPlatform platform = ref.watch(
      favoritesCopiesPlatformProvider,
    );
    _syncGeneration++;
    _restoreGeneration++;
    _syncTimer?.cancel();
    _syncTimer = null;
    final FavoritesCopier? previous = _copier;
    _copier = null;
    _accountId = null;
    if (previous != null) {
      unawaited(previous.dispose());
    }
    ref.onDispose(() {
      _syncTimer?.cancel();
      final FavoritesCopier? copier = _copier;
      _copier = null;
      if (copier != null) {
        unawaited(copier.dispose());
      }
    });
    if (!platform.available || userId == null) {
      return FavoritesCopiesState(
        available: platform.available,
        phone: platform.phone,
        canUseFolders: platform.canUseFolders,
      );
    }
    _accountId = userId;
    final FavoritesCopiesConfig config = FavoritesCopiesConfig.fromJson(
      ref
          .read(localSettingsStoreProvider)
          .readAccount(LocalSettingKeys.favoritesLocalCopies, userId: userId),
    );
    ref
      ..listen<FavoritesCollection>(favoriteItemsProvider, (
        FavoritesCollection? previous,
        FavoritesCollection next,
      ) {
        if (previous?.byId == next.byId && previous?.status == next.status) {
          return;
        }
        _maybeScheduleSync();
      })
      ..listen<bool>(gatewayDeviceOfflineProvider, (bool? _, bool offline) {
        unawaited(_copier?.setOnline(!offline));
      });
    scheduleMicrotask(() => unawaited(_attach(userId)));
    return FavoritesCopiesState(
      available: true,
      phone: platform.phone,
      canUseFolders: platform.canUseFolders,
      config: config,
    );
  }

  void start() {}

  Future<void> _attach(String userId) async {
    String? defaultFolder;
    try {
      defaultFolder = await _platform.defaultFolder(userId);
    } on Object catch (error) {
      talker.warning('[Favorites] No default copies folder: $error');
    }
    if (!ref.mounted || _accountId != userId) {
      return;
    }
    state = state.copyWith(defaultFolder: () => defaultFolder);
    late final FavoritesCopier copier;
    copier = _platform.createCopier((FavoritesCopierStatus status) {
      if (ref.mounted && identical(_copier, copier)) {
        state = state.copyWith(status: status);
      }
    }, ref.read(favoritesFileFetcherProvider));
    _copier = copier;
    await copier.setOnline(!ref.read(gatewayDeviceOfflineProvider));
    await _send();
    _maybeScheduleSync();
  }

  Future<void> _send() async {
    if (!ref.mounted) {
      return;
    }
    final FavoritesCopier? copier = _copier;
    final String? accountId = _accountId;
    if (copier == null || accountId == null) {
      return;
    }
    final FavoritesCopiesConfig config = state.config;
    final String? folder = config.folder ?? state.defaultFolder;
    if (folder == null) {
      return;
    }
    await copier.configure(
      FavoritesCopierConfig(
        accountId: accountId,
        enabled: config.enabled,
        folder: folder,
        createFolder: config.folder == null,
        paused: config.paused,
      ),
    );
  }

  void _update(FavoritesCopiesConfig config) {
    final String? accountId = _accountId;
    if (accountId == null) {
      return;
    }
    state = state.copyWith(config: config);
    ref
        .read(localSettingsStoreProvider)
        .writeAccount(
          LocalSettingKeys.favoritesLocalCopies,
          config.toJson(),
          userId: accountId,
        );
    unawaited(_send().then((_) => _maybeScheduleSync()));
  }

  void setEnabled(bool enabled) =>
      _update(state.config.copyWith(enabled: enabled, paused: false));

  void setPaused(bool paused) => _update(state.config.copyWith(paused: paused));

  Future<void> chooseFolder([String? dialogTitle]) async {
    final String? folder = await _platform.chooseFolder(dialogTitle);
    if (folder != null && ref.mounted) {
      _update(state.config.copyWith(folder: () => folder));
    }
  }

  Future<void> retry() async {
    await _copier?.retry();
    _maybeScheduleSync();
  }

  Future<void> openFolder() async {
    final String? folder = state.config.folder ?? state.defaultFolder;
    if (folder != null) {
      await _platform.openFolder(folder);
    }
  }

  Future<void> reveal(String itemId) async {
    final String? path = _copier?.locate(itemId);
    if (path != null) {
      await _platform.reveal(path);
    }
  }

  Future<String?> previewPath(String itemId) async {
    if (!state.hasLocalCopy(itemId)) {
      return null;
    }
    return _copier?.locate(itemId);
  }

  Future<bool> copyLocalTo(FavoriteItemWire wire, String target) async {
    final String? source = state.hasLocalCopy(wire.id)
        ? _copier?.locate(wire.id)
        : null;
    if (source == null) {
      return false;
    }
    await File(source).copy(target);
    return true;
  }

  int get maxUploadBytes =>
      ref.read(instanceLimitProvider(LimitKeys.maxAttachmentFileSize));

  Future<FavoriteRestoreOutcome> restore(
    FluxerLocalizations l10n,
    FavoriteItem item, {
    bool quiet = false,
  }) async {
    final FavoritesCopiesFile? file = await _copier?.readFile(item.id);
    if (!ref.mounted) {
      return FavoriteRestoreOutcome.failed;
    }
    final FavoriteRestoreOutcome outcome = file == null
        ? FavoriteRestoreOutcome.failed
        : await ref
              .read(favoriteItemsProvider.notifier)
              .restoreFile(
                l10n,
                item,
                data: file.data,
                filename: file.name,
                contentType: file.contentType,
                maxBytes: maxUploadBytes,
                quiet: quiet,
                phone: state.phone,
              );
    if (ref.mounted) {
      if (outcome.hasFileAgain) {
        noteFileBack(item.id);
      } else if (file == null || outcome == FavoriteRestoreOutcome.mismatch) {
        _noteRestoreFailed(item.id);
      }
    }
    return outcome;
  }

  void noteFileBack(String itemId) {
    if (!state.restoreFailedIds.contains(itemId)) {
      return;
    }
    state = state.copyWith(
      restoreFailedIds: <String>{...state.restoreFailedIds}..remove(itemId),
    );
  }

  void _noteRestoreFailed(String itemId) {
    if (state.restoreFailedIds.contains(itemId)) {
      return;
    }
    state = state.copyWith(
      restoreFailedIds: <String>{...state.restoreFailedIds, itemId},
    );
  }

  Future<int> restoreAll(FluxerLocalizations l10n) async {
    final List<FavoriteItem> queue = state.missingWithCopy(
      ref.read(favoriteItemsProvider).items,
    );
    if (queue.isEmpty || state.restoring != null) {
      return 0;
    }
    final int generation = ++_restoreGeneration;
    state = state.copyWith(restoring: () => (done: 0, total: queue.length));
    int restored = 0;
    try {
      for (final FavoriteItem item in queue) {
        if (!ref.mounted || generation != _restoreGeneration) {
          break;
        }
        final FavoriteRestoreOutcome outcome = await restore(
          l10n,
          item,
          quiet: true,
        );
        if (outcome.hasFileAgain) {
          restored++;
        }
        if (!ref.mounted || generation != _restoreGeneration) {
          break;
        }
        final ({int done, int total})? current = state.restoring;
        if (current != null) {
          state = state.copyWith(
            restoring: () => (done: current.done + 1, total: current.total),
          );
        }
      }
    } finally {
      if (ref.mounted && generation == _restoreGeneration) {
        state = state.copyWith(restoring: () => null);
      }
    }
    return restored;
  }

  void _maybeScheduleSync() {
    if (!ref.mounted || _copier == null || !state.config.enabled) {
      return;
    }
    if (ref.read(favoriteItemsProvider).status != FavoritesLoadStatus.loaded) {
      return;
    }
    _syncTimer?.cancel();
    _syncTimer = Timer(_kSyncDelay, () {
      _syncTimer = null;
      unawaited(syncNow());
    });
  }

  Future<void> syncNow() async {
    final FavoritesCopier? copier = _copier;
    final String? accountId = _accountId;
    if (copier == null || accountId == null || !state.config.enabled) {
      return;
    }
    final int generation = ++_syncGeneration;
    final List<FavoriteItemWire> wires;
    try {
      wires = await ref.read(favoriteItemsProvider.notifier).fetchAllWires();
    } on Object catch (error) {
      talker.warning('[Favorites] Could not list favorites for copies: $error');
      return;
    }
    if (!ref.mounted) {
      return;
    }
    final FavoritesFileFetcher fetcher = ref.read(favoritesFileFetcherProvider);
    final Set<String> local = state.localIds;
    Future<String?> urlFor(FavoriteItemWire wire) async {
      if (wire.kind == sdk.FavoriteKind.link ||
          local.contains(wire.id) ||
          wire.status == sdk.FavoriteItemStatus.unavailable) {
        return null;
      }
      try {
        return await fetcher.fileUrl(wire);
      } on Object {
        return null;
      }
    }

    final List<String?> urls = await Future.wait(<Future<String?>>[
      for (final FavoriteItemWire wire in wires) urlFor(wire),
    ]);
    if (!ref.mounted ||
        generation != _syncGeneration ||
        accountId != _accountId ||
        !identical(copier, _copier)) {
      return;
    }
    await copier.sync(<FavoritesCopiesSyncItem>[
      for (int index = 0; index < wires.length; index++)
        FavoritesCopiesSyncItem(
          item: wires[index].kind == sdk.FavoriteKind.link
              ? favoriteManifestItem(wires[index])
              : favoriteManifestItem(
                  wires[index],
                  path: favoriteArchivePath(wires[index]),
                  sha256: wires[index].contentHash,
                  size: wires[index].size,
                ),
          fetchUrl: urls[index],
        ),
    ]);
  }
}
