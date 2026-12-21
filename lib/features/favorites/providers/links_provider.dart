import 'dart:async';
import 'dart:collection';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/api_exception.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart'
    show currentUserIdProvider;
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/utils/links.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart' as sdk;

enum FavoriteLinkOutcome {
  added,
  existing,
  invalid,
  unsupported,
  blocked,
  cancelled,
  failed,
}

@immutable
class FavoriteLinkFailure {
  const FavoriteLinkFailure({required this.url, required this.reason});

  final String url;
  final FavoriteLinkOutcome reason;
}

@immutable
class FavoriteLinksState {
  const FavoriteLinksState({this.busy = false, this.total = 0, this.done = 0});

  final bool busy;
  final int total;
  final int done;

  FavoriteLinksState copyWith({bool? busy, int? total, int? done}) =>
      FavoriteLinksState(
        busy: busy ?? this.busy,
        total: total ?? this.total,
        done: done ?? this.done,
      );
}

typedef FavoriteLinkFailuresCallback =
    void Function(List<FavoriteLinkFailure> failures);

final NotifierProvider<FavoriteLinksNotifier, FavoriteLinksState>
favoriteLinksProvider =
    NotifierProvider<FavoriteLinksNotifier, FavoriteLinksState>(
      FavoriteLinksNotifier.new,
    );

class FavoriteLinksNotifier extends Notifier<FavoriteLinksState> {
  static const Duration _kProgressToastDuration = Duration(days: 1);

  final Queue<String> _queue = Queue<String>();
  CancelToken? _cancelToken;
  int _generation = 0;

  @override
  FavoriteLinksState build() {
    ref
      ..watch(currentUserIdProvider)
      ..onDispose(_reset);
    _reset();
    return const FavoriteLinksState();
  }

  void _reset() {
    _generation++;
    _cancelToken?.cancel();
    _cancelToken = null;
    _queue.clear();
  }

  void cancel() {
    final CancelToken? token = _cancelToken;
    if (token == null) {
      return;
    }
    token.cancel();
    _cancelToken = null;
    _queue.clear();
    state = const FavoriteLinksState();
  }

  void add(
    FluxerLocalizations l10n,
    List<String> urls, {
    required FavoriteLinkFailuresCallback onFailed,
  }) {
    final List<String> fresh = <String>[
      for (final String url in urls)
        if (!_queue.contains(url)) url,
    ];
    if (fresh.isEmpty) {
      return;
    }
    _queue.addAll(fresh);
    state = state.copyWith(total: state.total + fresh.length);
    if (!state.busy) {
      unawaited(_drain(l10n, onFailed));
    }
  }

  Future<void> _drain(
    FluxerLocalizations l10n,
    FavoriteLinkFailuresCallback onFailed,
  ) async {
    final int generation = _generation;
    final CancelToken token = CancelToken();
    _cancelToken = token;
    state = state.copyWith(busy: true);
    final ValueNotifier<String> progress = ValueNotifier<String>(
      _progressText(l10n),
    );
    final FluxerToast toast = FluxerToast(
      message: l10n.favoriteItemsAddingLinksSpoken,
      liveMessage: progress,
      duration: _kProgressToastDuration,
      action: FluxerToastAction(label: l10n.cancel, onPressed: cancel),
    );
    final Toast toasts = ref.read(toastProvider.notifier)..show(toast);
    int added = 0;
    int existing = 0;
    final List<FavoriteLinkFailure> failures = <FavoriteLinkFailure>[];
    try {
      while (_queue.isNotEmpty && !token.isCancelled) {
        final String url = _queue.removeFirst();
        final FavoriteLinkOutcome outcome = await _addLink(
          url,
          token,
          generation,
        );
        switch (outcome) {
          case FavoriteLinkOutcome.added:
            added++;
          case FavoriteLinkOutcome.existing:
            existing++;
          case FavoriteLinkOutcome.cancelled:
            break;
          case FavoriteLinkOutcome.invalid ||
              FavoriteLinkOutcome.unsupported ||
              FavoriteLinkOutcome.blocked ||
              FavoriteLinkOutcome.failed:
            failures.add(FavoriteLinkFailure(url: url, reason: outcome));
        }
        if (token.isCancelled) {
          break;
        }
        state = state.copyWith(done: state.done + 1);
        progress.value = _progressText(l10n);
        if (_queue.isNotEmpty && toasts.isIdle) {
          toasts.show(toast);
        }
      }
    } finally {
      toasts.hide(toast);
      progress.dispose();
      if (identical(_cancelToken, token)) {
        _cancelToken = null;
        _queue.clear();
        state = const FavoriteLinksState();
      }
    }
    if (generation != _generation) {
      return;
    }
    final List<String> parts = <String>[
      if (token.isCancelled) l10n.favoriteItemsLinksCancelled,
      if (added > 0) l10n.favoriteItemsLinksAdded(added),
      if (existing > 0) l10n.favoriteItemsLinksAlreadyFavorite(existing),
    ];
    if (parts.isNotEmpty) {
      toasts.show(
        FluxerToast(
          message: parts.reduce(l10n.favoriteItemsSentenceJoin),
          variant: FluxerToastVariant.success,
        ),
      );
    }
    if (failures.isNotEmpty) {
      onFailed(failures);
    }
  }

  String _progressText(FluxerLocalizations l10n) {
    final int total = state.total;
    final int current = state.done + 1 > total ? total : state.done + 1;
    return l10n.favoriteItemsAddingLink(current, total);
  }

  Future<FavoriteLinkOutcome> _addLink(
    String url,
    CancelToken token,
    int generation,
  ) async {
    try {
      final FavoriteItemsNotifier items = ref.read(
        favoriteItemsProvider.notifier,
      );
      final ({FavoriteItemWire wire, bool created}) result = await ref
          .read(favoriteItemsRepositoryProvider)
          .addLink(
            favoriteLinkTarget(url),
            items.newNonce(),
            cancelToken: token,
          );
      if (generation != _generation) {
        return FavoriteLinkOutcome.cancelled;
      }
      items.applyUploaded(result.wire);
      return result.created
          ? FavoriteLinkOutcome.added
          : FavoriteLinkOutcome.existing;
    } on Object catch (error, stackTrace) {
      if (token.isCancelled) {
        return FavoriteLinkOutcome.cancelled;
      }
      talker.error('[Favorites] Adding a link failed', error, stackTrace);
      final String? code = ApiException.from(error).code;
      return switch (code == null ? null : sdk.ApiErrorCode.fromJson(code)) {
        sdk.ApiErrorCode.invalidFormBody => FavoriteLinkOutcome.invalid,
        sdk.ApiErrorCode.mediaMetadataError => FavoriteLinkOutcome.unsupported,
        sdk.ApiErrorCode.contentBlocked => FavoriteLinkOutcome.blocked,
        _ => FavoriteLinkOutcome.failed,
      };
    }
  }
}
