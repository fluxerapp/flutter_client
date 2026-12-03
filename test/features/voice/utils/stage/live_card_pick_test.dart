import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_candidate.dart';
import 'package:fluxer_app/features/voice/utils/stage/live_card_pick.dart';

void main() {
  StageLiveCardCandidate candidate(
    String channelId, {
    required int position,
    required int listeners,
    int speakers = 1,
  }) => (
    instance: StageInstance(
      id: 'i-$channelId',
      guildId: 'g1',
      channelId: channelId,
      topic: 'Topic $channelId',
    ),
    position: position,
    counts: (speakers: speakers, listeners: listeners),
  );

  final List<StageLiveCardCandidate> candidates = <StageLiveCardCandidate>[
    candidate('a', position: 2, listeners: 10),
    candidate('b', position: 1, listeners: 10),
    candidate('c', position: 0, listeners: 3),
  ];

  test('prefers the biggest stage, then the lowest position', () {
    expect(
      pickStageLiveCard(
        candidates: candidates,
        connectedChannelId: null,
        dismissedInstanceIds: const <String>{},
        canView: (_) => true,
      )?.instance.channelId,
      'b',
    );
  });

  test('skips connected, dismissed and hidden stages', () {
    expect(
      pickStageLiveCard(
        candidates: candidates,
        connectedChannelId: 'b',
        dismissedInstanceIds: const <String>{'i-a'},
        canView: (String id) => id != 'z',
      )?.instance.channelId,
      'c',
    );
    expect(
      pickStageLiveCard(
        candidates: candidates,
        connectedChannelId: null,
        dismissedInstanceIds: const <String>{},
        canView: (_) => false,
      ),
      isNull,
    );
  });
}
