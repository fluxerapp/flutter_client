import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';

final Provider<bool> locationTabsEnabledProvider = Provider<bool>(
  (Ref ref) =>
      ref.watch(deviceFlagProvider(LocalSettingKeys.locationTabsEnabled)) &&
      ref.watch(authStateProvider),
);

final Provider<bool> navigationButtonsEnabledProvider = Provider<bool>(
  (Ref ref) =>
      ref.watch(
        deviceFlagProvider(LocalSettingKeys.navigationButtonsEnabled),
      ) &&
      ref.watch(authStateProvider),
);

final Provider<bool> tabStripEnabledProvider = Provider<bool>(
  (Ref ref) =>
      ref.watch(locationTabsEnabledProvider) ||
      ref.watch(navigationButtonsEnabledProvider),
);
