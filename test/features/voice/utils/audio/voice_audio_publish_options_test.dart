import 'package:fluxer_app/features/voice/utils/audio/audio_publish_options.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:test/test.dart';

void main() {
  group('normaliseAudioBitrateBps', () {
    test('keeps stored channel bitrates in bits per second', () {
      expect(normaliseAudioBitrateBps(64000), 64000);
      expect(normaliseAudioBitrateBps(320000), 320000);
    });

    test('accepts legacy kilobit-style values', () {
      expect(normaliseAudioBitrateBps(64), 64000);
      expect(normaliseAudioBitrateBps(384), 384000);
    });

    test('bounds audio bitrates to the Opus range', () {
      expect(normaliseAudioBitrateBps(1), kVoiceChannelMinAudioBitrateBps);
      expect(normaliseAudioBitrateBps(999999), kOpusMaxAudioBitrateBps);
    });

    test('ignores missing or invalid values', () {
      expect(normaliseAudioBitrateBps(null), isNull);
      expect(normaliseAudioBitrateBps(0), isNull);
    });
  });

  group('buildMicrophonePublishOptions', () {
    test('uses the channel bitrate for voice tracks', () {
      final AudioPublishOptions options = buildMicrophonePublishOptions(
        channelBitrate: 96000,
      );
      expect(options.encoding?.maxBitrate, 96000);
      expect(options.encoding?.bitratePriority, Priority.high);
    });

    test('disables DTX', () {
      final AudioPublishOptions options = buildMicrophonePublishOptions(
        channelBitrate: 320000,
      );
      expect(options.encoding?.maxBitrate, 320000);
      expect(options.dtx, isFalse);
    });
  });

  group('resolveVoiceChannelAudioBitrateBps', () {
    test('defaults to 64 kbps when the channel has no bitrate', () {
      expect(
        resolveVoiceChannelAudioBitrateBps(null, null),
        kVoiceChannelDefaultAudioBitrateBps,
      );
      expect(
        resolveVoiceChannelAudioBitrateBps(0, const <String>[]),
        kVoiceChannelDefaultAudioBitrateBps,
      );
    });

    test('caps standard guilds at 96 kbps', () {
      expect(resolveVoiceChannelAudioBitrateBps(384000, null), 96000);
      expect(resolveVoiceChannelAudioBitrateBps(64000, null), 64000);
    });

    test('raises the cap with guild audio bitrate features', () {
      expect(
        resolveVoiceChannelAudioBitrateBps(384000, const <String>[
          'AUDIO_BITRATE_128_KBPS',
        ]),
        128000,
      );
      expect(
        resolveVoiceChannelAudioBitrateBps(384000, const <String>[
          'AUDIO_BITRATE_128_KBPS',
          'AUDIO_BITRATE_384_KBPS',
        ]),
        384000,
      );
    });

    test('accepts legacy kilobit-style values', () {
      expect(resolveVoiceChannelAudioBitrateBps(64, null), 64000);
    });
  });

  test('screen share audio publish options use max stereo Opus', () {
    expect(
      kScreenShareAudioPublishOptions.encoding?.maxBitrate,
      kOpusMaxAudioBitrateBps,
    );
    expect(kScreenShareAudioPublishOptions.dtx, isFalse);
    expect(kScreenShareAudioPublishOptions.stream, 'screen_share');
  });
}
