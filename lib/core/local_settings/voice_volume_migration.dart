import 'dart:convert';

import 'package:fluxer_app/core/local_settings/local_setting_id.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';

const LocalSettingId kCubicVoiceVolumesId = (
  scope: kDeviceLocalSettingScope,
  key: 'meta.cubic_voice_volumes',
);

const LocalSettingId kWiderVoiceVolumesId = (
  scope: kDeviceLocalSettingScope,
  key: 'meta.wider_voice_volumes',
);

final Set<String> _voiceKeys = <String>{
  LocalSettingKeys.voiceDevice.name,
  LocalSettingKeys.voiceDeviceOverrides.name,
  LocalSettingKeys.voiceAccount.name,
};

const Set<String> _outputVolumeFields = <String>{
  'outputVolume',
  'participantVolumes',
  'streamAudioVolumes',
};

typedef _Conversion = Map<String, int Function(int percent)>;

final Map<LocalSettingId, _Conversion> _conversions =
    <LocalSettingId, _Conversion>{
      kCubicVoiceVolumesId: <String, int Function(int)>{
        for (final String field in _outputVolumeFields)
          field: cubicVoiceVolumePercent,
      },
      kWiderVoiceVolumesId: <String, int Function(int)>{
        for (final String field in _outputVolumeFields)
          field: widerVoiceVolumePercent,
        'inputVolume': curvedInputVolumePercent,
      },
    };

Map<LocalSettingId, String> convertVoiceVolumes(
  Map<LocalSettingId, String> stored,
) {
  final Map<LocalSettingId, String> converted = <LocalSettingId, String>{};
  for (final MapEntry<LocalSettingId, _Conversion> step
      in _conversions.entries) {
    if (stored.containsKey(step.key)) {
      continue;
    }
    for (final MapEntry<LocalSettingId, String> entry in stored.entries) {
      if (_voiceKeys.contains(entry.key.key)) {
        final String? document = _convertDocument(
          converted[entry.key] ?? entry.value,
          step.value,
        );
        if (document != null) {
          converted[entry.key] = document;
        }
      }
    }
    converted[step.key] = '1';
  }
  return converted;
}

String? _convertDocument(String raw, _Conversion conversion) {
  try {
    final Object? json = jsonDecode(raw);
    if (json is! Map<String, Object?>) {
      return null;
    }
    return jsonEncode(<String, Object?>{
      for (final MapEntry<String, Object?> field in json.entries)
        field.key: switch (conversion[field.key]) {
          null => field.value,
          final int Function(int) convert => _convertVolumes(
            field.value,
            convert,
          ),
        },
    });
  } on FormatException {
    return null;
  }
}

Object? _convertVolumes(Object? value, int Function(int percent) convert) =>
    switch (value) {
      final num percent => convert(percent.round()),
      final Map<String, Object?> volumes => volumes.map(
        (String id, Object? percent) =>
            MapEntry(id, _convertVolumes(percent, convert)),
      ),
      _ => value,
    };
