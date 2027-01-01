import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/nav_l10n.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/tabs_setting_text.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_field_registry.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

typedef UserSettingsSearchLabel =
    String Function(FluxerLocalizations l10n, {required String productName});

final class UserSettingsSearchDescriptor {
  const UserSettingsSearchDescriptor({
    required this.id,
    required this.section,
    required this.label,
    this.fieldId,
    this.keywords = const [],
    this.description,
    this.largeScreensOnly = false,
  });

  final String id;
  final UserSettingsSection section;
  final String? fieldId;
  final UserSettingsSearchLabel label;
  final List<UserSettingsSearchLabel> keywords;
  final UserSettingsSearchLabel? description;
  final bool largeScreensOnly;
}

List<UserSettingsSearchDescriptor>? _cachedDescriptors;

List<UserSettingsSearchDescriptor> userSettingsSearchDescriptors() {
  return _cachedDescriptors ??= _buildDescriptors();
}

List<UserSettingsSearchDescriptor> _buildDescriptors() {
  final Set<String> seenIds = {};
  final List<UserSettingsSearchDescriptor> descriptors = [];

  void add(UserSettingsSearchDescriptor descriptor) {
    if (!seenIds.add(descriptor.id)) {
      return;
    }
    descriptors.add(descriptor);
  }

  for (final UserSettingsSection section in UserSettingsSection.values) {
    add(
      UserSettingsSearchDescriptor(
        id: 'section:${section.name}',
        section: section,
        label: _l((l10n) => userSettingsSectionLabel(l10n, section)),
      ),
    );
  }

  for (final _UserSettingsSearchOption option in _userSettingsSearchOptions) {
    if (option.appleOrAndroidOnly &&
        !isFluxerAppleOs &&
        !isFluxerNativeAndroid) {
      continue;
    }
    add(
      UserSettingsSearchDescriptor(
        id: option.id,
        section: option.section,
        fieldId: option.fieldId,
        label: option.label,
        keywords: option.keywords,
        description: option.description,
        largeScreensOnly: option.largeScreensOnly,
      ),
    );
  }

  for (final String tab in _searchableTabs) {
    for (final String rawFieldId in knownUserSettingsFieldIdsForTab(tab)) {
      final String? scrollId = normalizeUserSettingsScrollFieldId(
        tab,
        rawFieldId,
      );
      if (scrollId == null) {
        continue;
      }
      final String id = 'field:$tab:$scrollId';
      if (seenIds.contains(id)) {
        continue;
      }
      add(
        UserSettingsSearchDescriptor(
          id: id,
          section: _sectionForScrollField(tab, scrollId),
          fieldId: scrollId,
          label: _l(
            (l10n) => userSettingsFieldLabel(l10n, tab, scrollId) ?? '',
          ),
          keywords: _extraKeywordsForScrollField(scrollId),
          description: _descriptionForScrollField(scrollId),
        ),
      );
    }
  }

  return descriptors;
}

const List<String> _searchableTabs = [
  'account_security',
  'appearance',
  'accessibility',
  'chat_settings',
  'voice_video',
  'notifications',
  'privacy_safety',
  'advanced_settings',
  'applications',
];

UserSettingsSection _sectionForScrollField(String tab, String scrollId) {
  return switch (tab) {
    'account_security' => switch (scrollId) {
      'account' ||
      'security' ||
      'danger_zone' => UserSettingsSection.securityLogin,
      _ => UserSettingsSection.securityLogin,
    },
    'appearance' => UserSettingsSection.lookAndFeel,
    'accessibility' => UserSettingsSection.accessibility,
    'chat_settings' => UserSettingsSection.chat,
    'voice_video' => UserSettingsSection.audioAndVideo,
    'notifications' => UserSettingsSection.notifications,
    'privacy_safety' => switch (scrollId) {
      'active-now' => UserSettingsSection.privacyDashboard,
      _ => UserSettingsSection.privacyDashboard,
    },
    'advanced_settings' => UserSettingsSection.advanced,
    'applications' => UserSettingsSection.applications,
    _ => UserSettingsSection.advanced,
  };
}

final class _UserSettingsSearchOption {
  const _UserSettingsSearchOption({
    required this.id,
    required this.section,
    required this.label,
    this.fieldId,
    this.keywords = const [],
    this.description,
    this.largeScreensOnly = false,
    this.appleOrAndroidOnly = false,
  });

  final String id;
  final UserSettingsSection section;
  final String? fieldId;
  final UserSettingsSearchLabel label;
  final List<UserSettingsSearchLabel> keywords;
  final UserSettingsSearchLabel? description;
  final bool largeScreensOnly;
  final bool appleOrAndroidOnly;
}

UserSettingsSearchLabel _l(String Function(FluxerLocalizations l10n) label) =>
    (l10n, {required String productName}) => label(l10n);

UserSettingsSearchLabel _lp(
  String Function(FluxerLocalizations l10n, String productName) label,
) =>
    (l10n, {required String productName}) => label(l10n, productName);

