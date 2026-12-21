import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';

final Provider<bool> accountRailAvailableProvider = Provider<bool>((Ref ref) {
  if (!ref.watch(accountTabsEnabledProvider)) {
    return false;
  }
  final int accounts = ref.watch(
    accountManagerProvider.select((state) => state.accounts.length),
  );
  final bool signingIn = ref.watch(sessionAccountIdProvider) == null;
  return accounts + (signingIn ? 1 : 0) >= 2;
});

final Provider<bool> accountRailShownProvider = Provider<bool>(
  (Ref ref) =>
      ref.watch(accountRailAvailableProvider) &&
      !ref.watch(deviceFlagProvider(LocalSettingKeys.accountBarHidden)),
);
