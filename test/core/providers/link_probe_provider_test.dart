import 'package:dio/dio.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/link_probe_provider.dart';
import 'package:fluxer_dart/gateway.dart';

class _ProbedConnection extends GatewayConnection {
  _ProbedConnection() : super(token: 'test', dio: Dio());

  GatewayState current = GatewayState.connected;
  int probes = 0;

  @override
  GatewayState get state => current;

  @override
  Future<bool> verifyLiveness({
    Duration timeout = kGatewayLivenessTimeout,
  }) async {
    probes++;
    return true;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('failed requests probe a connected gateway once per interval', () {
    fakeAsync((FakeAsync async) {
      final _ProbedConnection connection = _ProbedConnection();
      final ProviderContainer container = ProviderContainer(
        overrides: [
          gatewayHasAuthTokenProvider.overrideWithValue(true),
          gatewayConnectionProvider.overrideWithValue(connection),
        ],
      );
      final GatewayLinkProbe probe =
          container.read(gatewayLinkProbeProvider.notifier)
            ..requestFailed()
            ..requestFailed();
      expect(connection.probes, 1);

      async.elapse(kGatewayLinkProbeInterval);
      probe.requestFailed();
      expect(connection.probes, 2);

      async.elapse(kGatewayLinkProbeInterval);
      connection.current = GatewayState.reconnecting;
      probe.requestFailed();
      expect(connection.probes, 2);
      container.dispose();
    });
  });
}
