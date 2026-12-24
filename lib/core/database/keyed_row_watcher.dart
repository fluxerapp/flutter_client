import 'dart:async';

import 'package:fluxer_app/core/database/drift_stream_utils.dart';

class KeyedRowWatcher<K extends Object, R extends Object> {
  KeyedRowWatcher({required this._updates, required this._load});

  final Stream<Object?> Function() _updates;
  // Only ever called with keys this watcher was given.
  // ignore: unsafe_variance
  final Future<Map<K, R>> Function(List<K> keys) _load;
  final Map<K, Set<_RowListener<R>>> _listeners = <K, Set<_RowListener<R>>>{};
  final Set<K> _pending = <K>{};
  StreamSubscription<Object?>? _subscription;
  bool _draining = false;

  Stream<R?> watch(K key) =>
      Stream<R?>.multi((MultiStreamController<R?> controller) {
        final _RowListener<R> listener = _RowListener<R>(controller);
        controller
          ..onPause = () {
            listener.paused = true;
          }
          ..onResume = () {
            listener.paused = false;
            _request(<K>[key]);
          }
          ..onCancel = () => _remove(key, listener);
        _add(key, listener);
      }, isBroadcast: true);

  void _add(K key, _RowListener<R> listener) {
    (_listeners[key] ??= <_RowListener<R>>{}).add(listener);
    _subscription ??= _updates().listen(
      (_) => _requestActive(),
      onDone: _close,
    );
    _request(<K>[key]);
  }

  void _remove(K key, _RowListener<R> listener) {
    final Set<_RowListener<R>>? listeners = _listeners[key];
    if (listeners == null) {
      return;
    }
    listeners.remove(listener);
    if (listeners.isNotEmpty) {
      return;
    }
    _listeners.remove(key);
    if (_listeners.isEmpty) {
      unawaited(_subscription?.cancel());
      _subscription = null;
    }
  }

  void _requestActive() => _request(<K>[
    for (final MapEntry<K, Set<_RowListener<R>>> entry in _listeners.entries)
      if (entry.value.any((_RowListener<R> listener) => !listener.paused))
        entry.key,
  ]);

  void _request(Iterable<K> keys) {
    _pending.addAll(keys);
    if (_draining || _pending.isEmpty) {
      return;
    }
    _draining = true;
    scheduleMicrotask(() => unawaited(_drain()));
  }

  Future<void> _drain() async {
    try {
      while (_pending.isNotEmpty) {
        final List<K> keys = _pending.where(_listeners.containsKey).toList();
        _pending.clear();
        if (keys.isNotEmpty) {
          await _reload(keys);
        }
      }
    } finally {
      _draining = false;
    }
  }

  Future<void> _reload(List<K> keys) async {
    final Map<K, R> rows;
    try {
      rows = await _load(keys);
    } on Object catch (error, stackTrace) {
      if (!isDriftCancellation(error)) {
        for (final K key in keys) {
          for (final _RowListener<R> listener in _activeListeners(key)) {
            listener.controller.addError(error, stackTrace);
          }
        }
      }
      return;
    }
    for (final K key in keys) {
      if (_pending.contains(key)) {
        continue;
      }
      for (final _RowListener<R> listener in _activeListeners(key)) {
        listener.emit(rows[key]);
      }
    }
  }

  List<_RowListener<R>> _activeListeners(K key) => <_RowListener<R>>[
    for (final _RowListener<R> listener
        in _listeners[key] ?? <_RowListener<R>>{})
      if (!listener.paused) listener,
  ];

  void _close() {
    final List<_RowListener<R>> open = <_RowListener<R>>[
      for (final Set<_RowListener<R>> listeners in _listeners.values)
        ...listeners,
    ];
    _listeners.clear();
    _pending.clear();
    _subscription = null;
    for (final _RowListener<R> listener in open) {
      unawaited(listener.controller.close());
    }
  }
}

class _RowListener<R extends Object> {
  _RowListener(this.controller);

  final MultiStreamController<R?> controller;
  bool paused = false;
  bool _emitted = false;
  R? _last;

  void emit(R? row) {
    if (_emitted && _last == row) {
      return;
    }
    _emitted = true;
    _last = row;
    controller.add(row);
  }
}
