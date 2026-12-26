import 'dart:async';

import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/reconnect_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'link_probe_provider.g.dart';

const Duration kGatewayLinkProbeInterval = Duration(seconds: 15);

@Riverpod(keepAlive: true)
class GatewayLinkProbe extends _$GatewayLinkProbe {
  Timer? _cooldown;

  @override
  void build() {
    ref.onDispose(() => _cooldown?.cancel());
  }

  void requestFailed() {
    if (_cooldown != null || !ref.read(gatewayHasAuthTokenProvider)) {
      return;
    }
    final GatewayConnection connection = ref.read(gatewayConnectionProvider);
    if (connection.state != GatewayState.connected) {
      return;
    }
    _cooldown = Timer(kGatewayLinkProbeInterval, () => _cooldown = null);
    unawaited(connection.verifyLiveness(timeout: kGatewayProbeTimeout));
  }
}
