import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/gateway/reconnect_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/transfer_provider.dart';
import 'package:fluxer_app/features/favorites/services/archive.dart';
import 'package:fluxer_app/features/favorites/services/file_fetch.dart';
import 'package:fluxer_app/features/favorites/services/importer.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/constants.dart' show LimitKeys;

const Duration _kProgressToastDuration = Duration(days: 1);
const List<String> _kImportExtensions = <String>['zip', 'txt'];
const String _kExportFolderPrefix = 'fluxer-favorites-';

String favoritesTransferProgressText(
  FluxerLocalizations l10n,
  FavoritesTransferState state,
) {
  final FavoritesTransferKind kind = state.kind ?? FavoritesTransferKind.export;
  if (state.total <= 0) {
    return kind == FavoritesTransferKind.export
        ? l10n.favoriteItemsExportPreparing
        : l10n.favoriteItemsImportPreparing;
  }
  return kind == FavoritesTransferKind.export
      ? l10n.favoriteItemsExportProgress(state.done, state.total)
      : l10n.favoriteItemsImportProgress(state.done, state.total);
}

String favoritesTransferRunningText(
  FluxerLocalizations l10n,
  FavoritesTransferKind kind,
) => kind == FavoritesTransferKind.export
    ? l10n.favoriteItemsExportRunning
    : l10n.favoriteItemsImportRunning;

String favoritesImportSummary(
  FluxerLocalizations l10n,
  FavoritesImportResult result,
) {
  final bool hasSummary = !result.cancelled || result.added > 0;
  final bool hasRestored = result.restored > 0;
  if (!result.cancelled && result.alreadyHere == 0 && !hasRestored) {
    return l10n.favoriteItemsImported(result.added);
  }
  if (result.cancelled && !hasSummary && !hasRestored) {
    return l10n.favoriteItemsImportCancelled;
  }
  if (!result.cancelled && result.added == 0 && result.alreadyHere == 0) {
    return l10n.favoriteItemsRestoredFiles(result.restored);
  }
  final bool nothingNew = !result.cancelled && result.added == 0;
  final List<String> parts = <String>[
    if (result.cancelled) l10n.favoriteItemsImportCancelledSentence,
    if (nothingNew) l10n.favoriteItemsNothingNew(result.alreadyHere),
    if (hasSummary && !nothingNew) ...<String>[
      l10n.favoriteItemsImportedSentence(result.added),
      if (result.alreadyHere > 0)
        l10n.favoriteItemsAlreadyHereSentence(result.alreadyHere),
    ],
    if (hasRestored) l10n.favoriteItemsRestoredFilesSentence(result.restored),
  ];
  return parts.reduce(
    (String first, String second) =>
        l10n.favoriteItemsSentenceJoin(first, second),
  );
}

String favoritesExportSummary(
  FluxerLocalizations l10n,
  FavoritesExportResult result,
) => result.missingFiles > 0
    ? l10n.favoriteItemsSentenceJoin(
        l10n.favoriteItemsExportedSentence(result.exported),
        l10n.favoriteItemsMissingFilesSentence(result.missingFiles),
      )
    : l10n.favoriteItemsExported(result.exported);

class _TransferRun {
  _TransferRun(this.container, this.l10n);

  final ProviderContainer container;
  final FluxerLocalizations l10n;
  FluxerToast? _progressToast;
  ValueNotifier<String>? _progressText;
  ProviderSubscription<FavoritesTransferState>? _subscription;

  Toast get _toasts => container.read(toastProvider.notifier);

  FavoritesTransferNotifier get transfer =>
      container.read(favoritesTransferProvider.notifier);

  void toast(String message, {bool error = false}) => _toasts.show(
    FluxerToast(
      message: message,
      variant: error ? FluxerToastVariant.danger : FluxerToastVariant.success,
    ),
  );

  void info(String message) => _toasts.show(FluxerToast(message: message));

