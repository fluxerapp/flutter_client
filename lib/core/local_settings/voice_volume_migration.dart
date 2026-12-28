import 'dart:convert';

import 'package:fluxer_app/core/local_settings/local_setting_id.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';

const LocalSettingId kCubicVoiceVolumesId = (
  scope: kDeviceLocalSettingScope,
  key: 'meta.cubic_voice_volumes',
);

final Set<String> _voiceKeys = <String>{
  LocalSettingKeys.voiceDevice.name,
  LocalSettingKeys.voiceDeviceOverrides.name,
  LocalSettingKeys.voiceAccount.name,
};

const Set<String> _volumeFields = <String>{
  'outputVolume',
  'participantVolumes',
  'streamAudioVolumes',
};

Map<LocalSettingId, String> cubicVoiceVolumes(
  Map<LocalSettingId, String> stored,
) => <LocalSettingId, String>{
  for (final MapEntry<LocalSettingId, String> entry in stored.entries)
    if (_voiceKeys.contains(entry.key.key))
      entry.key: ?_convertDocument(entry.value),
  kCubicVoiceVolumesId: '1',
};

String? _convertDocument(String raw) {
  try {
    final Object? json = jsonDecode(raw);
    if (json is! Map<String, Object?>) {
      return null;
    }
    return jsonEncode(<String, Object?>{
      for (final MapEntry<String, Object?> field in json.entries)
        field.key: _volumeFields.contains(field.key)
            ? _convertVolumes(field.value)
            : field.value,
    });
  } on FormatException {
    return null;
  }
}

Object? _convertVolumes(Object? value) => switch (value) {
  final num percent => cubicVoiceVolumePercent(percent.round()),
  final Map<String, Object?> volumes => volumes.map(
    (String id, Object? percent) => MapEntry(id, _convertVolumes(percent)),
  ),
  _ => value,
};
