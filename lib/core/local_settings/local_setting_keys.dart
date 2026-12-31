import 'package:fluxer_app/core/audio/notification_sound_cooldown.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/media/disk_image_cache_limits.dart';

abstract final class LocalSettingKeys {
  static const DeviceFlag hapticsEnabled = DeviceFlag(
    'haptics_enabled',
    defaultValue: true,
  );
  static const DeviceFlag splashQuotesEnabled = DeviceFlag(
    'splash_quotes_enabled',
  );
  static const DeviceFlag openCommunitiesToLastChannel = DeviceFlag(
    'open_communities_to_last_channel',
  );

  static const DeviceSettingKey<int> imageCacheMaxBytes = DeviceSettingKey<int>(
    'image_cache_max_bytes',
    defaultValue: DiskImageCacheLimits.kAutomaticBytes,
    codec: IntSettingCodec(),
  );
  static const DeviceSettingKey<int> imageCacheMaxIdleDays =
      DeviceSettingKey<int>(
        'image_cache_max_idle_days',
        defaultValue: DiskImageCacheLimits.kDefaultIdleDays,
        codec: IntSettingCodec(),
      );

  static const DeviceFlag streamerModeManualEnabled = DeviceFlag(
    'streamer_mode_manual_enabled',
  );
  static const DeviceFlag streamerModeAutoEnable = DeviceFlag(
    'streamer_mode_auto_enable',
    defaultValue: true,
  );
  static const DeviceFlag streamerModeHidePersonalInformation = DeviceFlag(
    'streamer_mode_hide_personal',
    defaultValue: true,
  );
  static const DeviceFlag streamerModeHideInviteLinks = DeviceFlag(
    'streamer_mode_hide_invite_links',
    defaultValue: true,
  );
  static const DeviceFlag streamerModeDisableSounds = DeviceFlag(
    'streamer_mode_disable_sounds',
    defaultValue: true,
  );
  static const DeviceFlag streamerModeDisableNotifications = DeviceFlag(
    'streamer_mode_disable_notifications',
    defaultValue: true,
  );

  static const DeviceFlag messageDoubleClickActions = DeviceFlag(
    'interface_message_double_click_actions',
  );
  static const DeviceFlag animateGifPicker = DeviceFlag(
    'interface_animate_gif_picker',
    defaultValue: true,
  );
  static const DeviceFlag hideBlockedMessages = DeviceFlag(
    'interface_hide_blocked_messages',
  );
  static const DeviceFlag keepAttachmentsOnEmptyEdit = DeviceFlag(
    'interface_keep_attachments_on_empty_edit',
  );
  static const DeviceFlag sequentialFileSend = DeviceFlag(
    'interface_sequential_file_send',
  );

  static const DeviceFlag notificationsEnabled = DeviceFlag(
    'notification_prefs_enabled',
    defaultValue: true,
  );
  static const DeviceFlag inAppNotificationsEnabled = DeviceFlag(
    'notification_prefs_in_app_enabled',
    defaultValue: true,
  );
  static const DeviceSettingKey<int> ttsNotificationMode =
      DeviceSettingKey<int>(
        'notification_prefs_tts_mode',
        defaultValue: 2,
        codec: IntSettingCodec(),
      );
  static const DeviceFlag unreadMessageBadge = DeviceFlag(
    'notification_prefs_unread_badge',
    defaultValue: true,
  );
  static const DeviceFlag notificationSoundCooldownEnabled = DeviceFlag(
    'notification_prefs_sound_cooldown_enabled',
    defaultValue: true,
  );
  static const DeviceSettingKey<int> notificationSoundCooldownMinutes =
      DeviceSettingKey<int>(
        'notification_prefs_sound_cooldown_minutes',
        defaultValue: kDefaultNotificationSoundCooldownMinutes,
        codec: IntSettingCodec(),
      );

  static const DeviceFlag macPermissionIntroCompleted = DeviceFlag(
    'mac_permission_intro_completed',
  );
  static const DeviceSettingKey<List<String>> macPermissionIntroSkipped =
      DeviceSettingKey<List<String>>(
        'mac_permission_intro_skipped',
        defaultValue: <String>[],
        codec: StringListSettingCodec(),
      );

  static const DeviceSettingKey<double?> expressionPickerWidth =
      DeviceSettingKey<double?>(
        'ui_expression_picker_width',
        defaultValue: null,
        codec: NullableDoubleSettingCodec(),
      );
  static const DeviceSettingKey<double?> expressionPickerHeight =
      DeviceSettingKey<double?>(
        'ui_expression_picker_height',
        defaultValue: null,
        codec: NullableDoubleSettingCodec(),
      );

