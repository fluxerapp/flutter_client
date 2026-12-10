import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/voice/domain/stage_music_block.dart';
import 'package:fluxer_app/features/voice/domain/stage_music_signal.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_waiting_music.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_session_effects_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_waiting_music_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_announcer_provider.dart';
import 'package:fluxer_dart/gateway.dart';

const GatewayStageInstance _instance = GatewayStageInstance(
  id: 's1',
  guildId: 'g1',
  channelId: 'c1',
  topic: 'Town hall',
  privacyLevel: 2,
);

final NotifierProvider<_Joined, bool> _joinedProvider =
    NotifierProvider<_Joined, bool>(_Joined.new);

class _Joined extends Notifier<bool> {
  @override
  bool build() => false;

  void join() => state = true;
}

class _Music extends StageWaitingMusicState {
  final List<bool> wanted = <bool>[];

  @override
  StageWaitingMusic build() => const StageWaitingMusic();

  @override
  void sync({required bool wanted, required int outputVolumePercent}) {
    this.wanted.add(wanted);
  }
}

void main() {
  test('stops the waiting music as soon as it is turned off', () async {
    final _Music music = _Music();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        stageWaitingMusicStateProvider.overrideWith(() => music),
        stageSessionChannelProvider.overrideWithValue(null),
        stageSessionRequestsProvider.overrideWithValue(null),
        stageSessionRoleProvider.overrideWithValue(null),
        voiceCallStageStatusProvider.overrideWithValue(null),
        stageMusicSignalProvider.overrideWithValue(
          const (
                connection: 'stage',
                speaking: false,
                role: StageRole.audience,
                blocked: null,
                outputVolume: 100,
              )
              as StageMusicSignal,
        ),
      ],
    );
    addTearDown(container.dispose);

    container.read(stageSessionEffectsProvider);
    await Future<void>.delayed(Duration.zero);
    expect(music.wanted.last, isTrue);

    music.toggle();
    expect(music.wanted.last, isFalse);

    music.toggle();
    expect(music.wanted.last, isTrue);
  });

  test('joining a live stage never starts the waiting music', () async {
    final _Music music = _Music();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        stageWaitingMusicStateProvider.overrideWith(() => music),
        stageSessionChannelProvider.overrideWith(
          (Ref ref) => ref.watch(_joinedProvider)
              ? (guildId: 'g1', channelId: 'c1')
              : null,
        ),
        stageSessionRequestsProvider.overrideWithValue(null),
        stageSessionRoleProvider.overrideWith(
          (Ref ref) => ref.watch(_joinedProvider)
              ? (guildId: 'g1', channelId: 'c1', role: StageRole.speaker)
              : null,
        ),
        voiceCallStageStatusProvider.overrideWithValue(null),
        activeSelfVoiceStateProvider.overrideWithValue(
          const VoiceState(userId: 'me', selfMute: true),
        ),
        voiceActiveSpeakersProvider.overrideWithBuild(
          (_, _) => const VoiceActiveSpeakersState(),
        ),
      ],
    );
    addTearDown(container.dispose);
    final StageChannels stages = container.read(
      stageChannelsProvider(readAccountUserId(container)).notifier,
    )..upsertInstance(_instance);

    container.listen(stageSessionEffectsProvider, (_, _) {});
    await Future<void>.delayed(Duration.zero);
    container.read(_joinedProvider.notifier).join();
    await container.pump();
    expect(
      container.read(stageWaitingMusicStateProvider).blocked,
      StageMusicBlock.live,
    );
    expect(music.wanted, isNot(contains(true)));

    stages.deleteInstance(id: _instance.id, channelId: _instance.channelId);
    await container.pump();
    expect(container.read(stageWaitingMusicStateProvider).blocked, isNull);
    expect(music.wanted.last, isTrue);

    stages.upsertInstance(_instance);
    await container.pump();
    expect(music.wanted.last, isFalse);
  });
}
