import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/participant_volume_utils.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:test/test.dart';

void main() {
  group('resolveParticipantTrackVolume', () {
    test('unity input stays at 1.0', () {
      expect(
        resolveParticipantTrackVolume(
          participantVolumePercent: 100,
          outputVolumePercent: 100,
        ),
        closeTo(1, 0.0001),
      );
    });

    test('multiplies both volumes', () {
      expect(
        resolveParticipantTrackVolume(
          participantVolumePercent: 50,
          outputVolumePercent: 50,
        ),
        closeTo(0.125 * 0.125, 0.0001),
      );
    });

    test('only the engine plays a member above 200 percent', () {
      double at(int maxVolumePercent) => resolveParticipantTrackVolume(
        participantVolumePercent: 800,
        outputVolumePercent: 100,
        maxVolumePercent: maxVolumePercent,
      );
      expect(at(kMaxVoiceVolumePercent), closeTo(4, 0.0001));
      expect(at(kMaxEngineVolumePercent), closeTo(8, 0.0001));
    });

    test('applies output volume when participant volume is default', () {
      expect(
        resolveParticipantTrackVolume(
          participantVolumePercent: kDefaultVoiceVolumePercent,
          outputVolumePercent: 50,
        ),
        closeTo(boostedVoiceVolumePercentToTrackVolume(50), 0.0001),
      );
    });

    test('local mute applies zero gain', () {
      expect(
        resolveParticipantTrackVolume(
          participantVolumePercent: 150,
          outputVolumePercent: 100,
          locallyMuted: true,
        ),
        0,
      );
    });
  });

  test('defaultParticipantVolumeForUser uses 100 when unset', () {
    expect(
      defaultParticipantVolumeForUser(
        participantVolumes: const <String, int>{},
        userId: '42',
      ),
      kDefaultVoiceVolumePercent,
    );
    expect(
      defaultParticipantVolumeForUser(
        participantVolumes: const <String, int>{'42': 80},
        userId: '42',
      ),
      80,
    );
  });
}
