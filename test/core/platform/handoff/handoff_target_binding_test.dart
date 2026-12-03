import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/platform/handoff/handoff_target_binding.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_handoff/fluxer_handoff.dart';

const String _channel =
    'dev.flutter.pigeon.fluxer_handoff.HandoffHostApi.setHandoffTarget';

RouteState _route(String location) => RouteState(
  location: location,
  activeBranchLocation: null,
  activeBranchIndex: 0,
  kind: RouteKind.channelsRoot,
  guildId: null,
  channelId: null,
);

class _FakeRouteState extends RouteStateNotifier {
  @override
  RouteState build() => _route('/loading');

  void go(String location) => state = _route(location);
}

class _PendingWellKnown extends WellKnown {
  @override
  Future<WellKnownFluxerResponse> build() =>
      Completer<WellKnownFluxerResponse>().future;
}

class _TargetCodec extends StandardMessageCodec {
  const _TargetCodec();

  @override
  Object? readValueOfType(int type, ReadBuffer buffer) {
    if (type == 129) {
      return readValue(buffer);
    }
    return super.readValueOfType(type, buffer);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('publishes route changes while the binding is only read', () async {
    debugSetHandoffSupported(value: true);
    addTearDown(() => debugSetHandoffSupported(value: null));
    final List<Object?> sent = <Object?>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(_channel, (ByteData? data) async {
          final Object? args = const _TargetCodec().decodeMessage(data);
          sent.add((args! as List<Object?>).single);
          return const StandardMessageCodec().encodeMessage(<Object?>[]);
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMessageHandler(_channel, null),
    );
    final ProviderContainer container = ProviderContainer(
      overrides: [
        routeStateProvider.overrideWith(_FakeRouteState.new),
        wellKnownProvider.overrideWith(_PendingWellKnown.new),
        instanceWebAppBaseUrlProvider.overrideWithValue(
          'https://web.fluxer.app',
        ),
      ],
    );
    addTearDown(container.dispose);

    container.read(handoffTargetBindingProvider);
    await pumpEventQueue();
    container.read(authStateProvider.notifier).setAuthenticated(value: true);
    await pumpEventQueue();
    (container.read(routeStateProvider.notifier) as _FakeRouteState).go(
      '/channels/111/222',
    );
    await pumpEventQueue();
    (container.read(routeStateProvider.notifier) as _FakeRouteState).go(
      '/channels/111/222/333',
    );
    await pumpEventQueue();
    container.read(authStateProvider.notifier).setAuthenticated(value: false);
    await pumpEventQueue();

    expect(sent, <Object?>[
      null,
      <Object?>['/channels/111/222', 'https://web.fluxer.app'],
      null,
    ]);
  });
}
