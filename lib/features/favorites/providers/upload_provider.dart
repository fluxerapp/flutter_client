import 'dart:async';
import 'dart:collection';
import 'dart:typed_data';

import 'package:cross_file/cross_file.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/api_exception.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/utils/attachments/native_pickers.dart';
import 'package:fluxer_app/features/chat/utils/composer/upload_file.dart';
import 'package:fluxer_app/features/favorites/data/items_repository.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/upload_file.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/utils/file_size.dart';
import 'package:fluxer_app/features/favorites/utils/files.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_upload_source_sheet.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/constants.dart' show LimitKeys;
import 'package:fluxer_dart/export.dart' as sdk;

enum FavoriteUploadOutcome {
  added,
  existing,
  tooLarge,
  unsupported,
  blocked,
  cancelled,
  failed,
}

class FavoritesUploadState {
  const FavoritesUploadState({
    this.busy = false,
    this.total = 0,
    this.done = 0,
    this.totalBytes = 0,
    this.sentBytes = 0,
    this.currentBytes = 0,
    this.currentName = '',
  });

  final bool busy;
  final int total;
  final int done;
  final int totalBytes;
  final int sentBytes;
  final int currentBytes;
  final String currentName;

  double get fraction {
    if (totalBytes <= 0) {
      return 0;
    }
    final double value = (sentBytes + currentBytes) / totalBytes;
    return value > 1 ? 1 : value;
  }

  FavoritesUploadState copyWith({
    bool? busy,
    int? total,
    int? done,
    int? totalBytes,
    int? sentBytes,
    int? currentBytes,
    String? currentName,
  }) => FavoritesUploadState(
    busy: busy ?? this.busy,
    total: total ?? this.total,
    done: done ?? this.done,
    totalBytes: totalBytes ?? this.totalBytes,
    sentBytes: sentBytes ?? this.sentBytes,
    currentBytes: currentBytes ?? this.currentBytes,
    currentName: currentName ?? this.currentName,
  );
}

String favoritesUploadProgressText(
  FluxerLocalizations l10n,
  FavoritesUploadState state,
) => state.total > 1
    ? l10n.favoriteItemsUploadingMany(
        state.done + 1 > state.total ? state.total : state.done + 1,
        state.total,
        state.fraction,
      )
    : l10n.favoriteItemsUploadingOne(state.currentName, state.fraction);

final NotifierProvider<FavoritesUploadNotifier, FavoritesUploadState>
favoritesUploadProvider =
    NotifierProvider<FavoritesUploadNotifier, FavoritesUploadState>(
      FavoritesUploadNotifier.new,
    );

class FavoritesUploadNotifier extends Notifier<FavoritesUploadState> {
  static const Duration _kProgressToastDuration = Duration(days: 1);
  static const String _kFallbackContentType = 'application/octet-stream';
  static const int _kGalleryLimit = 100;

  final Queue<FavoriteUploadFile> _queue = Queue<FavoriteUploadFile>();
  CancelToken? _cancelToken;

  @override
  FavoritesUploadState build() {
    ref
      ..watch(currentUserIdProvider)
      ..onDispose(_reset);
    _reset();
    return const FavoritesUploadState();
  }

  void _reset() {
    _cancelToken?.cancel();
    _cancelToken = null;
    _queue.clear();
  }

  void add(FluxerLocalizations l10n, List<FavoriteUploadFile> files) {
    if (files.isEmpty) {
      return;
    }
    _queue.addAll(files);
    state = state.copyWith(
      total: state.total + files.length,
      totalBytes:
          state.totalBytes +
          files.fold<int>(0, (int sum, FavoriteUploadFile f) => sum + f.length),
    );
    if (!state.busy) {
      unawaited(_drain(l10n));
    }
  }

  Future<void> addXFiles(FluxerLocalizations l10n, List<XFile> files) async {
    final List<FavoriteUploadFile> uploads = <FavoriteUploadFile>[
      for (final XFile file in files) await FavoriteUploadFile.fromXFile(file),
    ];
    if (ref.mounted) {
      add(l10n, uploads);
    }
  }

  Future<void> pickAndUpload(
    FluxerLocalizations l10n, {
    FluxerUploadSource source = FluxerUploadSource.files,
  }) async {
    final List<FavoriteUploadFile> uploads;
    try {
      uploads = switch (source) {
        FluxerUploadSource.gallery => await _pickGallery(),
        FluxerUploadSource.files => await _pickFiles(),
      };
    } on Object catch (error) {
      talker.warning('[Favorites] Could not pick files to upload: $error');
      return;
    }
    if (ref.mounted) {
      add(l10n, uploads);
    }
  }

