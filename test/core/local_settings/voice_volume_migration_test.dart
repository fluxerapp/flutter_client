import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/local_settings/local_setting_id.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/voice_volume_migration.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_device_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late DeviceDatabase device;

  setUp(() => device = openTestDeviceDatabase());

  Future<LocalSettingsStore> load() async {
    final LocalSettingsStore store = LocalSettingsStore(() => device);
    addTearDown(store.dispose);
    await store.load();
    return store;
  }

  Future<void> seed(Map<LocalSettingId, Object?> values) =>
      device.localSettingsDao.insertMissing(
        values.map(
          (LocalSettingId id, Object? value) => MapEntry(id, jsonEncode(value)),
        ),
      );

  test('volumes wait for the older settings to be imported', () async {
    await seed(<LocalSettingId, Object?>{
      deviceSettingId(LocalSettingKeys.voiceDevice): <String, Object?>{
        'outputVolume': 50,
      },
    });
    Future<Object?> outputVolume() async {
      final LocalSettingsStore store = await load();
      await store.flush();
      return store.read(LocalSettingKeys.voiceDevice)['outputVolume'];
    }

    expect(await outputVolume(), 50);
    SharedPreferences.setMockInitialValues(<String, Object>{});
    expect(await outputVolume(), 63);
    expect(await outputVolume(), 63);
  });

  test('saved volumes move to the new curve once', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await seed(<LocalSettingId, Object?>{
      deviceSettingId(LocalSettingKeys.voiceDevice): <String, Object?>{
        'inputVolume': 50,
        'outputVolume': 50,
        'inputDeviceId': 'mic',
      },
      accountSettingId(LocalSettingKeys.voiceDeviceOverrides, '1'):
          <String, Object?>{'outputVolume': 25},
      accountSettingId(LocalSettingKeys.voiceAccount, '1'): <String, Object?>{
        'participantVolumes': <String, int>{'10': 50, '11': 150},
        'streamAudioVolumes': <String, int>{'guild:1:2:10': 50},
        'entranceSoundVolumes': <String, int>{'10': 50},
      },
    });
    for (int starts = 0; starts < 2; starts++) {
      final LocalSettingsStore store = await load();
      expect(store.read(LocalSettingKeys.voiceDevice), <String, Object?>{
        'inputVolume': 79,
        'outputVolume': 63,
        'inputDeviceId': 'mic',
      });
      expect(
        store.readAccount(LocalSettingKeys.voiceDeviceOverrides, userId: '1'),
        <String, Object?>{'outputVolume': 50},
      );
      expect(
        store.readAccount(LocalSettingKeys.voiceAccount, userId: '1'),
        <String, Object?>{
          'participantVolumes': <String, int>{'10': 63, '11': 125},
          'streamAudioVolumes': <String, int>{'guild:1:2:10': 63},
          'entranceSoundVolumes': <String, int>{'10': 50},
        },
      );
      await store.flush();
    }
  });

  test('a new install keeps the volumes it saves', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final LocalSettingsStore store = await load();
    store.write(LocalSettingKeys.voiceDevice, <String, Object?>{
      'outputVolume': 50,
    });
    await store.flush();
    expect(
      (await load()).read(LocalSettingKeys.voiceDevice)['outputVolume'],
      50,
    );
  });

  test('a document that cannot be read is left alone', () {
    final LocalSettingId id = deviceSettingId(LocalSettingKeys.voiceDevice);
    expect(
      convertVoiceVolumes(<LocalSettingId, String>{id: 'broken'}).keys,
      <LocalSettingId>[kCubicVoiceVolumesId, kWiderVoiceVolumesId],
    );
  });

  test('volumes already on the quiet curve only get the wider range', () {
    final LocalSettingId id = deviceSettingId(LocalSettingKeys.voiceDevice);
    final Map<LocalSettingId, String> converted = convertVoiceVolumes(
      <LocalSettingId, String>{
        kCubicVoiceVolumesId: '1',
        id: jsonEncode(<String, Object?>{
          'inputVolume': 200,
          'outputVolume': 50,
        }),
      },
    );
    expect(jsonDecode(converted[id]!), <String, Object?>{
      'inputVolume': 150,
      'outputVolume': 50,
    });
    expect(converted.keys, isNot(contains(kCubicVoiceVolumesId)));
  });
}
