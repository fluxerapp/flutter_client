import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_action.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_candidate.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_kind.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_view.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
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

  group('pickStageLiveCard', () {
    test('prefers the biggest stage, then the lowest position', () {
      expect(
        pickStageLiveCard(
          candidates: candidates,
          connectedChannelId: null,
          isDismissed: (_) => false,
          canView: (_) => true,
        )?.instance.channelId,
        'b',
      );
    });

    test('ranks the connected stage first', () {
      expect(
        pickStageLiveCard(
          candidates: candidates,
          connectedChannelId: 'c',
          isDismissed: (_) => false,
          canView: (_) => true,
        )?.instance.channelId,
        'c',
      );
    });

    test('skips dismissed and hidden stages', () {
      expect(
        pickStageLiveCard(
          candidates: candidates,
          connectedChannelId: null,
          isDismissed: (String key) => key == 'i-b',
          canView: (String id) => id != 'a',
        )?.instance.channelId,
        'c',
      );
      expect(
        pickStageLiveCard(
          candidates: candidates,
          connectedChannelId: null,
          isDismissed: (_) => false,
          canView: (_) => false,
        ),
        isNull,
      );
    });
  });

  group('resolveStageLiveCard', () {
    const StageInstance remembered = StageInstance(
      id: 'i-a',
      guildId: 'g1',
      channelId: 'a',
      topic: 'Old topic',
    );

    ({StageLiveCardView? desired, bool forgetRemembered}) resolve({
      StageLiveCardCandidate? live,
      StageInstance? remembered,
      String? connected,
      Set<String> dismissed = const <String>{},
      Set<String> ended = const <String>{},
      Set<String> liveIds = const <String>{},
    }) => resolveStageLiveCard(
      live: live,
      remembered: remembered,
      connectedChannelId: connected,
      connectionId: 'conn',
      isDismissed: dismissed.contains,
      canView: (_) => true,
      hasEnded: ended.contains,
      isLive: liveIds.contains,
    );

    test('a live stage shows the live kind', () {
      final StageLiveCardView? view = resolve(live: candidates.first).desired;
      expect(view?.kind, StageLiveCardKind.live);
      expect(view?.dismissKey, 'i-a');
      expect(view?.key, 'live:a:i-a');
    });

    test('a remembered stage turns into waiting while connected', () {
      final StageLiveCardView? view = resolve(
        remembered: remembered,
        connected: 'a',
      ).desired;
      expect(view?.kind, StageLiveCardKind.waiting);
      expect(view?.topic, '');
    });

    test('a remembered stage that ended shows the ended kind', () {
      final StageLiveCardView? view = resolve(
        remembered: remembered,
        ended: <String>{'a'},
      ).desired;
      expect(view?.kind, StageLiveCardKind.ended);
      expect(view?.topic, 'Old topic');
    });

    test('a remembered stage is forgotten when it no longer applies', () {
      expect(resolve(remembered: remembered).forgetRemembered, isTrue);
      expect(
        resolve(
          remembered: remembered,
          ended: <String>{'a'},
          dismissed: <String>{'i-a'},
        ).forgetRemembered,
        isTrue,
      );
    });

    test('a connected stage that is not live waits with a session key', () {
      final StageLiveCardView? view = resolve(connected: 'z').desired;
      expect(view?.kind, StageLiveCardKind.waiting);
      expect(view?.dismissKey, 'z:conn');
      expect(view?.rememberDismiss, isFalse);
      expect(
        resolve(connected: 'z', dismissed: <String>{'z:conn'}).desired,
        isNull,
      );
    });
  });

  group('resolveStageLiveCardAction', () {
    StageLiveCardAction action({
      StageLiveCardKind kind = StageLiveCardKind.live,
      bool hidden = false,
      bool inStage = false,
      StageRole role = StageRole.audience,
      bool canConnect = true,
      bool moderator = false,
      bool pending = false,
      bool viewing = false,
      bool canManageSpeakers = false,
      bool canRequestToSpeak = false,
    }) => resolveStageLiveCardAction(
      kind: kind,
      hidden: hidden,
      inStage: inStage,
      role: role,
      canConnect: canConnect,
      moderator: moderator,
      pending: pending,
      viewing: viewing,
      canManageSpeakers: canManageSpeakers,
      canRequestToSpeak: canRequestToSpeak,
    );

    test('follows the upstream priority', () {
      expect(action(hidden: true), StageLiveCardAction.show);
      expect(
        action(kind: StageLiveCardKind.ended, moderator: true),
        StageLiveCardAction.start,
      );
      expect(
        action(kind: StageLiveCardKind.waiting, moderator: true, inStage: true),
        StageLiveCardAction.start,
      );
      expect(action(), StageLiveCardAction.join);
      expect(action(pending: true), StageLiveCardAction.joining);
      expect(action(inStage: true), StageLiveCardAction.open);
      expect(
        action(inStage: true, viewing: true, role: StageRole.requesting),
        StageLiveCardAction.cancelRequest,
      );
      expect(
        action(inStage: true, viewing: true, role: StageRole.invited),
        StageLiveCardAction.accept,
      );
      expect(
        action(inStage: true, viewing: true, canManageSpeakers: true),
        StageLiveCardAction.speak,
      );
      expect(
        action(inStage: true, viewing: true, canRequestToSpeak: true),
        StageLiveCardAction.request,
      );
      expect(
        action(inStage: true, viewing: true),
        StageLiveCardAction.listening,
      );
      expect(
        action(inStage: true, viewing: true, role: StageRole.speaker),
        StageLiveCardAction.onStage,
      );
      expect(
        action(canConnect: false, viewing: true),
        StageLiveCardAction.viewing,
      );
    });
  });
}
