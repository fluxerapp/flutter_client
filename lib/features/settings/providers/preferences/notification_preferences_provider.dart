import 'dart:async';

import 'package:fluxer_app/core/audio/notification_sound_cooldown.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_kind.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_result.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_service.dart';
import 'package:fluxer_app/features/settings/domain/tts_notification_mode.dart';
import 'package:fluxer_app/features/shell/providers/nagbar/push_notification_permission_status_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notification_preferences_provider.g.dart';

enum NotificationEnableResult {
  success,
  permissionDenied,
  requiresSystemSettings,
}

class NotificationPreferencesState {
  const NotificationPreferencesState({
    this.notificationsEnabled = true,
    this.inAppNotificationsEnabled = true,
    this.ttsNotificationMode = TtsNotificationMode.never,
    this.unreadMessageBadgeEnabled = true,
    this.soundCooldownEnabled = true,
    this.soundCooldownMinutes = kDefaultNotificationSoundCooldownMinutes,
  });

  final bool notificationsEnabled;
  final bool inAppNotificationsEnabled;
  final TtsNotificationMode ttsNotificationMode;
  final bool unreadMessageBadgeEnabled;
  final bool soundCooldownEnabled;
  final int soundCooldownMinutes;

  int get soundCooldownMs => soundCooldownEnabled
      ? soundCooldownMinutes * Duration.millisecondsPerMinute
      : 0;

  NotificationPreferencesState copyWith({
    bool? notificationsEnabled,
    bool? inAppNotificationsEnabled,
    TtsNotificationMode? ttsNotificationMode,
    bool? unreadMessageBadgeEnabled,
    bool? soundCooldownEnabled,
    int? soundCooldownMinutes,
  }) {
    return NotificationPreferencesState(
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      inAppNotificationsEnabled:
          inAppNotificationsEnabled ?? this.inAppNotificationsEnabled,
      ttsNotificationMode: ttsNotificationMode ?? this.ttsNotificationMode,
      unreadMessageBadgeEnabled:
          unreadMessageBadgeEnabled ?? this.unreadMessageBadgeEnabled,
      soundCooldownEnabled: soundCooldownEnabled ?? this.soundCooldownEnabled,
      soundCooldownMinutes: soundCooldownMinutes ?? this.soundCooldownMinutes,
    );
  }
}

@Riverpod(keepAlive: true)
class NotificationPreferences extends _$NotificationPreferences {
  @override
  NotificationPreferencesState build() {
    final LocalSettingsStore store = ref.watch(localSettingsStoreProvider);
    final int modeIndex = store.read(LocalSettingKeys.ttsNotificationMode);
    return NotificationPreferencesState(
      notificationsEnabled: store.read(LocalSettingKeys.notificationsEnabled),
      inAppNotificationsEnabled: store.read(
        LocalSettingKeys.inAppNotificationsEnabled,
      ),
      ttsNotificationMode: TtsNotificationMode
          .values[modeIndex.clamp(0, TtsNotificationMode.values.length - 1)],
      unreadMessageBadgeEnabled: store.read(
        LocalSettingKeys.unreadMessageBadge,
      ),
      soundCooldownEnabled: store.read(
        LocalSettingKeys.notificationSoundCooldownEnabled,
      ),
      soundCooldownMinutes: _normalizeSoundCooldownMinutes(
        store.read(LocalSettingKeys.notificationSoundCooldownMinutes),
      ),
    );
  }

  Future<NotificationEnableResult> setNotificationsEnabled({
    required bool value,
  }) async {
    if (value) {
      final SystemPermissionOutcome outcome = await requestSystemPermission(
        SystemPermissionKind.notifications,
      );
      if (ref.mounted) {
        ref
          ..invalidate(pushNotificationPermissionGrantedProvider)
          ..invalidate(pushNotificationRequiresSystemSettingsProvider);
      }
      if (outcome != SystemPermissionOutcome.granted) {
        if (outcome == SystemPermissionOutcome.requiresSettings) {
          return NotificationEnableResult.requiresSystemSettings;
        }
        return NotificationEnableResult.permissionDenied;
      }
    }
    ref
        .read(localSettingsStoreProvider)
        .write(LocalSettingKeys.notificationsEnabled, value);
    state = state.copyWith(notificationsEnabled: value);
    return NotificationEnableResult.success;
  }

  Future<void> setInAppNotificationsEnabled({required bool value}) async {
    ref
        .read(localSettingsStoreProvider)
        .write(LocalSettingKeys.inAppNotificationsEnabled, value);
    state = state.copyWith(inAppNotificationsEnabled: value);
  }

  Future<void> setTtsNotificationMode(TtsNotificationMode mode) async {
    ref
        .read(localSettingsStoreProvider)
        .write(LocalSettingKeys.ttsNotificationMode, mode.index);
    state = state.copyWith(ttsNotificationMode: mode);
  }

  Future<void> setUnreadMessageBadgeEnabled({required bool value}) async {
    ref
        .read(localSettingsStoreProvider)
        .write(LocalSettingKeys.unreadMessageBadge, value);
    state = state.copyWith(unreadMessageBadgeEnabled: value);
  }

  Future<void> setSoundCooldownEnabled({required bool value}) async {
    ref
        .read(localSettingsStoreProvider)
        .write(LocalSettingKeys.notificationSoundCooldownEnabled, value);
    state = state.copyWith(soundCooldownEnabled: value);
  }

  Future<void> setSoundCooldownMinutes(int minutes) async {
    ref
        .read(localSettingsStoreProvider)
        .write(LocalSettingKeys.notificationSoundCooldownMinutes, minutes);
    state = state.copyWith(soundCooldownMinutes: minutes);
  }
}

int _normalizeSoundCooldownMinutes(int minutes) {
  return kNotificationSoundCooldownMinuteOptions.contains(minutes)
      ? minutes
      : kDefaultNotificationSoundCooldownMinutes;
}
