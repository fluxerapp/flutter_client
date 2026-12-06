import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_music_signal.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_waiting_music.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_session_effects_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_waiting_music_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_announcer_provider.dart';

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
                live: false,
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
}
