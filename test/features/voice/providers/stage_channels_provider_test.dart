import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/voice/domain/stage_channels_state.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_dart/gateway.dart';

void main() {
  ProviderContainer makeContainer() {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    return container;
  }

  const GatewayStageInstance instance = GatewayStageInstance(
    id: 's1',
    guildId: 'g1',
    channelId: 'c1',
    topic: 'Town hall',
    privacyLevel: 2,
  );

  test('tracks live stages and remembers when one ended', () {
    final ProviderContainer container = makeContainer();
    final StageChannels stages = container.read(
      stageChannelsProvider(readAccountUserId(container)).notifier,
    )..upsertInstance(instance);
    expect(
      container
          .read(stageChannelsProvider(readAccountUserId(container)))
          .instances['c1']
          ?.topic,
      'Town hall',
    );
    stages.deleteInstance(id: 'other', channelId: 'c1');
    expect(
      container
          .read(stageChannelsProvider(readAccountUserId(container)))
          .instances
          .containsKey('c1'),
      isTrue,
    );
    stages.deleteInstance(id: 's1', channelId: 'c1');
    final StageChannelsState state = container.read(
      stageChannelsProvider(readAccountUserId(container)),
    );
    expect(state.instances.containsKey('c1'), isFalse);
    expect(state.ended, contains('c1'));
    stages.upsertInstance(instance);
    expect(
      container.read(stageChannelsProvider(readAccountUserId(container))).ended,
      isEmpty,
    );
  });

  test('deleting the channel drops the closing stage straight away', () {
    final ProviderContainer container = makeContainer();
    container.read(stageChannelsProvider(readAccountUserId(container)).notifier)
      ..upsertInstance(instance)
      ..deleteInstance(id: 's1', channelId: 'c1');
    expect(
      container
          .read(stageChannelsProvider(readAccountUserId(container)))
          .closing
          .containsKey('c1'),
      isTrue,
    );
    container
        .read(stageChannelsProvider(readAccountUserId(container)).notifier)
        .handleChannelDelete('c1');
    final StageChannelsState state = container.read(
      stageChannelsProvider(readAccountUserId(container)),
    );
    expect(state.closing, isEmpty);
    expect(state.ended, isEmpty);
  });

  test('drops a guild stage data when the guild goes away', () {
    final ProviderContainer container = makeContainer();
    container.read(stageChannelsProvider(readAccountUserId(container)).notifier)
      ..upsertInstance(instance)
      ..applyCounts(
        'g1',
        const GatewayStageCounts(
          channelId: 'c1',
          listenerCount: 12,
          speakerCount: 2,
          requestCount: 1,
        ),
      )
      ..handleGuildDelete('g1');
    final StageChannelsState state = container.read(
      stageChannelsProvider(readAccountUserId(container)),
    );
    expect(state.instances, isEmpty);
    expect(state.counts, isEmpty);
  });

  group('stageSelfState', () {
    ProviderContainer inStage() {
      final ProviderContainer container = ProviderContainer(
        overrides: [
          voiceSessionProvider.overrideWith(_InStageVoiceSession.new),
        ],
      );
      addTearDown(container.dispose);
      return container;
    }

    void setSelf(ProviderContainer container, String? channelId) {
      container
          .read(voiceStatesMapProvider(readAccountUserId(container)).notifier)
          .update(
            VoiceState(
              userId: 'me',
              guildId: 'g1',
              channelId: channelId,
              connectionId: 'conn',
            ),
          );
    }

    test('ignores the own voice state until it reaches the stage', () {
      final ProviderContainer container = inStage();
      expect(container.read(stageSelfStateProvider('g1', 'c1')), isNull);
      setSelf(container, 'c2');
      expect(container.read(stageSelfStateProvider('g1', 'c1')), isNull);
      expect(
        container.read(stageSelfRoleProvider('g1', 'c1')),
        StageRole.audience,
      );
      setSelf(container, 'c1');
      expect(
        container.read(stageSelfRoleProvider('g1', 'c1')),
        StageRole.speaker,
      );
    });

    test('forgets the own voice state once it leaves', () {
      final ProviderContainer container = inStage();
      setSelf(container, 'c1');
      setSelf(container, null);
      expect(container.read(stageSelfStateProvider('g1', 'c1')), isNull);
    });
  });
}

class _InStageVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState(
    guildId: 'g1',
    channelId: 'c1',
    activeConnectionId: 'conn',
  );
}
