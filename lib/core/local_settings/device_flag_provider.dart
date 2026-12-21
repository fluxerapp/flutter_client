import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';

final NotifierProviderFamily<DeviceFlagSetting, bool, DeviceFlag>
deviceFlagProvider =
    NotifierProvider.family<DeviceFlagSetting, bool, DeviceFlag>(
      DeviceFlagSetting.new,
    );

class DeviceFlagSetting extends Notifier<bool> {
  DeviceFlagSetting(this._flag);

  final DeviceFlag _flag;

  @override
  bool build() {
    final LocalSettingsStore store = ref.watch(localSettingsStoreProvider);
    void sync() => state = store.read(_flag);
    store.addListener(sync);
    ref.onDispose(() => store.removeListener(sync));
    return store.read(_flag);
  }

  void set({required bool value}) =>
      ref.read(localSettingsStoreProvider).write(_flag, value);

  void toggle() => set(value: !state);
}
