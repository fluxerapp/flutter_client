import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';

enum FavoritesTransferKind { export, import }

class FavoritesTransferCancelled implements Exception {
  const FavoritesTransferCancelled();
}

class FavoritesTransferToken {
  final Completer<void> _cancelled = Completer<void>();

  bool get cancelled => _cancelled.isCompleted;

  Future<void> get whenCancelled => _cancelled.future;

  void cancel() {
    if (!_cancelled.isCompleted) {
      _cancelled.complete();
    }
  }

  void check() {
    if (cancelled) {
      throw const FavoritesTransferCancelled();
    }
  }
}

class FavoritesTransferState {
  const FavoritesTransferState({this.kind, this.done = 0, this.total = 0});

  final FavoritesTransferKind? kind;
  final int done;
  final int total;

  bool get busy => kind != null;
}

final NotifierProvider<FavoritesTransferNotifier, FavoritesTransferState>
favoritesTransferProvider =
    NotifierProvider<FavoritesTransferNotifier, FavoritesTransferState>(
      FavoritesTransferNotifier.new,
    );

class FavoritesTransferNotifier extends Notifier<FavoritesTransferState> {
  FavoritesTransferToken? _token;

  @override
  FavoritesTransferState build() {
    ref.watch(currentUserIdProvider);
    _token?.cancel();
    _token = null;
    return const FavoritesTransferState();
  }

  FavoritesTransferToken? start(FavoritesTransferKind kind) {
    if (_token != null) {
      return null;
    }
    final FavoritesTransferToken token = FavoritesTransferToken();
    _token = token;
    state = FavoritesTransferState(kind: kind);
    return token;
  }

  void setTotal(FavoritesTransferToken token, int total) {
    if (identical(token, _token)) {
      state = FavoritesTransferState(kind: state.kind, total: total);
    }
  }

  void step(FavoritesTransferToken token) {
    if (!identical(token, _token)) {
      return;
    }
    final int done = state.done + 1;
    state = FavoritesTransferState(
      kind: state.kind,
      done: done > state.total ? state.total : done,
      total: state.total,
    );
  }

  void cancel() => _token?.cancel();

  void finish(FavoritesTransferToken token) {
    if (!identical(token, _token)) {
      return;
    }
    _token = null;
    state = const FavoritesTransferState();
  }
}