  void showProgress(FavoritesTransferKind kind) {
    final ValueNotifier<String> text = ValueNotifier<String>(
      favoritesTransferProgressText(l10n, FavoritesTransferState(kind: kind)),
    );
    _progressText = text;
    _subscription = container.listen<FavoritesTransferState>(
      favoritesTransferProvider,
      (FavoritesTransferState? _, FavoritesTransferState next) {
        if (next.kind == kind) {
          text.value = favoritesTransferProgressText(l10n, next);
        }
      },
    );
    final FluxerToast progress = FluxerToast(
      message: favoritesTransferRunningText(l10n, kind),
      liveMessage: text,
      duration: _kProgressToastDuration,
      action: FluxerToastAction(label: l10n.cancel, onPressed: transfer.cancel),
    );
    _progressToast = progress;
    _toasts.show(progress);
  }

  void hideProgress() {
    _subscription?.close();
    _subscription = null;
    final FluxerToast? progress = _progressToast;
    _progressToast = null;
    if (progress != null) {
      _toasts.hide(progress);
    }
    _progressText?.dispose();
    _progressText = null;
  }
}

Future<void> exportFavorites(
  BuildContext context, {
  List<FavoriteItem>? items,
  bool progressToast = true,
}) => exportFavoritesWith(
  ProviderScope.containerOf(context, listen: false),
  FluxerLocalizations.of(context),
  items: items,
  progressToast: progressToast,
);

Future<void> exportFavoritesWith(
  ProviderContainer container,
  FluxerLocalizations l10n, {
  List<FavoriteItem>? items,
  bool progressToast = true,
  Future<bool> Function(String fileName, String path)? save,
}) async {
  final _TransferRun run = _TransferRun(container, l10n);
  final FavoritesTransferToken? token = run.transfer.start(
    FavoritesTransferKind.export,
  );
  if (token == null) {
    run.toast(l10n.favoriteItemsTransferBusy, error: true);
    return;
  }
  if (progressToast) {
    run.showProgress(FavoritesTransferKind.export);
  }
  Directory? workDir;
  try {
    final List<FavoriteItemWire> wires = items != null
        ? <FavoriteItemWire>[
            for (final FavoriteItem item in items)
              if (!item.optimistic) item.wire,
          ]
        : await container.read(favoriteItemsProvider.notifier).fetchAllWires();
    token.check();
    if (wires.isEmpty) {
      run
        ..hideProgress()
        ..info(l10n.favoriteItemsNothingToExport);
      return;
    }
    run.transfer.setTotal(token, wires.length);
    final FavoritesCopiesState copies = container.read(favoritesCopiesProvider);
    final FavoritesCopiesNotifier copiesNotifier = container.read(
      favoritesCopiesProvider.notifier,
    );
    final FavoritesFileFetcher fetcher = container.read(
      favoritesFileFetcherProvider,
    );
    workDir = await Directory.systemTemp.createTemp(_kExportFolderPrefix);
    final FavoritesExportResult result = await buildFavoritesArchive(
      wires,
      fetch: fetcher.downloadTo,
      readLocal: copies.available ? copiesNotifier.copyLocalTo : null,
      token: token,
      workDir: workDir.path,
      onStep: () => run.transfer.step(token),
    );
    run.hideProgress();
    final bool saved = await (save ?? _saveArchive)(
      favoritesArchiveFileName(),
      result.path,
    );
    if (saved) {
      run.toast(favoritesExportSummary(l10n, result));
    }
  } on FavoritesTransferCancelled {
    run
      ..hideProgress()
      ..toast(l10n.favoriteItemsExportCancelled);
  } on Object catch (error, stackTrace) {
    talker.error('[Favorites] Export failed', error, stackTrace);
    run
      ..hideProgress()
      ..toast(l10n.favoriteItemsExportFailed, error: true);
  } finally {
    run.hideProgress();
    run.transfer.finish(token);
    unawaited(_deleteQuietly(workDir));
  }
}

Future<void> _deleteQuietly(Directory? directory) async {
  if (directory == null) {
    return;
  }
  try {
    await directory.delete(recursive: true);
  } on FileSystemException catch (error) {
    talker.warning('[Favorites] Could not clean up the export folder: $error');
  }
}

Future<bool> _saveArchive(String fileName, String path) async {
  final bool desktop = isFluxerDesktopOs;
  final Uint8List bytes = desktop
      ? Uint8List(0)
      : await File(path).readAsBytes();
  final Uri? saved = await FilePicker.saveFile(
    fileName: fileName,
    bytes: bytes,
    type: FileType.custom,
    allowedExtensions: const <String>['zip'],
  );
  if (saved == null) {
    return false;
  }
  if (saved.scheme == 'file') {
    final String target = saved.toFilePath();
    if (desktop) {
      await File(path).copy(target);
    } else if (!File(target).existsSync() ||
        File(target).lengthSync() != bytes.length) {
      await File(target).writeAsBytes(bytes, flush: true);
    }
  }
  return true;
}

