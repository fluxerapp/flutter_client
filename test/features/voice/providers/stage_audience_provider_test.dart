import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_dart/gateway.dart';

void main() {
  ProviderContainer makeContainer() {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    return container;
  }

  GatewayStageAudienceRow row(
    String userId, {
    bool suppress = true,
    String? requestedAt,
  }) => GatewayStageAudienceRow(
    userId: userId,
    connectionId: 'conn-$userId',
    suppress: suppress,
    requestToSpeakTimestamp: requestedAt,
    user: GatewayStageAudienceUser(username: userId),
  );

  StageAudienceListUpdateEvent sync(
    List<GatewayStageAudienceRow> items, {
    int start = 0,
    int count = 2,
    String channelId = 'c1',
  }) => StageAudienceListUpdateEvent(
    guildId: 'g1',
    channelId: channelId,
    count: count,
    ops: <GatewayStageAudienceOp>[
      GatewayStageAudienceSyncOp(start: start, end: start + 99, items: items),
    ],
  );

  StageAudience notifier(ProviderContainer container) => container.read(
    stageAudienceProvider(readAccountUserId(container)).notifier,
  );

  StageAudienceList? list(ProviderContainer container) =>
      container.read(stageAudienceProvider(readAccountUserId(container)));

  test('applies SYNC ranges and resolves roles from the flat rows', () {
    final ProviderContainer container = makeContainer();
    notifier(container)
      ..setJoinedStage('g1', 'c1')
      ..apply(
        sync(<GatewayStageAudienceRow>[
          row('a', requestedAt: '2026-12-01T10:00:00.000Z'),
          row('b', suppress: false, requestedAt: '2026-12-01T10:00:00.000Z'),
        ]),
      );
    final StageAudienceList value = list(container)!;
    expect(value.loaded, isTrue);
    expect(value.fresh, isTrue);
    expect(value.items.map((StageAudienceRow? r) => r?.role), <StageRole>[
      StageRole.requesting,
      StageRole.invited,
    ]);
  });

  test('ignores updates for a stage that is not joined', () {
    final ProviderContainer container = makeContainer();
    notifier(container)
      ..setJoinedStage('g1', 'c1')
      ..apply(sync(<GatewayStageAudienceRow>[row('a')], channelId: 'c2'));
    expect(list(container)!.loaded, isFalse);
  });

  test('a stale list is rebuilt from the next SYNC', () {
    final ProviderContainer container = makeContainer();
    notifier(container)
      ..setJoinedStage('g1', 'c1')
      ..apply(sync(<GatewayStageAudienceRow>[row('a'), row('b')], count: 200))
      ..apply(
        sync(<GatewayStageAudienceRow>[row('c')], start: 100, count: 200),
      );
    expect(list(container)!.rowAt(100)?.userId, 'c');
    notifier(container)
      ..handleReady()
      ..apply(sync(<GatewayStageAudienceRow>[row('d')], count: 1));
    final StageAudienceList value = list(container)!;
    expect(value.count, 1);
    expect(value.items.map((StageAudienceRow? r) => r?.userId), <String>['d']);
  });

  test('leaving the stage clears the list', () {
    final ProviderContainer container = makeContainer();
    notifier(container)
      ..setJoinedStage('g1', 'c1')
      ..setJoinedStage(null, null);
    expect(list(container), isNull);
  });

  test('reset forgets the joined stage and its list', () {
    final ProviderContainer container = makeContainer();
    notifier(container)
      ..setJoinedStage('g1', 'c1')
      ..apply(sync(<GatewayStageAudienceRow>[row('a')], count: 1))
      ..reset();
    expect(list(container), isNull);
    expect(notifier(container).joinedStage, isNull);
  });
}