  Future<FavoriteRestoreOutcome?> pickAndRestore(
    FluxerLocalizations l10n,
    FavoriteItem item, {
    FluxerUploadSource source = FluxerUploadSource.files,
  }) async {
    final FavoriteUploadFile? file;
    try {
      file = switch (source) {
        FluxerUploadSource.gallery => (await _pickGallery(
          limit: 1,
        )).firstOrNull,
        FluxerUploadSource.files => await _pickFile(),
      };
    } on Object catch (error) {
      talker.warning('[Favorites] Could not pick a file to restore: $error');
      return null;
    }
    if (file == null || !ref.mounted) {
      return null;
    }
    return await restoreFrom(l10n, item, file);
  }

  Future<FavoriteRestoreOutcome> restoreFrom(
    FluxerLocalizations l10n,
    FavoriteItem item,
    FavoriteUploadFile file,
  ) async {
    final int limit = ref.read(
      instanceLimitProvider(LimitKeys.maxAttachmentFileSize),
    );
    final Uint8List? data = file.length > limit ? null : await _read(file);
    if (!ref.mounted) {
      return FavoriteRestoreOutcome.failed;
    }
    final FavoriteItemsNotifier items = ref.read(
      favoriteItemsProvider.notifier,
    );
    if (data == null) {
      final FavoriteRestoreOutcome outcome = file.length > limit
          ? FavoriteRestoreOutcome.tooLarge
          : FavoriteRestoreOutcome.failed;
      items.notifyRestore(l10n, outcome, item.name, limit);
      return outcome;
    }
    return await items.restoreFile(
      l10n,
      item,
      data: data,
      filename: file.name,
      contentType: file.contentType,
      maxBytes: limit,
    );
  }

  Future<Uint8List?> _read(FavoriteUploadFile file) async {
    final BytesBuilder bytes = BytesBuilder(copy: false);
    try {
      await for (final List<int> chunk in file.open()) {
        bytes.add(chunk);
      }
    } on Object catch (error) {
      talker.warning('[Favorites] Could not read ${file.name}: $error');
      return null;
    }
    return bytes.takeBytes();
  }

  Future<List<FavoriteUploadFile>> _pickGallery({
    int limit = _kGalleryLimit,
  }) async {
    final List<ComposerUploadFile> picked = await pickNativeGalleryUploads(
      limit: limit,
    );
    return <FavoriteUploadFile>[
      for (final ComposerUploadFile upload in picked)
        await FavoriteUploadFile.fromXFile(
          upload.file,
          name: upload.displayFilename,
        ),
    ];
  }

