import 'package:drift/drift.dart';

class UserPreferencesTable extends Table {
  TextColumn get userId => text()();
  TextColumn get theme => text().withDefault(const Constant('dark'))();
  BoolColumn get systemThemeChosenLocally =>
      boolean().withDefault(const Constant(false))();
  RealColumn get scaleFactor => real().withDefault(const Constant(1))();
  BoolColumn get plutoniumUpsellDismissed =>
      boolean().withDefault(const Constant(false))();
  TextColumn get emojiSkinTone => text().withDefault(const Constant(''))();
  IntColumn get chatFontSize => integer().withDefault(const Constant(16))();
  BoolColumn get syncAcrossDevices =>
      boolean().withDefault(const Constant(true))();
  TextColumn get channelTypingIndicatorMode =>
      text().withDefault(const Constant('avatars'))();
  BoolColumn get showSelectedChannelTypingIndicator =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get collapseDMs => boolean().withDefault(const Constant(false))();
  BoolColumn get showFadedUnreadOnMutedChannels =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showActiveNow => boolean().withDefault(const Constant(true))();
  BoolColumn get showFavorites => boolean().withDefault(const Constant(true))();
  BoolColumn get showNeko => boolean().withDefault(const Constant(false))();
  BoolColumn get hideKeyboardHints =>
      boolean().withDefault(const Constant(false))();
  RealColumn get messageGroupSpacing =>
      real().withDefault(const Constant(16))();
  RealColumn get compactMessageGroupSpacing =>
      real().withDefault(const Constant(0))();
  TextColumn get embedMediaDimensionSize =>
      text().withDefault(const Constant('small'))();
  TextColumn get attachmentMediaDimensionSize =>
      text().withDefault(const Constant('large'))();
  BoolColumn get autoSendKlipyGifs =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showDefaultEmojisInExpressionAutocomplete =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showCustomEmojisInExpressionAutocomplete =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showStickersInExpressionAutocomplete =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showMemesInExpressionAutocomplete =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get preserveEditDraft =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get sanitizeUrls => boolean().withDefault(const Constant(true))();
  BoolColumn get showMediaDeleteButton =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showMediaDownloadButton =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showMediaFavoriteButton =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showSuppressEmbedsButton =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get enableTextSelection =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get showVideoSeekPreviewThumbnails =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get voiceChannelJoinRequiresDoubleClick =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get confirmBeforeJoiningVoiceChannels =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get showGifIndicator =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showAttachmentExpiryIndicator =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showMessageActionBar =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showMessageActionBarQuickReactions =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showMessageActionBarShiftExpand =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showMessageActionBarOnlyMoreButton =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get showGifButton => boolean().withDefault(const Constant(true))();
  BoolColumn get showMemesButton =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showStickersButton =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showEmojiButton =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showMessageSendButton =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get scrollToBottomOnMessageSend =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get sequentialFileSend =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get skipMarkAllAsReadConfirmation =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get preuploadMessageAttachments =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get disableStreamPreviews =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get saveGifFavoritesAsSavedMedia =>
      boolean().withDefault(const Constant(false))();
  TextColumn get searchEnginesJson => text().withDefault(const Constant(''))();
  TextColumn get favoriteEmojiKeysJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get favoriteStickerKeysJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get collapsedEmojiPickerCategoriesJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get collapsedStickerPickerCategoriesJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get emojiUsageJson => text().withDefault(const Constant('{}'))();
  TextColumn get stickerUsageJson => text().withDefault(const Constant('{}'))();
  TextColumn get memeUsageJson => text().withDefault(const Constant('{}'))();
  TextColumn get emojiReactionUsageJson =>
      text().withDefault(const Constant('{}'))();
  TextColumn get pendingExpressionUsesJson =>
      text().withDefault(const Constant('{}'))();
  TextColumn get favoriteMemeIdsJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get collapsedMemePickerCategoriesJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get syncedPreferencesDirtyFieldsJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get matureContentAgreedChannelIdsJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get matureContentAgreedCategoryIdsJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get matureContentAgreedGuildIdsJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get voiceSettingsJson => text().withDefault(const Constant(''))();
  RealColumn get saturationFactor => real().withDefault(const Constant(1))();
  TextColumn get customThemeCss => text().withDefault(const Constant(''))();
  BoolColumn get syncThemeColorsFromThemeStudio =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get syncThemeColorsToThemeStudio =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get useSystemDynamicColors =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get screenReaderAnnounceNewMessages =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get announceCallJoinsAndLeaves =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get syncReducedMotionWithSystem =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get reducedMotionOverride =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get enableTtsCommand =>
      boolean().withDefault(const Constant(true))();
  RealColumn get ttsRate => real().withDefault(const Constant(1))();
  TextColumn get dmMessagePreviewMode =>
      text().withDefault(const Constant('none'))();
  BoolColumn get alwaysUnderlineLinks =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get showAltTextOnImages =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get dimStrikethroughText =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showTextareaFocusRing =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get escapeExitsKeyboardMode =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get showContextMenuShortcuts =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get stayInteractiveWhenUnfocused =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get confirmBeforeStartingCalls =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get mobileGifAutoplayOverridden =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get mobileAnimateEmojiOverridden =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get mobileStickerAnimationOverridden =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get mobileGifAutoplayValue =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get mobileAnimateEmojiValue =>
      boolean().withDefault(const Constant(true))();
  IntColumn get mobileStickerAnimationValue =>
      integer().withDefault(const Constant(1))();
  BoolColumn get keepAnimatedEmojiUnderReducedMotion =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get keepGifAutoPlayUnderReducedMotion =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get keepStickerAnimationUnderReducedMotion =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get mobileSplashZoomAnimation =>
      boolean().withDefault(const Constant(true))();
  TextColumn get hdrDisplayMode => text().withDefault(const Constant('full'))();
  TextColumn get defaultWebBrowser =>
      text().withDefault(const Constant('inApp'))();
  TextColumn get chatWallpaperJson => text().withDefault(const Constant(''))();

  @override
  String get tableName => 'user_preferences';

  @override
  Set<Column> get primaryKey => {userId};
}
