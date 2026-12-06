import 'package:livekit_client/livekit_client.dart';

const int kOpusMaxAudioBitrateBps = 510000;
const int kVoiceChannelMinAudioBitrateBps = 8000;
const int kVoiceChannelDefaultAudioBitrateBps = 64000;
const int kVoiceChannelMaxStandardAudioBitrateBps = 96000;

const Map<String, int> _kGuildAudioBitrateFeatureCapsBps = <String, int>{
  'AUDIO_BITRATE_128_KBPS': 128000,
  'AUDIO_BITRATE_256_KBPS': 256000,
  'AUDIO_BITRATE_384_KBPS': 384000,
};

int _maxVoiceChannelAudioBitrateBps(Iterable<String>? guildFeatures) {
  int maximum = kVoiceChannelMaxStandardAudioBitrateBps;
  for (final String feature in guildFeatures ?? const <String>[]) {
    final int? cap = _kGuildAudioBitrateFeatureCapsBps[feature];
    if (cap != null && cap > maximum) {
      maximum = cap;
    }
  }
  return maximum;
}

int resolveVoiceChannelAudioBitrateBps(
  int? channelBitrate,
  Iterable<String>? guildFeatures,
) {
  final int? normalised = normaliseAudioBitrateBps(channelBitrate);
  if (normalised == null) {
    return kVoiceChannelDefaultAudioBitrateBps;
  }
  return normalised.clamp(
    kVoiceChannelMinAudioBitrateBps,
    _maxVoiceChannelAudioBitrateBps(guildFeatures),
  );
}

int? normaliseAudioBitrateBps(int? value) {
  if (value == null || value <= 0) {
    return null;
  }
  final int bitsPerSecond = value >= 8 && value <= 512 ? value * 1000 : value;
  return bitsPerSecond.clamp(
    kVoiceChannelMinAudioBitrateBps,
    kOpusMaxAudioBitrateBps,
  );
}

AudioPublishOptions buildMicrophonePublishOptions({
  required int channelBitrate,
}) {
  return AudioPublishOptions(
    encoding: AudioEncoding(
      maxBitrate: channelBitrate,
      bitratePriority: Priority.high,
    ),
    dtx: false,
  );
}

const AudioPublishOptions kScreenShareAudioPublishOptions = AudioPublishOptions(
  encoding: AudioEncoding(
    maxBitrate: kOpusMaxAudioBitrateBps,
    bitratePriority: Priority.high,
  ),
  dtx: false,
  stream: 'screen_share',
);
