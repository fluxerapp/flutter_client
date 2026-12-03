import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_watch_provider.dart';
import 'package:fluxer_dart/gateway.dart';

void main() {
  late _RecordingGatewayConnection connection;
  late ProviderContainer container;

  setUp(() {
    connection = _RecordingGatewayConnection();
    container = ProviderContainer(
      overrides: [
        gatewayConnectionProvider.overrideWithValue(connection),
        gatewayHasAuthTokenProvider.overrideWithValue(true),
      ],
    );
    container
        .read(stageChannelsProvider(readAccountUserId(container)).notifier)
        .handleReady(supported: true, guilds: const <GuildCreateData>[]);
    container.read(stageWatchesProvider);
  });

  tearDown(() => container.dispose());

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  test('the live card and the open stage share one watch list', () async {
    final ProviderSubscription<void> card = container.listen<void>(
      stageWatchSubscriptionProvider('g1', 'stage-a'),
      (_, _) {},
    );
    final ProviderSubscription<void> page = container.listen<void>(
      stageWatchSubscriptionProvider('g1', 'stage-b'),
      (_, _) {},
    );
    await settle();
    expect(connection.watched['g1'], <String>['stage-a', 'stage-b']);

    card.close();
    await settle();
    await settle();
    expect(connection.watched['g1'], <String>['stage-b']);

    page.close();
    await settle();
    await settle();
    expect(connection.watched['g1'], isEmpty);
  });

  test('a stage watched twice stays watched until both let go', () {
    final StageWatches watches = container.read(stageWatchesProvider.notifier)
      ..claim('g1', 'stage-a')
      ..claim('g1', 'stage-a');
    expect(connection.sent, hasLength(1));
    watches.release('g1', 'stage-a');
    expect(connection.sent, hasLength(1));
    watches.release('g1', 'stage-a');
    expect(connection.watched['g1'], isEmpty);
  });

  test('a watch claimed while offline goes out once resumed', () async {
    connection.connected = false;
    container.read(stageWatchesProvider.notifier).claim('g1', 'stage-a');
    expect(connection.sent, isEmpty);
    connection.connected = true;
    container.read(gatewaySessionRecoveryProvider.notifier).bump();
    await settle();
    expect(connection.watched['g1'], <String>['stage-a']);
  });

  test('a watch dropped while offline is cleared once resumed', () async {
    final StageWatches watches = container.read(stageWatchesProvider.notifier)
      ..claim('g1', 'stage-a');
    connection.connected = false;
    watches.release('g1', 'stage-a');
    expect(connection.watched['g1'], <String>['stage-a']);
    connection.connected = true;
    container.read(gatewaySessionRecoveryProvider.notifier).bump();
    await settle();
    expect(connection.watched['g1'], isEmpty);
  });

  test('a returning guild gets its watch list again', () {
    container.read(stageWatchesProvider.notifier)
      ..claim('g1', 'stage-a')
      ..resendGuild('g1')
      ..resendGuild('g2');
    expect(connection.sent, hasLength(2));
    expect(connection.watched.keys, <String>['g1']);
  });

  test('a fresh gateway session sends the watch list again', () async {
    container.read(stageWatchesProvider.notifier).claim('g1', 'stage-a');
    expect(connection.sent, hasLength(1));
    container.read(gatewayFullRecoveryProvider.notifier).bump();
    await settle();
    expect(connection.sent, hasLength(2));
    expect(connection.watched['g1'], <String>['stage-a']);
  });
}

class _RecordingGatewayConnection extends GatewayConnection {
  _RecordingGatewayConnection() : super(token: 'test', dio: Dio());

  final List<Map<String, LazyRequestSubscription>> sent =
      <Map<String, LazyRequestSubscription>>[];

  Map<String, List<String>?> get watched => <String, List<String>?>{
    for (final Map<String, LazyRequestSubscription> request in sent)
      for (final MapEntry<String, LazyRequestSubscription> entry
          in request.entries)
        entry.key: entry.value.stageWatch,
  };

  bool connected = true;

  @override
  GatewayState get state =>
      connected ? GatewayState.connected : GatewayState.disconnected;

  @override
  void sendLazyRequest({
    required Map<String, LazyRequestSubscription> subscriptions,
  }) {
    sent.add(subscriptions);
  }
}
