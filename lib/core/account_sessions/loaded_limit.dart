import 'package:fluxer_app/core/bootstrap/image_cache_config.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';

const int kDesktopLoadedAccounts = 3;

const int kMobileLoadedAccounts = 2;

int resolveLoadedAccountLimit({
  required bool tabsEnabled,
  required bool isMobile,
  required bool isLowMemory,
}) {
  if (!tabsEnabled) {
    return 1;
  }
  if (!isMobile) {
    return kDesktopLoadedAccounts;
  }
  return isLowMemory ? 1 : kMobileLoadedAccounts;
}

int loadedAccountLimit(LocalSettingsStore settings) =>
    resolveLoadedAccountLimit(
      tabsEnabled: settings.read(LocalSettingKeys.accountTabsEnabled),
      isMobile: isFluxerNativeMobileOs,
      isLowMemory: isFluxerLowMemoryDevice(),
    );