Future<void> pickAndImportFavorites(
  BuildContext context, {
  bool progressToast = true,
}) async {
  final ProviderContainer container = ProviderScope.containerOf(
    context,
    listen: false,
  );
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final PlatformFile? file;
  try {
    file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: _kImportExtensions,
    );
  } on Object catch (error) {
    talker.warning('[Favorites] Could not pick an import file: $error');
    return;
  }
  if (file == null) {
    return;
  }
  await importFavoritesWith(
    container,
    l10n,
    read: file.readAsBytes,
    progressToast: progressToast,
  );
}

Future<void> _whenOnline(
  ProviderContainer container,
  FavoritesTransferToken token,
) {
  if (!container.read(gatewayDeviceOfflineProvider) || token.cancelled) {
    return Future<void>.value();
  }
  final Completer<void> online = Completer<void>();
  late final ProviderSubscription<bool> subscription;
  void done() {
    if (!online.isCompleted) {
      online.complete();
      subscription.close();
    }
  }

  subscription = container.listen<bool>(gatewayDeviceOfflineProvider, (
    bool? _,
    bool offline,
  ) {
    if (!offline) {
      done();
    }
  });
  unawaited(token.whenCancelled.then((_) => done()));
  return online.future;
}

Future<void> importFavoritesWith(
  ProviderContainer container,
  FluxerLocalizations l10n, {
  required Future<Uint8List> Function() read,
  bool progressToast = true,
  Duration pollInterval = const Duration(milliseconds: 1500),
}) async {
  final _TransferRun run = _TransferRun(container, l10n);
  final FavoritesTransferToken? token = run.transfer.start(
    FavoritesTransferKind.import,
  );
  if (token == null) {
    run.toast(l10n.favoriteItemsTransferBusy, error: true);
    return;
  }
  if (progressToast) {
    run.showProgress(FavoritesTransferKind.import);
  }
  try {
    final Uint8List data = await read();
    final FavoritesParsedArchive parsed = await parseFavoritesArchive(
      data,
      container.read(instanceLimitProvider(LimitKeys.maxFavoriteTags)),
    );
    token.check();
    run.transfer.setTotal(token, parsed.items.length);
    final FavoritesImportResult result = await FavoritesImporter(
      items: container.read(favoriteItemsProvider.notifier),
      collection: () => container.read(favoriteItemsProvider),
      repository: container.read(favoriteItemsRepositoryProvider),
      l10n: l10n,
      maxUploadBytes: container.read(
        instanceLimitProvider(LimitKeys.maxAttachmentFileSize),
      ),
      token: token,
      onStep: () => run.transfer.step(token),
      waitOnline: () => _whenOnline(container, token),
      pollInterval: pollInterval,
    ).run(parsed);
    final FluxerToast summary = FluxerToast(
      message: favoritesImportSummary(l10n, result),
      variant: FluxerToastVariant.success,
    );
    run.hideProgress();
    final Toast toasts = container.read(toastProvider.notifier)..show(summary);
    if (result.failed > 0) {
      Timer(summary.displayDuration, () {
        toasts.show(
          FluxerToast(
            message: l10n.favoriteItemsImportSkipped(result.failed),
            variant: FluxerToastVariant.danger,
          ),
        );
      });
    }
  } on FavoritesTransferCancelled {
    run
      ..hideProgress()
      ..toast(l10n.favoriteItemsImportCancelled);
  } on Object catch (error, stackTrace) {
    talker.error('[Favorites] Import failed', error, stackTrace);
    run
      ..hideProgress()
      ..toast(
        error is FavoritesArchiveError &&
                error.reason == FavoritesArchiveErrorReason.newerVersion
            ? l10n.favoriteItemsImportNewer
            : l10n.favoriteItemsImportUnreadable,
        error: true,
      );
  } finally {
    run.hideProgress();
    run.transfer.finish(token);
  }
}
