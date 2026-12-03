import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';

const int _kMinAndroidSdkForScreenShare = 29;

Future<bool> isScreenShareSupportedOnPlatform() async {
  if (Platform.isLinux && isFluxerRuntimeMobileFormFactor) {
    return false;
  }
  if (Platform.isMacOS || Platform.isWindows || Platform.isLinux) {
    return true;
  }
  final DeviceInfoPlugin plugin = DeviceInfoPlugin();
  if (Platform.isAndroid) {
    final AndroidDeviceInfo info = await plugin.androidInfo;
    return info.version.sdkInt >= _kMinAndroidSdkForScreenShare;
  }
  if (Platform.isIOS) {
    final IosDeviceInfo info = await plugin.iosInfo;
    return info.isPhysicalDevice;
  }
  return false;
}

bool get usesScreenShareSourcePicker =>
    (Platform.isMacOS || Platform.isWindows || Platform.isLinux) &&
    !screenSharePortalPicksSource;

bool get screenSharePortalPicksSource =>
    portalPicksScreenShareSource(Platform.environment);

/// Mirrors libwebrtc's DesktopCapturer::IsRunningUnderWayland. There it
/// captures screens through the xdg-desktop-portal, which picks the source
/// itself, and has no window capturer, so listing windows crashes
/// flutter_webrtc.
@visibleForTesting
bool portalPicksScreenShareSource(Map<String, String> environment) =>
    (environment['XDG_SESSION_TYPE']?.startsWith('wayland') ?? false) &&
    environment.containsKey('WAYLAND_DISPLAY');