final List<_UserSettingsSearchOption> _userSettingsSearchOptions = [
  _UserSettingsSearchOption(
    id: 'look-and-feel:sync-theme',
    section: UserSettingsSection.lookAndFeel,
    fieldId: 'theme',
    label: _l((l10n) => l10n.lookAndFeelSyncThemeAcrossDevicesLabel),
    description: _l(
      (l10n) => l10n.lookAndFeelSyncThemeAcrossDevicesDescription,
    ),
    keywords: [
      _l((l10n) => l10n.lookAndFeelThemeDark),
      _l((l10n) => l10n.lookAndFeelThemeDarkLegacy),
      _l((l10n) => l10n.lookAndFeelThemeLight),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'look-and-feel:theme-colors',
    section: UserSettingsSection.themeColors,
    label: _l((l10n) => l10n.lookAndFeelThemeColorsTitle),
    description: _l((l10n) => l10n.lookAndFeelThemeColorsConfigureDescription),
    keywords: [
      _l((l10n) => l10n.lookAndFeelThemeColorsTitle),
      _l((l10n) => l10n.lookAndFeelThemeColorsConfigureDescription),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'look-and-feel:chat-wallpaper',
    section: UserSettingsSection.lookAndFeel,
    fieldId: 'chat-wallpaper',
    label: _l((l10n) => l10n.lookAndFeelChatWallpaperTitle),
    description: _l((l10n) => l10n.lookAndFeelChatWallpaperDescription),
    keywords: [
      _l((l10n) => l10n.lookAndFeelChatWallpaperCustomLabel),
      _l((l10n) => l10n.lookAndFeelChatWallpaperStarfieldLabel),
      _l((l10n) => l10n.lookAndFeelChatWallpaperDimLabel),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'look-and-feel:message-spacing',
    section: UserSettingsSection.lookAndFeel,
    fieldId: 'messages',
    label: _l((l10n) => l10n.lookAndFeelMessageGroupSpacingLabel),
  ),
  _UserSettingsSearchOption(
    id: 'look-and-feel:message-display',
    section: UserSettingsSection.lookAndFeel,
    fieldId: 'messages',
    label: _l((l10n) => l10n.lookAndFeelMessageDisplayModeLabel),
    keywords: [
      _l((l10n) => l10n.lookAndFeelMessageDisplayComfyName),
      _l((l10n) => l10n.lookAndFeelMessageDisplayDenseName),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'look-and-feel:hide-avatars',
    section: UserSettingsSection.lookAndFeel,
    fieldId: 'messages',
    label: _l((l10n) => l10n.lookAndFeelHideUserAvatarsLabel),
  ),
  _UserSettingsSearchOption(
    id: 'look-and-feel:typing-indicators',
    section: UserSettingsSection.lookAndFeel,
    fieldId: 'interface',
    label: _l((l10n) => l10n.lookAndFeelChannelTypingIndicatorsTitle),
    description: _l(
      (l10n) => l10n.lookAndFeelChannelTypingIndicatorsDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'look-and-feel:selected-channel-typing',
    section: UserSettingsSection.lookAndFeel,
    fieldId: 'interface',
    label: _l(
      (l10n) => l10n.lookAndFeelShowSelectedChannelTypingIndicatorLabel,
    ),
    description: _l(
      (l10n) => l10n.lookAndFeelShowSelectedChannelTypingIndicatorDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'look-and-feel:keyboard-hints',
    section: UserSettingsSection.lookAndFeel,
    fieldId: 'interface',
    label: _l((l10n) => l10n.lookAndFeelHideKeyboardHintsLabel),
    description: _l((l10n) => l10n.lookAndFeelHideKeyboardHintsDescription),
    keywords: [_l((l10n) => l10n.lookAndFeelKeyboardHintsTitle)],
  ),
  _UserSettingsSearchOption(
    id: 'look-and-feel:collapse-dms',
    section: UserSettingsSection.lookAndFeel,
    fieldId: 'interface',
    label: _l((l10n) => l10n.lookAndFeelCollapseDMsLabel),
    description: _lp(
      (l10n, productName) =>
          l10n.lookAndFeelCollapseDMsDescription(productName),
    ),
    keywords: [_l((l10n) => l10n.lookAndFeelGuildSidebarTitle)],
  ),
  _UserSettingsSearchOption(
    id: 'look-and-feel:open-communities-to-last-channel',
    section: UserSettingsSection.lookAndFeel,
    fieldId: 'interface',
    label: _l((l10n) => l10n.lookAndFeelOpenCommunitiesToLastChannelLabel),
    description: _l(
      (l10n) => l10n.lookAndFeelOpenCommunitiesToLastChannelDescription,
    ),
    keywords: [_l((l10n) => l10n.lookAndFeelGuildSidebarTitle)],
  ),
  _UserSettingsSearchOption(
    id: 'look-and-feel:muted-unread',
    section: UserSettingsSection.lookAndFeel,
    fieldId: 'channel-list',
    label: _l((l10n) => l10n.lookAndFeelShowFadedUnreadOnMutedChannelsLabel),
    description: _l(
      (l10n) => l10n.lookAndFeelShowFadedUnreadOnMutedChannelsDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'look-and-feel:active-now',
    section: UserSettingsSection.lookAndFeel,
    fieldId: 'active-now',
    label: _l((l10n) => l10n.lookAndFeelShowActiveNowLabel),
    description: _l((l10n) => l10n.lookAndFeelShowActiveNowDescription),
  ),
  _UserSettingsSearchOption(
    id: 'look-and-feel:favorites',
    section: UserSettingsSection.lookAndFeel,
    fieldId: 'channel-list',
    label: _l((l10n) => l10n.lookAndFeelEnableFavoritesLabel),
    description: _l((l10n) => l10n.lookAndFeelEnableFavoritesDescription),
    keywords: [_l((l10n) => l10n.lookAndFeelFavoritesSectionTitle)],
  ),
  _UserSettingsSearchOption(
    id: 'notifications:enable',
    section: UserSettingsSection.notifications,
    fieldId: 'notifications',
    label: _l((l10n) => l10n.notificationsEnableNotificationsLabel),
    description: _lp(
      (l10n, productName) =>
          l10n.notificationsEnableNotificationsDescription(productName),
    ),
    keywords: [_l((l10n) => l10n.notificationsEnableDesktopNotificationsLabel)],
  ),
  _UserSettingsSearchOption(
    id: 'notifications:push-timeout',
    section: UserSettingsSection.notifications,
    fieldId: 'notifications',
    label: _l((l10n) => l10n.notificationsPushInactiveTimeoutLabel),
    description: _lp(
      (l10n, productName) =>
          l10n.notificationsPushInactiveTimeoutDescription(productName),
    ),
  ),
  _UserSettingsSearchOption(
    id: 'notifications:push-relay',
    section: UserSettingsSection.notifications,
    fieldId: 'push-relay',
    label: _l((l10n) => l10n.notificationsPushRelayConsentLabel),
    description: _l((l10n) => l10n.notificationsPushRelayConsentDescription),
    keywords: [_l((l10n) => l10n.notificationsPushRelaySectionTitle)],
  ),
  _UserSettingsSearchOption(
    id: 'notifications:mention-preference',
    section: UserSettingsSection.notifications,
    fieldId: 'mention-preference',
    label: _l((l10n) => l10n.notificationsReplyMentionPreferenceAriaLabel),
    keywords: [
      _l((l10n) => l10n.notificationsMentionPreferenceSectionTitle),
      _l((l10n) => l10n.notificationsMentionPreferenceSearchWarning),
      _l((l10n) => l10n.notificationsMentionPreferenceSearchLock),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'notifications:tts-command',
    section: UserSettingsSection.notifications,
    fieldId: 'text-to-speech',
    label: _l((l10n) => l10n.notificationsTtsEnableCommandLabel),
    description: _l((l10n) => l10n.notificationsTtsEnableCommandDescription),
  ),
  _UserSettingsSearchOption(
    id: 'notifications:disable-sounds',
    section: UserSettingsSection.notifications,
    fieldId: 'sounds',
    label: _l((l10n) => l10n.notificationsDisableAllSoundsLabel),
    description: _l((l10n) => l10n.notificationsDisableAllSoundsDescription),
  ),
  _UserSettingsSearchOption(
    id: 'notifications:per-sound-volume',
    section: UserSettingsSection.notifications,
    fieldId: 'sounds',
    label: _l((l10n) => l10n.notificationsPerSoundVolumeTitle),
    description: _l((l10n) => l10n.notificationsPerSoundVolumeDescription),
  ),
  _UserSettingsSearchOption(
    id: 'security:email',
    section: UserSettingsSection.securityLogin,
    fieldId: 'account',
    label: _l((l10n) => l10n.securityLoginEmailSectionTitle),
    description: _lp(
      (l10n, productName) =>
          l10n.securityLoginEmailSectionDescription(productName),
    ),
  ),
  _UserSettingsSearchOption(
    id: 'security:password',
    section: UserSettingsSection.securityLogin,
    fieldId: 'account',
    label: _l((l10n) => l10n.securityLoginPasswordSectionTitle),
    description: _l((l10n) => l10n.securityLoginPasswordSectionDescription),
  ),
  _UserSettingsSearchOption(
    id: 'security:two-factor',
    section: UserSettingsSection.securityLogin,
    fieldId: 'security',
    label: _l((l10n) => l10n.securityTfaSectionTitle),
    description: _l((l10n) => l10n.securityTfaSectionDescription),
  ),
  _UserSettingsSearchOption(
    id: 'security:passkeys',
    section: UserSettingsSection.securityLogin,
    fieldId: 'security',
    label: _l((l10n) => l10n.securityPasskeysSectionTitle),
    description: _l((l10n) => l10n.securityPasskeysSectionDescription),
  ),
  _UserSettingsSearchOption(
    id: 'security:danger-zone',
    section: UserSettingsSection.securityLogin,
    fieldId: 'danger_zone',
    label: _l((l10n) => l10n.dangerZoneSectionTitle),
    keywords: [
      _l((l10n) => l10n.dangerZoneDeleteTitle),
      _l((l10n) => l10n.dangerZoneDisableTitle),
    ],
    description: _l((l10n) => l10n.dangerZoneSectionDescription),
  ),
  _UserSettingsSearchOption(
    id: 'security:delete-account',
    section: UserSettingsSection.securityLogin,
    fieldId: 'danger_zone',
    label: _l((l10n) => l10n.dangerZoneDeleteTitle),
    description: _l((l10n) => l10n.dangerZoneDeleteEntryDescription),
  ),
  _UserSettingsSearchOption(
    id: 'security:disable-account',
    section: UserSettingsSection.securityLogin,
    fieldId: 'danger_zone',
    label: _l((l10n) => l10n.dangerZoneDisableTitle),
    description: _l((l10n) => l10n.dangerZoneDisableDescription),
  ),
  _UserSettingsSearchOption(
    id: 'chat:inline-embeds',
    section: UserSettingsSection.chat,
    fieldId: 'display',
    label: _l((l10n) => l10n.messagesMediaDisplayInlineEmbedLabel),
  ),
  _UserSettingsSearchOption(
    id: 'chat:inline-attachments',
    section: UserSettingsSection.chat,
    fieldId: 'display',
    label: _lp(
      (l10n, productName) =>
          l10n.messagesMediaDisplayInlineAttachmentLabel(productName),
    ),
  ),
  _UserSettingsSearchOption(
    id: 'chat:link-previews',
    section: UserSettingsSection.chat,
    fieldId: 'display',
    label: _l((l10n) => l10n.messagesMediaLinkPreviewsToggleLabel),
    description: _l((l10n) => l10n.messagesMediaLinkPreviewsSectionDescription),
  ),
  _UserSettingsSearchOption(
    id: 'chat:reactions',
    section: UserSettingsSection.chat,
    fieldId: 'display',
    label: _l((l10n) => l10n.messagesMediaReactionsToggleLabel),
    description: _l((l10n) => l10n.messagesMediaReactionsSectionDescription),
  ),
  _UserSettingsSearchOption(
    id: 'chat:spoilers',
    section: UserSettingsSection.chat,
    fieldId: 'display',
    label: _l((l10n) => l10n.messagesMediaSpoilersRadioLabel),
    description: _l((l10n) => l10n.messagesMediaSpoilersSectionDescription),
  ),
  _UserSettingsSearchOption(
    id: 'chat:gif-autoplay',
    section: UserSettingsSection.chat,
    fieldId: 'media',
    label: _l((l10n) => l10n.messagesMediaGifsAutoSendLabel),
    description: _l((l10n) => l10n.messagesMediaGifsSectionDescription),
  ),
  _UserSettingsSearchOption(
    id: 'chat:camera-save-to-device',
    section: UserSettingsSection.chat,
    fieldId: 'media',
    label: _l((l10n) => l10n.messagesMediaCameraUploadsSaveToDeviceLabel),
    description: _l(
      (l10n) => l10n.messagesMediaCameraUploadsSectionDescription,
    ),
    keywords: [_l((l10n) => l10n.messagesMediaCameraUploadsSectionTitle)],
  ),
  _UserSettingsSearchOption(
    id: 'chat:double-tap-action',
    section: UserSettingsSection.chat,
    fieldId: 'gestures',
    label: _l((l10n) => l10n.messagesMediaGesturesDoubleTapActionLabel),
    description: _l((l10n) => l10n.messagesMediaGesturesSectionDescription),
    keywords: [
      _l((l10n) => l10n.messagesMediaGesturesSectionTitle),
      _l((l10n) => l10n.doubleTapReactionEditSubtitle),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'chat:swipe-right-to-left',
    section: UserSettingsSection.chat,
    fieldId: 'gestures',
    label: _l((l10n) => l10n.messagesMediaGesturesSwipeRightToLeftLabel),
    keywords: [
      _l((l10n) => l10n.messagesMediaGesturesSectionTitle),
      _l((l10n) => l10n.messagesMediaGesturesSwipeRightToLeftReplyName),
      _l(
        (l10n) => l10n.messagesMediaGesturesSwipeRightToLeftChannelDetailsName,
      ),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'chat:double-tap-reaction',
    section: UserSettingsSection.chat,
    fieldId: 'gestures',
    label: _l((l10n) => l10n.messagesMediaGesturesReactionLabel),
    description: _l((l10n) => l10n.messagesMediaGesturesReactionDescription),
    keywords: [
      _l((l10n) => l10n.messagesMediaGesturesSectionTitle),
      _l((l10n) => l10n.doubleTapReactionEditTitle),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'chat:expression-autocomplete',
    section: UserSettingsSection.chat,
    fieldId: 'input',
    label: _l((l10n) => l10n.messagesMediaAutocompleteDefaultEmojisLabel),
    keywords: [
      _l((l10n) => l10n.messagesMediaAutocompleteCustomEmojisLabel),
      _l((l10n) => l10n.messagesMediaAutocompleteStickersLabel),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'chat:trust-links',
    section: UserSettingsSection.chat,
    label: _l((l10n) => l10n.externalLinkTrustAllLabel),
    description: _l((l10n) => l10n.externalLinkTrustAllDisabledDescription),
    keywords: [_l((l10n) => l10n.externalLinksSectionTitle)],
  ),
  _UserSettingsSearchOption(
    id: 'chat:strip-tracking',
    section: UserSettingsSection.chat,
    label: _l((l10n) => l10n.externalLinkStripTrackingLabel),
    description: _l((l10n) => l10n.externalLinkStripTrackingDescription),
  ),
  _UserSettingsSearchOption(
    id: 'chat:hide-muted',
    section: UserSettingsSection.chat,
    label: _l((l10n) => l10n.messagesMediaDefaultHideMutedChannelsLabel),
    description: _l(
      (l10n) => l10n.messagesMediaDefaultHideMutedChannelsDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'favorites:display',
    section: UserSettingsSection.favorites,
    fieldId: 'favorites-picker',
    label: _l((l10n) => l10n.favoriteItemsShowInSuggestions),
    description: _l((l10n) => l10n.favoriteItemsShowInSuggestionsText),
    keywords: [
      _l((l10n) => l10n.favoriteItemsTab),
      _l((l10n) => l10n.advancedSettingInputButtonsLabel),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'favorites:button',
    section: UserSettingsSection.favorites,
    fieldId: 'favorites-picker',
    label: _l((l10n) => l10n.favoriteItemsShowButton),
    description: _l((l10n) => l10n.favoriteItemsShowButtonText),
    keywords: [_l((l10n) => l10n.favoriteItemsTab)],
  ),
  _UserSettingsSearchOption(
    id: 'favorites:copies',
    section: UserSettingsSection.favorites,
    fieldId: 'favorites-copies',
    label: _l(
      (l10n) => isFluxerMobileOs
          ? l10n.favoriteItemsCopiesOnThisPhone
          : l10n.favoriteItemsCopiesOnThisComputer,
    ),
    description: _l(
      (l10n) => isFluxerMobileOs
          ? l10n.favoriteItemsKeepCopiesTextPhone
          : l10n.favoriteItemsKeepCopiesText,
    ),
    keywords: [
      _l(
        (l10n) => isFluxerMobileOs
            ? l10n.favoriteItemsKeepCopiesPhone
            : l10n.favoriteItemsKeepCopies,
      ),
      _l((l10n) => l10n.favoriteItemsKeywordFolder),
      _l((l10n) => l10n.favoriteItemsKeywordRestore),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'favorites:transfer',
    section: UserSettingsSection.favorites,
    fieldId: 'favorites-transfer',
    label: _l((l10n) => l10n.favoriteItemsTransferTitle),
    description: _l((l10n) => l10n.favoriteItemsTransferText),
    keywords: [
      _l((l10n) => l10n.favoriteItemsKeywordExport),
      _l((l10n) => l10n.favoriteItemsKeywordImport),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'favorites:library',
    section: UserSettingsSection.favorites,
    fieldId: 'favorites-library',
    label: _l((l10n) => l10n.favoriteItemsYourFavorites),
    keywords: [
      _l((l10n) => l10n.favoriteItemsTab),
      _l((l10n) => l10n.favoriteItemsFilterImages),
      _l((l10n) => l10n.favoriteItemsFilterVideos),
      _l((l10n) => l10n.favoriteItemsKeywordExport),
      _l((l10n) => l10n.favoriteItemsKeywordImport),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'accessibility:saturation',
    section: UserSettingsSection.accessibility,
    fieldId: 'visual',
    label: _l((l10n) => l10n.accessibilitySaturationTitle),
  ),
  _UserSettingsSearchOption(
    id: 'accessibility:underline-links',
    section: UserSettingsSection.accessibility,
    fieldId: 'visual',
    label: _l((l10n) => l10n.accessibilityAlwaysUnderlineLinksLabel),
  ),
  _UserSettingsSearchOption(
    id: 'accessibility:alt-text',
    section: UserSettingsSection.accessibility,
    fieldId: 'visual',
    label: _l((l10n) => l10n.accessibilityShowAltTextOnImagesLabel),
    description: _l((l10n) => l10n.accessibilityShowAltTextOnImagesDescription),
  ),
  _UserSettingsSearchOption(
    id: 'accessibility:strikethrough',
    section: UserSettingsSection.accessibility,
    fieldId: 'visual',
    label: _l((l10n) => l10n.accessibilityDimStrikethroughTextLabel),
  ),
  _UserSettingsSearchOption(
    id: 'accessibility:dm-preview',
    section: UserSettingsSection.accessibility,
    fieldId: 'visual',
    label: _l((l10n) => l10n.accessibilityDmMessagePreviewModeLabel),
  ),
  _UserSettingsSearchOption(
    id: 'accessibility:screen-reader',
    section: UserSettingsSection.accessibility,
    fieldId: 'screen-reader',
    label: _l((l10n) => l10n.accessibilityScreenReaderAnnounceNewMessagesLabel),
    description: _l(
      (l10n) => l10n.accessibilityScreenReaderAnnounceNewMessagesDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'accessibility:screen-reader-call-joins',
    section: UserSettingsSection.accessibility,
    fieldId: 'screen-reader',
    label: _l((l10n) => l10n.accessibilityAnnounceCallJoinsAndLeavesLabel),
    description: _l(
      (l10n) => l10n.accessibilityAnnounceCallJoinsAndLeavesDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'accessibility:always-show-call-controls',
    section: UserSettingsSection.accessibility,
    fieldId: 'screen-reader',
    label: _l((l10n) => l10n.settingsAlwaysShowCallControlsLabel),
    description: _l((l10n) => l10n.settingsAlwaysShowCallControlsDescription),
  ),
  _UserSettingsSearchOption(
    id: 'accessibility:focus-ring',
    section: UserSettingsSection.accessibility,
    fieldId: 'keyboard',
    label: _l((l10n) => l10n.accessibilityShowTextareaFocusRingLabel),
  ),
  _UserSettingsSearchOption(
    id: 'accessibility:escape-keyboard',
    section: UserSettingsSection.accessibility,
    fieldId: 'keyboard',
    label: _l((l10n) => l10n.accessibilityEscapeExitsKeyboardModeLabel),
  ),
  _UserSettingsSearchOption(
    id: 'accessibility:context-menu-shortcuts',
    section: UserSettingsSection.accessibility,
    fieldId: 'keyboard',
    label: _l((l10n) => l10n.accessibilityShowContextMenuShortcutsLabel),
  ),
  _UserSettingsSearchOption(
    id: 'accessibility:confirm-calls',
    section: UserSettingsSection.accessibility,
    fieldId: 'keyboard',
    label: _l((l10n) => l10n.accessibilityConfirmBeforeStartingCallsLabel),
  ),
  _UserSettingsSearchOption(
    id: 'accessibility:reduced-motion',
    section: UserSettingsSection.accessibility,
    fieldId: 'motion',
    label: _l((l10n) => l10n.accessibilitySyncReducedMotionWithSystemLabel),
    description: _l(
      (l10n) => l10n.accessibilitySyncReducedMotionWithSystemDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'accessibility:emoji-animation',
    section: UserSettingsSection.accessibility,
    fieldId: 'animation',
    label: _l((l10n) => l10n.accessibilityPlayAnimatedEmojisLabel),
  ),
  _UserSettingsSearchOption(
    id: 'av:change-audio-output',
    section: UserSettingsSection.audioAndVideo,
    fieldId: 'audio',
    label: _l((l10n) => l10n.voiceChangeAudioOutputLabel),
  ),
  _UserSettingsSearchOption(
    id: 'av:input-device',
    section: UserSettingsSection.audioAndVideo,
    fieldId: 'audio',
    label: _l((l10n) => l10n.audioAndVideoInputDeviceLabel),
  ),
  _UserSettingsSearchOption(
    id: 'av:output-device',
    section: UserSettingsSection.audioAndVideo,
    fieldId: 'audio',
    label: _l((l10n) => l10n.audioAndVideoOutputDeviceLabel),
  ),
  _UserSettingsSearchOption(
    id: 'av:speaker',
    section: UserSettingsSection.audioAndVideo,
    fieldId: 'audio',
    label: _l((l10n) => l10n.audioAndVideoUseSpeakerLabel),
    description: _l((l10n) => l10n.audioAndVideoUseSpeakerDescription),
  ),
  _UserSettingsSearchOption(
    id: 'av:input-volume',
    section: UserSettingsSection.audioAndVideo,
    fieldId: 'audio',
    label: _l((l10n) => l10n.audioAndVideoInputVolumeLabel),
  ),
  _UserSettingsSearchOption(
    id: 'av:output-volume',
    section: UserSettingsSection.audioAndVideo,
    fieldId: 'audio',
    label: _l((l10n) => l10n.audioAndVideoOutputVolumeLabel),
  ),
  _UserSettingsSearchOption(
    id: 'av:muted-speech',
    section: UserSettingsSection.audioAndVideo,
    fieldId: 'audio',
    label: _l((l10n) => l10n.audioAndVideoMutedSpeechLabel),
    description: _l((l10n) => l10n.audioAndVideoMutedSpeechDescription),
    appleOrAndroidOnly: true,
  ),
  _UserSettingsSearchOption(
    id: 'av:voice-processing',
    section: UserSettingsSection.audioAndVideo,
    fieldId: 'audio',
    label: _l((l10n) => l10n.audioAndVideoVoiceProcessingSectionTitle),
    keywords: [
      _l((l10n) => l10n.audioAndVideoNoiseSuppressionSectionTitle),
      _l((l10n) => l10n.audioAndVideoNoiseSuppressionGateLabel),
      _l((l10n) => l10n.audioAndVideoEchoCancellationLabel),
      _l((l10n) => l10n.audioAndVideoAutomaticGainControlLabel),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'av:camera',
    section: UserSettingsSection.audioAndVideo,
    fieldId: 'video',
    label: _l((l10n) => l10n.audioAndVideoCameraQualitySectionTitle),
  ),
  _UserSettingsSearchOption(
    id: 'av:screen-share',
    section: UserSettingsSection.audioAndVideo,
    fieldId: 'video',
    label: _l((l10n) => l10n.audioAndVideoScreenShareQualitySectionTitle),
  ),
  _UserSettingsSearchOption(
    id: 'privacy:profile',
    section: UserSettingsSection.privacyDashboard,
    fieldId: 'profile-privacy',
    label: _l((l10n) => l10n.privacyDashboardProfilePrivacyTitle),
  ),
  _UserSettingsSearchOption(
    id: 'privacy:friend-requests',
    section: UserSettingsSection.privacyDashboard,
    fieldId: 'connections',
    label: _l((l10n) => l10n.privacyDashboardFriendRequestsTitle),
  ),
  _UserSettingsSearchOption(
    id: 'privacy:direct-messages',
    section: UserSettingsSection.privacyDashboard,
    fieldId: 'connections',
    label: _l((l10n) => l10n.privacyDashboardDirectMessagesTitle),
  ),
  _UserSettingsSearchOption(
    id: 'privacy:incoming-calls',
    section: UserSettingsSection.privacyDashboard,
    fieldId: 'communication',
    label: _l((l10n) => l10n.privacyDashboardIncomingCallsTitle),
  ),
  _UserSettingsSearchOption(
    id: 'privacy:group-dm',
    section: UserSettingsSection.privacyDashboard,
    fieldId: 'communication',
    label: _l((l10n) => l10n.privacyDashboardGroupDmTitle),
  ),
  _UserSettingsSearchOption(
    id: 'privacy:sensitive-content',
    section: UserSettingsSection.privacyDashboard,
    fieldId: 'sensitive-content',
    label: _l((l10n) => l10n.sensitiveContentFriendDmLabel),
  ),
  _UserSettingsSearchOption(
    id: 'privacy:saved-identity',
    section: UserSettingsSection.privacyDashboard,
    fieldId: 'voice-encryption',
    label: _l((l10n) => l10n.privacySavedIdentityLabel),
    description: _lp(
      (l10n, productName) => l10n.privacySavedIdentityDescription(productName),
    ),
  ),
  _UserSettingsSearchOption(
    id: 'privacy:voice-activity',
    section: UserSettingsSection.privacyDashboard,
    fieldId: 'active-now',
    label: _l((l10n) => l10n.privacyDashboardShareVoiceActivity),
  ),
  _UserSettingsSearchOption(
    id: 'language:app-language',
    section: UserSettingsSection.languageAndTime,
    label: _l((l10n) => l10n.languageAndTimeLanguageSectionTitle),
    description: _l((l10n) => l10n.languageAndTimeLanguageSectionDescription),
  ),
  _UserSettingsSearchOption(
    id: 'language:time-format',
    section: UserSettingsSection.languageAndTime,
    label: _l((l10n) => l10n.languageAndTimeTimeFormatSectionTitle),
    description: _l((l10n) => l10n.languageAndTimeTimeFormatSectionDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:preupload',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-privacy',
    label: _l((l10n) => l10n.advancedSettingPreuploadAttachmentsLabel),
    description: _l(
      (l10n) => l10n.advancedSettingPreuploadAttachmentsDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:strip-tracking',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-privacy',
    label: _l((l10n) => l10n.advancedSettingStripTrackingLabel),
    description: _l((l10n) => l10n.advancedSettingStripTrackingDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:trust-links',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-privacy',
    label: _l((l10n) => l10n.advancedSettingTrustAllLinksLabel),
    description: _l((l10n) => l10n.externalLinkTrustAllDisabledDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:screen-share-preview',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-privacy',
    label: _l((l10n) => l10n.advancedSettingScreenSharePreviewBehaviorLabel),
    description: _l(
      (l10n) => l10n.advancedSettingScreenSharePreviewBehaviorDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:accounts',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-experimental',
    label: _l(accountsSettingLabel),
    description: _l(accountsSettingDescription),
    keywords: [
      _l((l10n) => l10n.accountsSettingLabel),
      _l((l10n) => l10n.tabsSettingLabelPhone),
      _l((l10n) => l10n.profileTabMenuSwitchAccounts),
      _l((l10n) => l10n.advancedSettingsCategoryExperimental),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'advanced:account-bar',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-experimental',
    label: _l((l10n) => l10n.accountBarSettingLabel),
    description: _l((l10n) => l10n.accountBarSettingDescription),
    keywords: [_l((l10n) => l10n.advancedSettingsCategoryExperimental)],
    largeScreensOnly: true,
  ),
  _UserSettingsSearchOption(
    id: 'advanced:tabs',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-experimental',
    label: _l((l10n) => l10n.tabsSettingLabel),
    description: _l(tabsSettingDescription),
    keywords: [
      _l((l10n) => l10n.newTabSettingLabel),
      _l((l10n) => l10n.advancedSettingsCategoryExperimental),
    ],
    largeScreensOnly: true,
  ),
  _UserSettingsSearchOption(
    id: 'advanced:navigation-buttons',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-experimental',
    label: _l((l10n) => l10n.navigationButtonsSettingLabel),
    description: _l(navigationButtonsSettingDescription),
    keywords: [_l((l10n) => l10n.advancedSettingsCategoryExperimental)],
    largeScreensOnly: true,
  ),
  _UserSettingsSearchOption(
    id: 'advanced:neko',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-appearance',
    label: _l((l10n) => l10n.advancedSettingShowNekoLabel),
    description: _l((l10n) => l10n.advancedSettingShowNekoDescriptionTouch),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:splash-animation',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-appearance',
    label: _l((l10n) => l10n.advancedSettingMobileSplashZoomAnimationLabel),
    description: _l(
      (l10n) => l10n.advancedSettingMobileSplashZoomAnimationDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:splash-quotes',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-appearance',
    label: _l((l10n) => l10n.advancedSettingSplashQuotesLabel),
    description: _l((l10n) => l10n.advancedSettingSplashQuotesDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:keyboard-hints',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-appearance',
    label: _l((l10n) => l10n.advancedSettingKeyboardHintsLabel),
    description: _l((l10n) => l10n.advancedSettingKeyboardHintsDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:favorites',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-appearance',
    label: _l((l10n) => l10n.advancedSettingEnableFavoritesLabel),
    description: _l((l10n) => l10n.advancedSettingEnableFavoritesDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:voice-join',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-appearance',
    label: _l((l10n) => l10n.advancedSettingVoiceChannelJoinBehaviorLabel),
    description: _l(
      (l10n) => l10n.advancedSettingVoiceChannelJoinBehaviorDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:text-selection',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-accessibility',
    label: _l((l10n) => l10n.advancedSettingEnableTextSelectionLabel),
    description: _l(
      (l10n) => l10n.advancedSettingEnableTextSelectionDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:seek-thumbnails',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-accessibility',
    label: _l((l10n) => l10n.advancedSettingVideoSeekThumbnailsLabel),
    description: _l(
      (l10n) => l10n.advancedSettingVideoSeekThumbnailsDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:haptic-feedback',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-accessibility',
    label: _l((l10n) => l10n.advancedSettingHapticFeedbackLabel),
    description: _l((l10n) => l10n.advancedSettingHapticFeedbackDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:auto-send-gifs',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-chat',
    label: _l((l10n) => l10n.advancedSettingAutoSendGifsLabel),
    description: _l((l10n) => l10n.advancedSettingAutoSendGifsDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:media-buttons',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-chat',
    label: _l((l10n) => l10n.advancedSettingMediaButtonsLabel),
    description: _l((l10n) => l10n.advancedSettingMediaButtonsDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:search-engines',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-chat',
    label: _l((l10n) => l10n.advancedSettingSearchEnginesLabel),
    description: _l((l10n) => l10n.advancedSettingSearchEnginesDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:translators',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-chat',
    label: _l((l10n) => l10n.advancedSettingTranslatorsLabel),
    description: _l((l10n) => l10n.advancedSettingTranslatorsDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:reverse-image-search',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-chat',
    label: _l((l10n) => l10n.advancedSettingReverseImageSearchLabel),
    description: _l(
      (l10n) => l10n.advancedSettingReverseImageSearchDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:scroll-on-send',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-chat',
    label: _l((l10n) => l10n.advancedSettingScrollToBottomOnSendLabel),
    description: _l(
      (l10n) => l10n.advancedSettingScrollToBottomOnSendDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:skip-mark-read',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-chat',
    label: _l((l10n) => l10n.advancedSettingSkipMarkAllAsReadLabel),
    description: _l((l10n) => l10n.advancedSettingSkipMarkAllAsReadDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:hide-muted',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-chat',
    label: _l((l10n) => l10n.advancedSettingHideMutedChannelsLabel),
    description: _l((l10n) => l10n.advancedSettingHideMutedChannelsDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:screen-share-codec',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-media',
    label: _l((l10n) => l10n.advancedSettingScreenShareCodecLabel),
    description: _l((l10n) => l10n.advancedSettingScreenShareCodecDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:screen-share-encoder',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-media',
    label: _l((l10n) => l10n.advancedSettingScreenShareEncoderLabel),
    description: _l(
      (l10n) => l10n.advancedSettingScreenShareEncoderDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:media-cache-limit',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-media-cache',
    label: _l((l10n) => l10n.advancedSettingMediaCacheLimitLabel),
    description: _l((l10n) => l10n.advancedSettingMediaCacheLimitDescription),
    keywords: [_l((l10n) => l10n.advancedSettingsCategoryMediaCache)],
  ),
  _UserSettingsSearchOption(
    id: 'advanced:media-cache-keep',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-media-cache',
    label: _l((l10n) => l10n.advancedSettingMediaCacheKeepLabel),
    description: _l((l10n) => l10n.advancedSettingMediaCacheKeepDescription),
    keywords: [_l((l10n) => l10n.advancedSettingsCategoryMediaCache)],
  ),
  _UserSettingsSearchOption(
    id: 'advanced:media-cache-clear',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-media-cache',
    label: _l((l10n) => l10n.advancedSettingMediaCacheClearLabel),
    description: _l((l10n) => l10n.advancedSettingMediaCacheClearDescription),
    keywords: [_l((l10n) => l10n.advancedSettingsCategoryMediaCache)],
  ),
  _UserSettingsSearchOption(
    id: 'advanced:new-device-alerts',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-voice',
    label: _l((l10n) => l10n.advancedSettingNewDeviceAlertsLabel),
    description: _l((l10n) => l10n.advancedSettingNewDeviceAlertsDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:connection-volume',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-voice',
    label: _l((l10n) => l10n.advancedSettingConnectionVolumeControlsLabel),
    description: _l(
      (l10n) => l10n.advancedSettingConnectionVolumeControlsDescription,
    ),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:developer-mode',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-settings-developer',
    label: _l((l10n) => l10n.advancedSettingDeveloperModeLabel),
    description: _l((l10n) => l10n.advancedSettingDeveloperModeDescription),
  ),
  _UserSettingsSearchOption(
    id: 'advanced:performance-reporting',
    section: UserSettingsSection.advanced,
    fieldId: 'advanced-performance',
    label: _l((l10n) => l10n.advancedPerformanceReportingLabel),
    description: _l((l10n) => l10n.advancedCrashReportingSectionDescription),
  ),
  _UserSettingsSearchOption(
    id: 'applications-dev',
    section: UserSettingsSection.applications,
    fieldId: 'applications-list',
    label: _l((l10n) => l10n.applicationsSearchBots),
    description: _l((l10n) => l10n.applicationsSearchBotsDescription),
    keywords: [
      _l((l10n) => l10n.applicationsTitle),
      _l((l10n) => l10n.applicationsSearchBotsKeyword),
      _l((l10n) => l10n.userSettingsGroupDeveloper),
      _l((l10n) => l10n.applicationsCreate),
      _l((l10n) => l10n.applicationsSearchDocumentation),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'applications-info',
    section: UserSettingsSection.applications,
    fieldId: 'applications-info',
    label: _l((l10n) => l10n.applicationsInfoTitle),
    description: _l((l10n) => l10n.applicationsSearchInfoDescription),
    keywords: [
      _l((l10n) => l10n.applicationsName),
      _l((l10n) => l10n.applicationsPublicBot),
      _l((l10n) => l10n.applicationsRedirectUris),
      _l((l10n) => l10n.applicationsRequireCodeGrant),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'applications-bot-profile',
    section: UserSettingsSection.applications,
    fieldId: 'applications-bot-profile',
    label: _l((l10n) => l10n.applicationsBotProfileTitle),
    description: _l((l10n) => l10n.applicationsSearchBotProfileDescription),
    keywords: [
      _l((l10n) => l10n.applicationsBotAvatar),
      _l((l10n) => l10n.applicationsBotUsername),
      _l((l10n) => l10n.applicationsBotBio),
      _l((l10n) => l10n.applicationsFriendlyBot),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'applications-oauth-builder',
    section: UserSettingsSection.applications,
    fieldId: 'applications-oauth-builder',
    label: _l((l10n) => l10n.applicationsOauthBuilderTitle),
    description: _l((l10n) => l10n.applicationsSearchOauthDescription),
    keywords: [
      _l((l10n) => l10n.applicationsScopes),
      _l((l10n) => l10n.applicationsBotPermissions),
      _l((l10n) => l10n.applicationsCopyAuthorizeUrl),
    ],
  ),
  _UserSettingsSearchOption(
    id: 'applications-secrets',
    section: UserSettingsSection.applications,
    fieldId: 'applications-secrets',
    label: _l((l10n) => l10n.applicationsSecretsTitle),
    description: _l((l10n) => l10n.applicationsSearchSecretsDescription),
    keywords: [
      _l((l10n) => l10n.applicationsClientSecret),
      _l((l10n) => l10n.applicationsBotToken),
      _l((l10n) => l10n.applicationsRegenerate),
    ],
  ),
];

List<UserSettingsSearchLabel> _extraKeywordsForScrollField(String scrollId) {
  switch (scrollId) {
    case 'theme':
      return [
        _l((l10n) => l10n.lookAndFeelThemeDark),
        _l((l10n) => l10n.lookAndFeelThemeDarkLegacy),
        _l((l10n) => l10n.lookAndFeelThemeLight),
        _l((l10n) => l10n.lookAndFeelThemeCoal),
        _l((l10n) => l10n.lookAndFeelThemeSystem),
      ];
    case 'account':
      return [
        _l((l10n) => l10n.securityLoginEmailSectionTitle),
        _l((l10n) => l10n.securityLoginPasswordSectionTitle),
      ];
    case 'security':
      return [
        _l((l10n) => l10n.securityTfaSectionTitle),
        _l((l10n) => l10n.securityPasskeysSectionTitle),
      ];
    case 'interface':
      return [
        _l((l10n) => l10n.lookAndFeelKeyboardHintsTitle),
        _l((l10n) => l10n.lookAndFeelHideKeyboardHintsLabel),
      ];
    case 'channel-list':
      return [_l((l10n) => l10n.lookAndFeelChannelTypingIndicatorsTitle)];
    case 'keyboard':
      return [
        _l((l10n) => l10n.lookAndFeelKeyboardHintsTitle),
        _l((l10n) => l10n.userSettingsNavShortcuts),
      ];
    case 'notifications':
      return [_l((l10n) => l10n.notificationsEnableNotificationsLabel)];
    default:
      return const [];
  }
}

UserSettingsSearchLabel? _descriptionForScrollField(String scrollId) {
  switch (scrollId) {
    case 'theme':
      return _l((l10n) => l10n.lookAndFeelThemeSectionDescription);
    case 'hdr':
      return _l((l10n) => l10n.lookAndFeelHdrSectionDescription);
    case 'app-zoom-level':
      return _l((l10n) => l10n.lookAndFeelAppZoomDescription);
    case 'messages':
      return _l((l10n) => l10n.lookAndFeelMessagesSectionDescription);
    case 'interface':
      return _l((l10n) => l10n.lookAndFeelInterfaceDescription);
    case 'account':
      return _l((l10n) => l10n.securityAccountDescription);
    case 'security':
      return _l((l10n) => l10n.securitySectionDescription);
    default:
      return null;
  }
}