  static const DeviceFlag desktopShowTrayIcon = DeviceFlag(
    'desktop_show_tray_icon',
    defaultValue: true,
  );
  static const DeviceFlag desktopMinimizeToTray = DeviceFlag(
    'desktop_minimize_to_tray',
  );
  static const DeviceFlag desktopCloseToTray = DeviceFlag(
    'desktop_close_to_tray',
    defaultValue: true,
  );
  static const DeviceFlag desktopStartMinimized = DeviceFlag(
    'desktop_start_minimized',
  );
  static const DeviceFlag desktopRememberWindowState = DeviceFlag(
    'desktop_remember_window_state',
    defaultValue: true,
  );
  static const DeviceFlag desktopColoredTrayIcon = DeviceFlag(
    'desktop_colored_tray_icon',
  );
  static const DeviceSettingKey<String?> desktopMonochromeTrayIconTone =
      DeviceSettingKey<String?>(
        'desktop_monochrome_tray_icon_tone',
        defaultValue: null,
        codec: NullableStringSettingCodec(),
      );
  static const DeviceFlag desktopUnreadLauncherBadge = DeviceFlag(
    'desktop_unread_launcher_badge',
  );
  static const DeviceFlag desktopDarkTaskbarBadge = DeviceFlag(
    'desktop_dark_taskbar_badge',
  );
  static const DeviceFlag desktopUseNativeTitleBar = DeviceFlag(
    'desktop_use_native_title_bar',
  );
  static const DeviceSettingKey<LocalSettingJson> desktopWindowState =
      DeviceSettingKey<LocalSettingJson>(
        'desktop_window_state_v1',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );

  static const DeviceSettingKey<LocalSettingJson> keybindPreferences =
      DeviceSettingKey<LocalSettingJson>(
        'keybind_preferences_v1',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );

  static const AccountSettingKey<LocalSettingJson> locationTabs =
      AccountSettingKey<LocalSettingJson>(
        'location_tabs_v1',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );

  static const DeviceSettingKey<bool> accountTabsEnabled =
      DeviceSettingKey<bool>(
        'account_tabs_enabled_v1',
        defaultValue: false,
        codec: BoolSettingCodec(),
      );

  static const DeviceFlag locationTabsEnabled = DeviceFlag(
    'location_tabs_enabled',
  );

  static const DeviceFlag navigationButtonsEnabled = DeviceFlag(
    'navigation_buttons_enabled',
  );

  static const DeviceFlag accountBarHidden = DeviceFlag('account_bar_hidden');

  static const DeviceFlag accountBarInstanceIcons = DeviceFlag(
    'account_bar_instance_icons',
  );

  static const DeviceFlag otherAccountsInboxCollapsed = DeviceFlag(
    'other_accounts_inbox_collapsed',
  );

  static const DeviceSettingKey<List<String>> accountSwitcherOrder =
      DeviceSettingKey<List<String>>(
        'account_switcher_order_v1',
        defaultValue: <String>[],
        codec: StringListSettingCodec(),
      );

  static const DeviceSettingKey<LocalSettingJson> keyboardLayoutHints =
      DeviceSettingKey<LocalSettingJson>(
        'keyboard_layout_hints_v1',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );

  static const DeviceFlag selfMute = DeviceFlag('persistedSelfMute');
  static const DeviceFlag selfDeaf = DeviceFlag('persistedSelfDeaf');
  static const DeviceSettingKey<LocalSettingJson> voiceDevice =
      DeviceSettingKey<LocalSettingJson>(
        'voice_device_settings',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );
  static const AccountSettingKey<LocalSettingJson> voiceDeviceOverrides =
      AccountSettingKey<LocalSettingJson>(
        'voice_device_overrides',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );
  static const AccountSettingKey<LocalSettingJson> voiceAccount =
      AccountSettingKey<LocalSettingJson>(
        'voice_account_settings',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );

  static const DeviceFlag voiceSavedIdentity = DeviceFlag(
    'voice_saved_identity',
  );
  static const AccountSettingKey<LocalSettingJson> voiceVerifiedPeople =
      AccountSettingKey<LocalSettingJson>(
        'voice_verified_people',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );

