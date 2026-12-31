import 'package:flutter/widgets.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/features/voice/providers/system_pip_providers.dart';
import 'package:riverpod/riverpod.dart' show ProviderSubscription;
import 'package:riverpod_annotation/riverpod_annotation.dart';

typedef _Waiting = ({VoidCallback action, bool focused, bool anyAccount});

class ForegroundGate {
  ForegroundGate(this._ref);

  final Ref Function() _ref;
  final Map<Object, _Waiting> _waiting = <Object, _Waiting>{};
  List<ProviderSubscription<bool>> _subscriptions =
      const <ProviderSubscription<bool>>[];
  AppLifecycleListener? _lifecycle;

  void run(
    Object key,
    VoidCallback action, {
    bool focused = false,
    bool anyAccount = false,
  }) {
    _waiting[key] = (action: action, focused: focused, anyAccount: anyAccount);
    _open();
    if (_waiting.isNotEmpty && _lifecycle == null) {
      _watch();
    }
  }

  void cancel(Object key) {
    _waiting.remove(key);
    _unwatchWhenIdle();
  }

  void close() {
    _waiting.clear();
    _unwatchWhenIdle();
  }

  bool _isOpen(_Waiting waiting) {
    final Ref ref = _ref();
    if (ref.read(voiceSystemPipActiveProvider)) {
      return false;
    }
    final AppLifecycleState? state = WidgetsBinding.instance.lifecycleState;
    final bool isFocused = state == null || state == AppLifecycleState.resumed;
    return waiting.anyAccount
        ? isFocused
        : ref.read(appUiForegroundProvider) && (isFocused || !waiting.focused);
  }

  void _open() {
    for (final MapEntry<Object, _Waiting> entry in _waiting.entries.toList()) {
      if (_waiting[entry.key] == entry.value && _isOpen(entry.value)) {
        _waiting.remove(entry.key);
        entry.value.action();
      }
    }
    _unwatchWhenIdle();
  }

  void _watch() {
    _lifecycle = AppLifecycleListener(onResume: _open);
    _subscriptions = <ProviderSubscription<bool>>[
      for (final ProviderListenable<bool> source in <ProviderListenable<bool>>[
        appUiForegroundProvider,
        voiceSystemPipActiveProvider,
      ])
        _ref().container.listen<bool>(source, (_, _) => _open()),
    ];
  }

  void _unwatchWhenIdle() {
    if (_waiting.isNotEmpty) {
      return;
    }
    _lifecycle?.dispose();
    _lifecycle = null;
    for (final ProviderSubscription<bool> subscription in _subscriptions) {
      subscription.close();
    }
    _subscriptions = const <ProviderSubscription<bool>>[];
  }
}
