import 'dart:async';

// ignore: depend_on_referenced_packages -- transitive platform interface of connectivity_plus
import 'package:connectivity_plus_platform_interface/connectivity_plus_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/linux/safe_connectivity_platform.dart';

class _FakeConnectivityPlatform extends ConnectivityPlatform {
  Future<List<ConnectivityResult>> Function()? onCheck;
  // ignore: close_sinks -- closed explicitly by each test
  final StreamController<List<ConnectivityResult>> controller =
      StreamController<List<ConnectivityResult>>.broadcast();

  @override
  Future<List<ConnectivityResult>> checkConnectivity() =>
      onCheck?.call() ??
      Future<List<ConnectivityResult>>.value(const <ConnectivityResult>[
        ConnectivityResult.ethernet,
      ]);

  @override
  Stream<List<ConnectivityResult>> get onConnectivityChanged =>
      controller.stream;
}

void main() {
  test('passes healthy Linux connectivity results through unchanged', () async {
    final _FakeConnectivityPlatform inner = _FakeConnectivityPlatform()
      ..onCheck = () async => const <ConnectivityResult>[
        ConnectivityResult.wifi,
      ];
    final SafeLinuxConnectivityPlatform safe = SafeLinuxConnectivityPlatform(
      inner,
      checkTimeout: const Duration(milliseconds: 50),
    );
    expect(await safe.checkConnectivity(), const <ConnectivityResult>[
      ConnectivityResult.wifi,
    ]);
    await inner.controller.close();
  });

  test('falls back to online when NetworkManager check hangs', () async {
    final Completer<List<ConnectivityResult>> stuck =
        Completer<List<ConnectivityResult>>();
    final _FakeConnectivityPlatform inner = _FakeConnectivityPlatform()
      ..onCheck = () => stuck.future;
    final SafeLinuxConnectivityPlatform safe = SafeLinuxConnectivityPlatform(
      inner,
      checkTimeout: const Duration(milliseconds: 20),
    );
    expect(await safe.checkConnectivity(), const <ConnectivityResult>[
      ConnectivityResult.other,
    ]);
    await inner.controller.close();
  });

  test('absorbs errors from checkConnectivity and change stream', () async {
    final _FakeConnectivityPlatform inner = _FakeConnectivityPlatform()
      ..onCheck = () => Future<List<ConnectivityResult>>.error(
        StateError('D-Bus unavailable'),
      );
    final SafeLinuxConnectivityPlatform safe = SafeLinuxConnectivityPlatform(
      inner,
      checkTimeout: const Duration(milliseconds: 50),
    );
    expect(await safe.checkConnectivity(), const <ConnectivityResult>[
      ConnectivityResult.other,
    ]);

    final List<List<ConnectivityResult>> seen = <List<ConnectivityResult>>[];
    final StreamSubscription<List<ConnectivityResult>> sub = safe
        .onConnectivityChanged
        .listen(seen.add);
    inner.controller.addError(StateError('stream broken'));
    inner.controller.add(const <ConnectivityResult>[
      ConnectivityResult.ethernet,
    ]);
    await Future<void>.delayed(Duration.zero);
    expect(seen, <List<ConnectivityResult>>[
      const <ConnectivityResult>[ConnectivityResult.ethernet],
    ]);
    await sub.cancel();
    await inner.controller.close();
  });
}
