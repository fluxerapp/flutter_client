import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';

import '../../helpers/open_test_device_database.dart';

void main() {
  late DeviceDatabase device;

  setUp(() => device = openTestDeviceDatabase());

  Future<LocalSettingsStore> load() async {
    final LocalSettingsStore store = LocalSettingsStore(() => device);
    addTearDown(store.dispose);
    await store.load();
    return store;
  }

  ({bool tabs, bool navigation}) read(LocalSettingsStore store) => (
    tabs: store.read(LocalSettingKeys.locationTabsEnabled),
    navigation: store.read(LocalSettingKeys.navigationButtonsEnabled),
  );

  test('people who had the old switch on keep their tabs', () async {
    final LocalSettingsStore before = LocalSettingsStore(() => device);
    addTearDown(before.dispose);
    before.write(LocalSettingKeys.accountTabsEnabled, true);
    await before.load();
    await before.flush();
    expect(read(before), (tabs: true, navigation: true));
  });

  test('turning on several accounts later leaves tabs off', () async {
    final LocalSettingsStore store = await load();
    expect(read(store), (tabs: false, navigation: false));
    store.write(LocalSettingKeys.accountTabsEnabled, true);
    await store.flush();

    expect(read(await load()), (tabs: false, navigation: false));
  });

  test('a choice made once is kept', () async {
    final LocalSettingsStore store = await load();
    store
      ..write(LocalSettingKeys.accountTabsEnabled, true)
      ..write(LocalSettingKeys.locationTabsEnabled, true);
    await store.flush();
    expect(read(await load()), (tabs: true, navigation: false));
  });
}
