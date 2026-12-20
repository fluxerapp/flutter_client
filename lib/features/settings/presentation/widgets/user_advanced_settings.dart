import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/observability/reporting_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';
import 'package:fluxer_app/features/settings/presentation/sheets/advanced_configure_sheets.dart';
import 'package:fluxer_app/features/settings/presentation/sheets/advanced_search_provider_sheet.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/interface_extra_switch.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/tabs/account_bar_icons_setting.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/tabs/location_tabs_setting.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/tabs/navigation_buttons_setting.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/tabs/new_tab_setting.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/wide_settings_content_layout.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/interface_extras_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/local_settings_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/synced_extras_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/advanced_setting_visibility.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/domain_actions.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/tabs_setting_text.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_enabled_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/external_links/external_link_utils.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class UserAdvancedSettings extends ConsumerWidget {
  const UserAdvancedSettings({super.key, this.scrollController});

  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = FluxerLocalizations.of(context);

    return SingleChildScrollView(
      controller: scrollController,
      padding: settingsScrollPadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FluxerSettingsSection(
            sectionId: 'advanced-settings-privacy',
            title: l10n.advancedSettingsCategoryPrivacy,
            isFirst: true,
            children: [
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingPreuploadAttachmentsLabel,
                description:
                    l10n.advancedSettingPreuploadAttachmentsDescription,
                value: ref.watch(
                  advancedPreferencesProvider.select(
                    (state) => state.preuploadMessageAttachments,
                  ),
                ),
                onChanged: (value) => ref
                    .read(advancedPreferencesProvider.notifier)
                    .setPreuploadMessageAttachments(value: value),
              ),
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingStripTrackingLabel,
                description: l10n.advancedSettingStripTrackingDescription,
                value: ref.watch(
                  chatPreferencesProvider.select((state) => state.sanitizeUrls),
                ),
                onChanged: (value) => ref
                    .read(chatPreferencesProvider.notifier)
                    .setSanitizeUrls(value: value),
              ),
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingTrustAllLinksLabel,
                description: trustedDomainsDescription(
                  l10n: l10n,
                  trustAll: ref.watch(
                    userSettingsViewModelProvider.select(
                      (state) => state.trustAllDomains,
                    ),
                  ),
                  trustedCount: ref.watch(
                    userSettingsViewModelProvider.select(
                      (state) => state.trustedDomainsCount,
                    ),
                  ),
                ),
                value: ref.watch(
                  userSettingsViewModelProvider.select(
                    (state) => state.trustAllDomains,
                  ),
                ),
                onChanged: (value) =>
                    handleTrustAllDomainsChange(context, ref, value: value),
              ),
              FluxerSettingsConfigureRow(
                title: l10n.advancedSettingScreenSharePreviewBehaviorLabel,
                description:
                    l10n.advancedSettingScreenSharePreviewBehaviorDescription,
                configureLabel: l10n.advancedSettingsConfigure,
                onConfigure: () => showAdvancedScreenSharePreviewSheet(context),
              ),
            ],
          ),
          FluxerSettingsSection(
            sectionId: 'advanced-settings-appearance',
            title: l10n.advancedSettingsCategoryAppearance,
            children: [
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingShowNekoLabel,
                description: isTouchPrimaryInput(ref)
                    ? l10n.advancedSettingShowNekoDescriptionTouch
                    : l10n.advancedSettingShowNekoDescription,
                value: ref.watch(
                  appearancePreferencesProvider.select(
                    (state) => state.showNeko,
                  ),
                ),
                onChanged: (value) => ref
                    .read(appearancePreferencesProvider.notifier)
                    .setShowNeko(value: value),
              ),
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingShowHelpButtonLabel,
                description: l10n.advancedSettingShowHelpButtonDescription,
                value: !ref.watch(
                  syncedExtrasPreferencesProvider.select(
                    (state) => state.hideHelpButton,
                  ),
                ),
                onChanged: (value) => ref
                    .read(syncedExtrasPreferencesProvider.notifier)
                    .setHideHelpButton(value: !value),
              ),
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingMobileSplashZoomAnimationLabel,
                description:
                    l10n.advancedSettingMobileSplashZoomAnimationDescription,
                value: ref.watch(
                  appearancePreferencesProvider.select(
                    (state) => state.mobileSplashZoomAnimation,
                  ),
                ),
                onChanged: (value) => ref
                    .read(appearancePreferencesProvider.notifier)
                    .setMobileSplashZoomAnimation(value: value),
              ),
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingSplashQuotesLabel,
                description: l10n.advancedSettingSplashQuotesDescription,
                value: ref.watch(
                  localSettingsProvider.select(
                    (state) => state.splashQuotesEnabled,
                  ),
                ),
                onChanged: (value) => ref
                    .read(localSettingsProvider.notifier)
                    .setSplashQuotesEnabled(value: value),
              ),
              if (showKeyboardShortcutAdvancedSettings(context))
                FluxerSettingsSwitchItem(
                  label: l10n.advancedSettingKeyboardHintsLabel,
                  description: l10n.advancedSettingKeyboardHintsDescription,
                  value: !ref.watch(
                    appearancePreferencesProvider.select(
                      (state) => state.hideKeyboardHints,
                    ),
                  ),
                  onChanged: (value) => ref
                      .read(appearancePreferencesProvider.notifier)
                      .setHideKeyboardHints(value: !value),
                ),
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingEnableFavoritesLabel,
                description: l10n.advancedSettingEnableFavoritesDescription,
                value: ref.watch(
                  appearancePreferencesProvider.select(
                    (state) => state.showFavorites,
                  ),
                ),
                onChanged: (value) => ref
                    .read(appearancePreferencesProvider.notifier)
                    .setShowFavorites(value: value),
              ),
              FluxerSettingsConfigureRow(
                title: l10n.advancedSettingVoiceChannelJoinBehaviorLabel,
                description: showKeyboardShortcutAdvancedSettings(context)
                    ? l10n.advancedSettingVoiceChannelJoinBehaviorDescription
                    : l10n.advancedSettingConfirmBeforeJoiningVoiceLabel,
                configureLabel: l10n.advancedSettingsConfigure,
                onConfigure: () => showAdvancedVoiceJoinSheet(context),
              ),
            ],
          ),
          FluxerSettingsSection(
            sectionId: 'advanced-settings-accessibility',
            title: l10n.advancedSettingsCategoryAccessibility,
            children: [
              if (showWideLayoutAdvancedSettings(context) &&
                  isTouchPrimaryInput(ref))
                FluxerSettingsSwitchItem(
                  label: l10n.advancedSettingEnableTextSelectionLabel,
                  description:
                      l10n.advancedSettingEnableTextSelectionDescription,
                  value: ref.watch(
                    advancedPreferencesProvider.select(
                      (state) => state.enableTextSelection,
                    ),
                  ),
                  onChanged: (value) => ref
                      .read(advancedPreferencesProvider.notifier)
                      .setEnableTextSelection(value: value),
                ),
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingVideoSeekThumbnailsLabel,
                description: l10n.advancedSettingVideoSeekThumbnailsDescription,
                value: ref.watch(
                  advancedPreferencesProvider.select(
                    (state) => state.showVideoSeekPreviewThumbnails,
                  ),
                ),
                onChanged: (value) => ref
                    .read(advancedPreferencesProvider.notifier)
                    .setShowVideoSeekPreviewThumbnails(value: value),
              ),
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingHapticFeedbackLabel,
                description: l10n.advancedSettingHapticFeedbackDescription,
                value: ref.watch(
                  localSettingsProvider.select((state) => state.hapticsEnabled),
                ),
                onChanged: (value) => ref
                    .read(localSettingsProvider.notifier)
                    .setHapticsEnabled(value: value),
              ),
            ],
          ),
          FluxerSettingsSection(
            sectionId: 'advanced-settings-chat',
            title: l10n.advancedSettingsCategoryChat,
            children: [
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingAutoSendGifsLabel,
                description: l10n.advancedSettingAutoSendGifsDescription,
                value: ref.watch(
                  chatPreferencesProvider.select(
                    (state) => state.autoSendKlipyGifs,
                  ),
                ),
                onChanged: (value) => ref
                    .read(chatPreferencesProvider.notifier)
                    .setAutoSendKlipyGifs(value: value),
              ),
              if (!ref.watch(favoritesEnabledProvider))
                FluxerSettingsSwitchItem(
                  label: l10n.advancedSettingSaveGifFavoritesLabel,
                  description: l10n.advancedSettingSaveGifFavoritesDescription,
                  value: ref.watch(
                    advancedPreferencesProvider.select(
                      (state) => state.saveGifFavoritesAsSavedMedia,
                    ),
                  ),
                  onChanged: (value) => ref
                      .read(advancedPreferencesProvider.notifier)
                      .setSaveGifFavoritesAsSavedMedia(value: value),
                ),
              InterfaceExtraSwitch(
                flag: InterfaceExtraFlag.sequentialFileSend,
                label: l10n.advancedSettingSequentialFileSendLabel,
                description: l10n.advancedSettingSequentialFileSendDescription,
              ),
              InterfaceExtraSwitch(
                flag: InterfaceExtraFlag.keepAttachmentsOnEmptyEdit,
                label: l10n.advancedSettingKeepAttachmentsOnEmptyEditLabel,
                description:
                    l10n.advancedSettingKeepAttachmentsOnEmptyEditDescription,
              ),
              if (!isTouchPrimaryInput(ref))
                InterfaceExtraSwitch(
                  flag: InterfaceExtraFlag.messageDoubleClickActions,
                  label: l10n.advancedSettingDoubleClickActionsLabel,
                  description:
                      l10n.advancedSettingDoubleClickActionsDescription,
                ),
              FluxerSettingsConfigureRow(
                title: l10n.advancedSettingMediaButtonsLabel,
                description: l10n.advancedSettingMediaButtonsDescription,
                configureLabel: l10n.advancedSettingsConfigure,
                onConfigure: () => showAdvancedMediaButtonsSheet(context),
              ),
              FluxerSettingsConfigureRow(
                title: l10n.advancedSettingSearchEnginesLabel,
                description: l10n.advancedSettingSearchEnginesDescription,
                configureLabel: l10n.advancedSettingsConfigure,
                onConfigure: () => showAdvancedSearchProviderSheet(
                  context,
                  SearchProviderMode.text,
                ),
              ),
              FluxerSettingsConfigureRow(
                title: l10n.advancedSettingTranslatorsLabel,
                description: l10n.advancedSettingTranslatorsDescription,
                configureLabel: l10n.advancedSettingsConfigure,
                onConfigure: () => showAdvancedSearchProviderSheet(
                  context,
                  SearchProviderMode.translate,
                ),
              ),
              FluxerSettingsConfigureRow(
                title: l10n.advancedSettingReverseImageSearchLabel,
                description: l10n.advancedSettingReverseImageSearchDescription,
                configureLabel: l10n.advancedSettingsConfigure,
                onConfigure: () => showAdvancedSearchProviderSheet(
                  context,
                  SearchProviderMode.image,
                ),
              ),
              if (showWideLayoutAdvancedSettings(context))
                FluxerSettingsConfigureRow(
                  title: l10n.advancedSettingMessageActionBarLabel,
                  description: l10n.advancedSettingMessageActionBarDescription,
                  configureLabel: l10n.advancedSettingsConfigure,
                  onConfigure: () => showAdvancedMessageActionBarSheet(context),
                ),
              FluxerSettingsConfigureRow(
                title: l10n.advancedSettingExpressionAutocompleteLabel,
                description:
                    l10n.advancedSettingExpressionAutocompleteDescription,
                configureLabel: l10n.advancedSettingsConfigure,
                onConfigure: () =>
                    showAdvancedExpressionAutocompleteSheet(context),
              ),
              if (showWideLayoutAdvancedSettings(context))
                FluxerSettingsConfigureRow(
                  title: l10n.advancedSettingInputButtonsLabel,
                  description: l10n.advancedSettingInputButtonsDescription,
                  configureLabel: l10n.advancedSettingsConfigure,
                  onConfigure: () => showAdvancedInputButtonsSheet(context),
                ),
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingScrollToBottomOnSendLabel,
                description:
                    l10n.advancedSettingScrollToBottomOnSendDescription,
                value: ref.watch(
                  advancedPreferencesProvider.select(
                    (state) => state.scrollToBottomOnMessageSend,
                  ),
                ),
                onChanged: (value) => ref
                    .read(advancedPreferencesProvider.notifier)
                    .setScrollToBottomOnMessageSend(value: value),
              ),
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingSkipMarkAllAsReadLabel,
                description: l10n.advancedSettingSkipMarkAllAsReadDescription,
                value: ref.watch(
                  advancedPreferencesProvider.select(
                    (state) => state.skipMarkAllAsReadConfirmation,
                  ),
                ),
                onChanged: (value) => ref
                    .read(advancedPreferencesProvider.notifier)
                    .setSkipMarkAllAsReadConfirmation(value: value),
              ),
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingHideMutedChannelsLabel,
                description: l10n.advancedSettingHideMutedChannelsDescription,
                value: ref.watch(
                  userSettingsViewModelProvider.select(
                    (state) => state.defaultHideMutedChannels,
                  ),
                ),
                onChanged: (value) => handleDefaultHideMutedChannelsChange(
                  context,
                  ref,
                  value: value,
                ),
              ),
            ],
          ),
          FluxerSettingsSection(
            sectionId: 'advanced-settings-media',
            title: l10n.advancedSettingsCategoryMedia,
            children: [
              FluxerSelect<ScreenShareCodecPreference>(
                label: l10n.advancedSettingScreenShareCodecLabel,
                description: l10n.advancedSettingScreenShareCodecDescription,
                value: ref.watch(
                  voiceSettingsProvider.select(
                    (state) => state.preferredScreenShareCodec,
                  ),
                ),
                items: [
                  FluxerSelectItem(
                    value: ScreenShareCodecPreference.auto,
                    label: l10n.advancedSettingScreenShareCodecAuto,
                  ),
                  FluxerSelectItem(
                    value: ScreenShareCodecPreference.av1,
                    label: l10n.advancedSettingScreenShareCodecAv1,
                    enabled: ref.watch(
                      voiceSettingsProvider.select(
                        (state) => state.screenShareAv1OptIn,
                      ),
                    ),
                  ),
                  FluxerSelectItem(
                    value: ScreenShareCodecPreference.h265,
                    label: l10n.advancedSettingScreenShareCodecH265,
                    enabled: ref.watch(
                      voiceSettingsProvider.select(
                        (state) => state.screenShareHevcOptIn,
                      ),
                    ),
                  ),
                  FluxerSelectItem(
                    value: ScreenShareCodecPreference.vp9,
                    label: l10n.advancedSettingScreenShareCodecVp9,
                  ),
                  FluxerSelectItem(
                    value: ScreenShareCodecPreference.h264,
                    label: l10n.advancedSettingScreenShareCodecH264,
                  ),
                  FluxerSelectItem(
                    value: ScreenShareCodecPreference.vp8,
                    label: l10n.advancedSettingScreenShareCodecVp8,
                  ),
                ],
                onChanged: ref
                    .read(voiceSettingsProvider.notifier)
                    .setPreferredScreenShareCodec,
              ),
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingScreenShareAv1OptInLabel,
                description: l10n.advancedSettingScreenShareOptInDescription,
                value: ref.watch(
                  voiceSettingsProvider.select(
                    (state) => state.screenShareAv1OptIn,
                  ),
                ),
                onChanged: (value) => ref
                    .read(voiceSettingsProvider.notifier)
                    .setScreenShareAv1OptIn(value: value),
              ),
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingScreenShareHevcOptInLabel,
                description: l10n.advancedSettingScreenShareOptInDescription,
                value: ref.watch(
                  voiceSettingsProvider.select(
                    (state) => state.screenShareHevcOptIn,
                  ),
                ),
                onChanged: (value) => ref
                    .read(voiceSettingsProvider.notifier)
                    .setScreenShareHevcOptIn(value: value),
              ),
            ],
          ),
          FluxerSettingsSection(
            sectionId: 'advanced-settings-voice',
            title: l10n.advancedSettingsCategoryVoice,
            children: [
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingNewDeviceAlertsLabel,
                description: l10n.advancedSettingNewDeviceAlertsDescription,
                value: !ref.watch(
                  voiceSettingsProvider.select(
                    (state) => state.suppressNewDeviceAlerts,
                  ),
                ),
                onChanged: (value) => ref
                    .read(voiceSettingsProvider.notifier)
                    .setSuppressNewDeviceAlerts(value: !value),
              ),
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingConnectionVolumeControlsLabel,
                description:
                    l10n.advancedSettingConnectionVolumeControlsDescription,
                value: ref.watch(
                  voiceSettingsProvider.select(
                    (state) => state.showConnectionVolumeControls,
                  ),
                ),
                onChanged: (value) => ref
                    .read(voiceSettingsProvider.notifier)
                    .setShowConnectionVolumeControls(value: value),
              ),
            ],
          ),
          FluxerSettingsSection(
            sectionId: 'advanced-settings-experimental',
            title: l10n.advancedSettingsCategoryExperimental,
            children: [
              FluxerSettingsSwitchItem(
                label: accountsSettingLabel(l10n),
                description: accountsSettingDescription(l10n),
                value: ref.watch(accountTabsEnabledProvider),
                onChanged: (bool value) => ref
                    .read(accountSessionsProvider)
                    ?.setTabsEnabled(enabled: value),
              ),
              if (!isPhoneScreen) ...<Widget>[
                if (ref.watch(accountTabsEnabledProvider))
                  const AccountBarIconsSetting(),
                const LocationTabsSetting(),
                if (ref.watch(locationTabsEnabledProvider))
                  const NewTabSetting(),
                const NavigationButtonsSetting(),
              ],
              InterfaceExtraSwitch(
                flag: InterfaceExtraFlag.hideBlockedMessages,
                label: l10n.advancedSettingHideBlockedMessagesLabel,
                description: l10n.advancedSettingHideBlockedMessagesDescription,
              ),
            ],
          ),
          FluxerSettingsSection(
            sectionId: 'advanced-settings-developer',
            title: l10n.advancedSettingsCategoryDeveloper,
            children: [
              FluxerSettingsSwitchItem(
                label: l10n.advancedSettingDeveloperModeLabel,
                description: l10n.advancedSettingDeveloperModeDescription,
                value: ref.watch(
                  userSettingsViewModelProvider.select(
                    (state) => state.developerMode,
                  ),
                ),
                onChanged: (value) => ref
                    .read(userSettingsViewModelProvider.notifier)
                    .setDeveloperMode(value: value),
              ),
            ],
          ),
          FluxerSettingsSection(
            sectionId: 'advanced-performance',
            title: l10n.advancedPerformanceReportingTitle,
            description: l10n.advancedCrashReportingSectionDescription,
            children: [
              FluxerSettingsSwitchItem(
                label: l10n.advancedPerformanceReportingLabel,
                description: l10n.advancedCrashReportingDescription,
                value: ref.watch(observabilityReportingProvider),
                enabled: observabilityReportingIsAvailable(
                  ref.watch(fluxerObservabilityProvider),
                ),
                onChanged: (bool value) => ref
                    .read(observabilityReportingProvider.notifier)
                    .setEnabled(value: value),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