  Future<List<FavoriteUploadFile>> _pickFiles() async {
    final List<PlatformFile> picked = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: kFavoriteUploadExtensions,
    );
    return <FavoriteUploadFile>[
      for (final PlatformFile file in picked)
        await FavoriteUploadFile.fromXFile(file.xFile, name: file.name),
    ];
  }

  Future<FavoriteUploadFile?> _pickFile() async {
    final PlatformFile? picked = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: kFavoriteUploadExtensions,
    );
    if (picked == null) {
      return null;
    }
    return await FavoriteUploadFile.fromXFile(picked.xFile, name: picked.name);
  }

  void cancel() => _cancelToken?.cancel();

  Future<void> _drain(FluxerLocalizations l10n) async {
    final CancelToken token = CancelToken();
    _cancelToken = token;
    state = state.copyWith(busy: true);
    final ValueNotifier<String> progress = ValueNotifier<String>(
      favoritesUploadProgressText(l10n, state),
    );
    final FluxerToast toast = FluxerToast(
      message: l10n.favoriteItemsUploadingSpoken,
      liveMessage: progress,
      duration: _kProgressToastDuration,
      action: FluxerToastAction(label: l10n.cancel, onPressed: cancel),
    );
    final Toast toasts = ref.read(toastProvider.notifier)..show(toast);
    int added = 0;
    int existing = 0;
    final List<String> failures = <String>[];
    void update(FavoritesUploadState next) {
      state = next;
      progress.value = favoritesUploadProgressText(l10n, next);
    }

    try {
      while (_queue.isNotEmpty && !token.isCancelled && ref.mounted) {
        final FavoriteUploadFile file = _queue.removeFirst();
        update(state.copyWith(currentName: file.name, currentBytes: 0));
        final int limit = ref.read(
          instanceLimitProvider(LimitKeys.maxAttachmentFileSize),
        );
        final FavoriteUploadOutcome outcome = file.isCandidate
            ? await _upload(
                file,
                limit: limit,
                token: token,
                onProgress: (int sent) {
                  if (ref.mounted && !token.isCancelled) {
                    update(state.copyWith(currentBytes: sent));
                  }
                },
              )
            : FavoriteUploadOutcome.unsupported;
        if (!ref.mounted) {
          return;
        }
        if (outcome == FavoriteUploadOutcome.added) {
          added++;
        }
        if (outcome == FavoriteUploadOutcome.existing) {
          existing++;
        }
        final String? failure = _failureText(l10n, file.name, outcome, limit);
        if (failure != null) {
          failures.add(failure);
        }
        update(
          state.copyWith(
            done: state.done + 1,
            sentBytes: state.sentBytes + file.length,
            currentBytes: 0,
          ),
        );
      }
    } finally {
      toasts.hide(toast);
      progress.dispose();
      if (identical(_cancelToken, token)) {
        _cancelToken = null;
      }
      _queue.clear();
      if (ref.mounted) {
        state = const FavoritesUploadState();
      }
    }
    final List<String> parts = <String>[
      if (token.isCancelled) l10n.favoriteItemsUploadCancelled,
      ...failures,
      if (added > 0) l10n.favoriteItemsUploaded(added),
      if (existing > 0) l10n.favoriteItemsUploadAlreadyFavorite(existing),
    ];
    if (parts.isEmpty) {
      return;
    }
    toasts.show(
      FluxerToast(
        message: parts.reduce(l10n.favoriteItemsSentenceJoin),
        variant: failures.isEmpty
            ? FluxerToastVariant.success
            : FluxerToastVariant.danger,
      ),
    );
  }

  Future<FavoriteUploadOutcome> _upload(
    FavoriteUploadFile file, {
    required int limit,
    required CancelToken token,
    required void Function(int sent) onProgress,
  }) async {
    if (file.length > limit) {
      return FavoriteUploadOutcome.tooLarge;
    }
    try {
      final FavoriteUploadResult result = await ref
          .read(favoriteItemsRepositoryProvider)
          .uploadFile(
            data: file.open(),
            length: file.length,
            contentType: file.contentType.isEmpty
                ? _kFallbackContentType
                : file.contentType,
            filename: file.name,
            cancelToken: token,
            onProgress: onProgress,
          );
      if (!ref.mounted) {
        return FavoriteUploadOutcome.cancelled;
      }
      ref.read(favoriteItemsProvider.notifier).applyUploaded(result.item);
      return result.created
          ? FavoriteUploadOutcome.added
          : FavoriteUploadOutcome.existing;
    } on Object catch (error, stackTrace) {
      if (token.isCancelled) {
        return FavoriteUploadOutcome.cancelled;
      }
      talker.error(
        '[Favorites] Upload of ${file.name} failed',
        error,
        stackTrace,
      );
      final String? code = ApiException.from(error).code;
      return switch (code == null ? null : sdk.ApiErrorCode.fromJson(code)) {
        sdk.ApiErrorCode.fileSizeTooLarge => FavoriteUploadOutcome.tooLarge,
        sdk.ApiErrorCode.mediaMetadataError =>
          FavoriteUploadOutcome.unsupported,
        sdk.ApiErrorCode.contentBlocked => FavoriteUploadOutcome.blocked,
        _ => FavoriteUploadOutcome.failed,
      };
    }
  }

  String? _failureText(
    FluxerLocalizations l10n,
    String name,
    FavoriteUploadOutcome outcome,
    int limit,
  ) => switch (outcome) {
    FavoriteUploadOutcome.tooLarge => l10n.favoriteItemsUploadTooLarge(
      name,
      favoriteFileSize(l10n, limit),
    ),
    FavoriteUploadOutcome.unsupported => l10n.favoriteItemsUploadUnsupported(
      name,
    ),
    FavoriteUploadOutcome.failed => l10n.favoriteItemsUploadFailed(name),
    FavoriteUploadOutcome.added ||
    FavoriteUploadOutcome.existing ||
    FavoriteUploadOutcome.blocked ||
    FavoriteUploadOutcome.cancelled => null,
  };
}
