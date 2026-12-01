import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_dart/gateway.dart';

void main() {
  ProviderContainer makeContainer() {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    return container;
  }

  const StageAudienceRanges firstPage = <(int, int)>[(0, 99)];

  GatewayStageAudienceItem item(String userId) => GatewayStageAudienceItem(
    voiceState: VoiceState(userId: userId, channelId: 'c1', suppress: true),
  );

  test('applies audience list ops in order', () {
    final ProviderContainer container = makeContainer();
    container.read(stageAudienceProvider(readAccountUserId(container)).notifier)
      ..subscribe('g1', 'c1', firstPage)
      ..apply(
        StageAudienceListUpdateEvent(
          guildId: 'g1',
          channelId: 'c1',
          count: 2,
          ops: <GatewayStageAudienceOp>[
            GatewayStageAudienceSyncOp(
              start: 0,
              end: 99,
              items: <GatewayStageAudienceItem>[item('a'), item('b')],
            ),
            GatewayStageAudienceInsertOp(index: 0, item: item('c')),
            const GatewayStageAudienceDeleteOp(index: 2),
          ],
        ),
      );
    final StageAudienceList list = container.read(
      stageAudienceProvider(readAccountUserId(container)),
    )!;
    expect(list.count, 2);
    expect(list.items.map((StageAudienceEntry? e) => e?.userId), <String>[
      'c',
      'a',
    ]);
  });

  test('subscribing again after the channel is deleted restores the list', () {
    final ProviderContainer container = makeContainer();
    container.read(stageAudienceProvider(readAccountUserId(container)).notifier)
      ..subscribe('g1', 'c1', firstPage)
      ..handleChannelDelete('c1')
      ..subscribe('g1', 'c1', firstPage);
    expect(
      container.read(stageAudienceProvider(readAccountUserId(container))),
      isNotNull,
    );
  });
}