  static const AccountFlag spellcheckEnabled = AccountFlag(
    'synced_extras_spellcheck_enabled',
    defaultValue: true,
  );
  static const AccountFlag convertEmoticons = AccountFlag(
    'synced_extras_convert_emoticons',
  );
  static const AccountFlag hideHelpButton = AccountFlag(
    'synced_extras_hide_help_button',
  );
  static const AccountFlag hideDownloadButton = AccountFlag(
    'synced_extras_hide_download_button',
  );
  static const AccountFlag showCollapsedUnreadDmsBadge = AccountFlag(
    'sidebar_show_collapsed_unread_dms_badge',
    defaultValue: true,
  );
  static const AccountFlag showIncomingFriendRequestBadge = AccountFlag(
    'sidebar_show_incoming_friend_request_badge',
    defaultValue: true,
  );

  static const AccountSettingKey<double?> shellSidebarWidth =
      AccountSettingKey<double?>(
        'shell_sidebar_width',
        defaultValue: null,
        codec: NullableDoubleSettingCodec(),
      );
  static const AccountFlag voiceFocusMembersRowVisible = AccountFlag(
    'voice_focus_members_row_visible',
    defaultValue: true,
  );
  static const AccountSettingKey<double?> voiceFocusMembersRowHeight =
      AccountSettingKey<double?>(
        'voice_focus_members_row_height',
        defaultValue: null,
        codec: NullableDoubleSettingCodec(),
      );
  static const AccountSettingKey<String?> mentionSeenBoundary =
      AccountSettingKey<String?>(
        'mention_seen_boundary',
        defaultValue: null,
        codec: NullableStringSettingCodec(),
      );
  static const AccountFlag recoveryKitPromptShown = AccountFlag(
    'recovery_kit_prompt_shown',
  );
  static const AccountSettingKey<LocalSettingJson> giftLastPurchaseChoice =
      AccountSettingKey<LocalSettingJson>(
        'gift_last_purchase_choice',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );
  static const AccountSettingKey<LocalSettingJson> giftChatSendIntent =
      AccountSettingKey<LocalSettingJson>(
        'gift_chat_send_intent',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );
  static const AccountSettingKey<LocalSettingJson> giftChatSendOffers =
      AccountSettingKey<LocalSettingJson>(
        'gift_chat_send_offers',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );
  static const AccountSettingKey<List<String>> stageLiveCardDismissed =
      AccountSettingKey<List<String>>(
        'stage_live_card_dismissed',
        defaultValue: <String>[],
        codec: StringListSettingCodec(),
      );
  static const AccountSettingKey<LocalSettingJson> stageLastTopics =
      AccountSettingKey<LocalSettingJson>(
        'stage_last_topics',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );
  static const AccountSettingKey<LocalSettingJson> stageNotifyEveryone =
      AccountSettingKey<LocalSettingJson>(
        'stage_notify_everyone',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );
  static const AccountSettingKey<bool> stageWelcomeSeen =
      AccountSettingKey<bool>(
        'stage_welcome_seen',
        defaultValue: false,
        codec: BoolSettingCodec(),
      );
  static const AccountSettingKey<double?> stageChatPanelWidth =
      AccountSettingKey<double?>(
        'stage_chat_panel_width',
        defaultValue: null,
        codec: NullableDoubleSettingCodec(),
      );

  static const DeviceFlag favoritesGifsProviderOnly = DeviceFlag(
    'favorites_gifs_provider_only',
  );
  static const DeviceFlag favoritesPickerShowProviderGifs = DeviceFlag(
    'favorites_picker_show_provider_gifs',
    defaultValue: true,
  );
  static const DeviceSettingKey<String?> favoritesPickerSort =
      DeviceSettingKey<String?>(
        'favorites_picker_sort',
        defaultValue: null,
        codec: NullableStringSettingCodec(),
      );
  static const AccountSettingKey<LocalSettingJson> favoritesLocalCopies =
      AccountSettingKey<LocalSettingJson>(
        'favorites_local_copies',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );

  static const DeviceSettingKey<List<String>> dismissedScheduledMaintenance =
      DeviceSettingKey<List<String>>(
        'dismissed_scheduled_maintenance',
        defaultValue: <String>[],
        codec: StringListSettingCodec(),
      );
  static const DeviceSettingKey<LocalSettingJson> ageBlocks =
      DeviceSettingKey<LocalSettingJson>(
        'age_blocks',
        defaultValue: <String, Object?>{},
        codec: JsonSettingCodec(),
      );
  static const DeviceFlag unifiedPushNoDistributorDismissed = DeviceFlag(
    'fluxer_UnifiedPushUi_asked',
  );
}
