import 'dart:async';
import 'dart:io';

// ignore: depend_on_referenced_packages -- transitive platform interface of connectivity_plus
import 'package:connectivity_plus_platform_interface/connectivity_plus_platform_interface.dart';
import 'package:fluxer_app/core/desktop/linux/desktop_integration.dart';
import 'package:fluxer_app/core/talker.dart';

const Duration _kDefaultCheckTimeout = Duration(seconds: 2);
const List<ConnectivityResult> _kFallbackConnectivity = <ConnectivityResult>[
  ConnectivityResult.other,
];

/// Wraps the Linux NetworkManager connectivity plugin inside sandboxed desktop
/// packages (Flatpak/Snap) so missing or stalled system D-Bus access cannot
/// hang LiveKit voice connections indefinitely.
class SafeLinuxConnectivityPlatform extends ConnectivityPlatform {
  SafeLinuxConnectivityPlatform(
    this._inner, {
    this.checkTimeout = _kDefaultCheckTimeout,
  });

  final ConnectivityPlatform _inner;
  final Duration checkTimeout;
  StreamController<List<ConnectivityResult>>? _controller;
  // ignore: cancel_subscriptions -- cancelled in _stopListening
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  @override
  Future<List<ConnectivityResult>> checkConnectivity() async {
    try {
      return await _inner.checkConnectivity().timeout(checkTimeout);
    } on Object catch (error) {
      talker.warning(
        '[Connectivity] Linux connectivity check failed/timed out; '
        'assuming online fallback: $error',
      );
      return _kFallbackConnectivity;
    }
  }

  @override
  Stream<List<ConnectivityResult>> get onConnectivityChanged {
    _controller ??= StreamController<List<ConnectivityResult>>.broadcast(
      onListen: _startListening,
      onCancel: _stopListening,
    );
    return _controller!.stream;
  }

  void _startListening() {
    if (_subscription != null) {
      return;
    }
    try {
      _subscription = _inner.onConnectivityChanged.listen(
        (List<ConnectivityResult> results) {
          _controller?.add(results);
        },
        onError: (Object error, StackTrace stackTrace) {
          talker.warning(
            '[Connectivity] Linux connectivity stream failed; ignoring: $error',
          );
        },
      );
    } on Object catch (error) {
      talker.warning(
        '[Connectivity] Could not subscribe to Linux connectivity stream: '
        '$error',
      );
    }
  }

  Future<void> _stopListening() async {
    final StreamSubscription<List<ConnectivityResult>>? sub = _subscription;
    _subscription = null;
    try {
      await sub?.cancel();
    } on Object {
      // Ignore teardown errors from an unavailable NetworkManager bus.
    }
  }
}

void installSafeLinuxConnectivityPlatform({Map<String, String>? environment}) {
  if (!Platform.isLinux) {
    return;
  }
  final Map<String, String> env = environment ?? Platform.environment;
  if (!linuxDesktopIsSandboxed(env)) {
    return;
  }
  final ConnectivityPlatform current = ConnectivityPlatform.instance;
  if (current is SafeLinuxConnectivityPlatform) {
    return;
  }
  ConnectivityPlatform.instance = SafeLinuxConnectivityPlatform(current);
}
