import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';

const Duration kVoiceAudioRouteRecoveryDebounce = Duration(milliseconds: 800);

bool shouldRecoverVoiceAudioOnDeviceChange({
  required bool isConnected,
  required bool hasLiveKitRoom,
}) {
  return isConnected && hasLiveKitRoom;
}

bool isExplicitVoiceDeviceId(String deviceId) {
  return deviceId != kDefaultVoiceDeviceId && deviceId.isNotEmpty;
}

bool shouldReapplyDesktopAudioOutputOnDeviceChange({
  required bool isDesktop,
  required bool outputChanged,
  required String configuredOutputDeviceId,
  required Set<String> availableOutputDeviceIds,
}) {
  if (!isDesktop || !outputChanged) {
    return false;
  }
  if (!isExplicitVoiceDeviceId(configuredOutputDeviceId)) {
    return false;
  }
  return availableOutputDeviceIds.contains(configuredOutputDeviceId);
}

bool shouldClearMissingDesktopDevice({
  required bool isDesktop,
  required bool devicesChanged,
  required String configuredDeviceId,
  required Set<String> availableDeviceIds,
}) {
  return isDesktop &&
      devicesChanged &&
      isExplicitVoiceDeviceId(configuredDeviceId) &&
      !availableDeviceIds.contains(configuredDeviceId);
}

bool didAudioDeviceIdsChange({
  required Set<String>? previous,
  required Set<String> current,
}) {
  if (previous == null) {
    return false;
  }
  if (previous.length != current.length) {
    return true;
  }
  return previous.any((String deviceId) => !current.contains(deviceId));
}

const Duration kAndroidMicrophoneRestartWindow = Duration(minutes: 1);

const int kAndroidMicrophoneRestartLimit = 3;

bool shouldRestartAndroidMicrophone({
  required bool wasSilenced,
  required bool isSilenced,
  required bool hadInputMismatch,
  required bool hasInputMismatch,
  required bool wasTelecom,
  required bool isTelecom,
}) {
  return (isSilenced && !wasSilenced) ||
      (hasInputMismatch && !hadInputMismatch) ||
      isTelecom != wasTelecom;
}

bool isAndroidMicrophoneRestartAllowed({
  required List<DateTime> recentRestarts,
  required DateTime now,
}) {
  final int recent = recentRestarts
      .where(
        (DateTime at) => now.difference(at) < kAndroidMicrophoneRestartWindow,
      )
      .length;
  return recent < kAndroidMicrophoneRestartLimit;
}
