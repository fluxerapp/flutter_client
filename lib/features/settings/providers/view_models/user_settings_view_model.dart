import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/constants/media_proxy_sizes.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/permissions/cache_reset.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/premium/current_user_entitlements_provider.dart';
import 'package:fluxer_app/core/premium/user_entitlements.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/guilds/providers/permissions_provider.dart';
import 'package:fluxer_app/features/profile/domain/badge_variant_field.dart';
import 'package:fluxer_app/features/profile/domain/timezone_privacy_flags.dart';
import 'package:fluxer_app/features/profile/providers/own_badges_provider.dart';
import 'package:fluxer_app/features/profile/utils/badge_keys.dart';
import 'package:fluxer_app/features/profile/utils/timezone_catalog.dart';
import 'package:fluxer_app/features/settings/domain/guild_asset_mode.dart';
import 'package:fluxer_app/features/shell/providers/user/current_user_private_provider.dart';
import 'package:fluxer_app/shared/external_links/external_link_utils.dart'
    as external_link_utils;
import 'package:fluxer_app/shared/providers/user_profile.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_app/shared/utils/sdk_converters.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_update_payload.dart';
part 'user_settings_view_model.g.dart';

const int _kGuildProfileFlagAvatarUnset = 1 << 0;
const int _kGuildProfileFlagBannerUnset = 1 << 1;

class _ResetEdited {
  const _ResetEdited();
}

class UserSettingsViewState {
  static const _unset = Object();
  static const _resetEdited = _ResetEdited();

  final String userId;
  final String username;
  final String displayName;
  final String discriminator;
  final String? avatar;
  final int? avatarColor;
  final DateTime? memberSince;
  final String status;
  final bool messageDisplayCompact;
  final bool developerMode;
  final List<String> trustedDomains;
  final bool inlineEmbedMedia;
  final bool inlineAttachmentMedia;
  final bool renderEmbeds;
  final bool renderReactions;
  final RenderSpoilers renderSpoilers;
  final bool gifAutoPlay;
  final bool animateEmoji;
  final StickerAnimationOptions animateStickers;
  final bool defaultHideMutedChannels;

  final int publicFlags;

  final String? bio;
  final String? pronouns;
  final String? timezone;
  final int? timezonePrivacyFlags;
  final int? accentColor;
  final String? banner;
  final String? email;
  final bool verified;
  final bool isProfileLoaded;
  final bool usernameSignIn;
  final String? passwordLastChangedAt;
  final bool mfaEnabled;
  final List<String> requiredActions;
  final bool accountLimited;
  final List<int> authenticatorTypes;
  final bool premiumWillCancel;

  final int? premiumType;
  final List<String> traits;
  final bool premiumPerksDisabled;
  final String? premiumSince;
  final int? premiumLifetimeSequence;
  final bool premiumBadgeHidden;
  final bool premiumBadgeMasked;
  final bool premiumBadgeTimestampHidden;
  final bool premiumBadgeSequenceHidden;
  final String? operatorPassSince;
  final bool operatorPassBadgeHidden;
  final bool operatorPassBadgeTimestampHidden;
  final bool operatorPassBadgeCountHidden;
  final List<String> hiddenProfileBadges;
  final bool premiumDiscriminator;
  final String? premiumUntil;
  final String? premiumBillingCycle;

  final Object? _editedPremiumBadgeHidden;
  final Object? _editedPremiumBadgeMasked;
  final Object? _editedPremiumBadgeTimestampHidden;
  final Object? _editedPremiumBadgeSequenceHidden;
  final Object? _editedOperatorPassBadgeHidden;
  final Object? _editedOperatorPassBadgeTimestampHidden;
  final Object? _editedOperatorPassBadgeCountHidden;
  final Object? _editedHiddenProfileBadges;

  final Object? _editedDisplayName;
  final Object? _editedBio;
  final Object? _editedPronouns;
  final Object? _editedTimezone;
  final Object? _editedTimezonePrivacyFlags;
  final Object? _editedAccentColor;
  final String? editedAvatarBase64;
  final String? editedBannerBase64;
  final bool avatarCleared;
  final bool bannerCleared;

  final bool isSaving;
  final String? error;

  final String? selectedGuildId;
  final bool isLoadingGuildProfile;
  final String? guildNick;
  final String? guildBio;
  final String? guildPronouns;
  final int? guildAccentColor;
  final String? guildAvatar;
  final String? guildBanner;
  final int guildProfileFlags;
  final int guildPermissions;

  final Object? _editedNick;
  final Object? _editedGuildBio;
  final Object? _editedGuildPronouns;
  final Object? _editedGuildAccentColor;
  final String? editedGuildAvatarBase64;
  final String? editedGuildBannerBase64;
  final bool guildAvatarCleared;
  final bool guildBannerCleared;
  final GuildAssetMode guildAvatarMode;
  final GuildAssetMode guildBannerMode;
  final GuildAssetMode initialGuildAvatarMode;
  final GuildAssetMode initialGuildBannerMode;

  const UserSettingsViewState({
    required this.userId,
    required this.username,
    required this.displayName,
    required this.discriminator,
    required this.avatar,
    required this.avatarColor,
    required this.memberSince,
    required this.status,
    required this.messageDisplayCompact,
    required this.developerMode,
    required this.trustedDomains,
    this.inlineEmbedMedia = true,
    this.inlineAttachmentMedia = true,
    this.renderEmbeds = true,
    this.renderReactions = true,
    this.renderSpoilers = RenderSpoilers.onClick,
    this.gifAutoPlay = true,
    this.animateEmoji = true,
    this.animateStickers = StickerAnimationOptions.alwaysAnimate,
    this.defaultHideMutedChannels = false,
    this.publicFlags = 0,
    this.bio,
    this.pronouns,
    this.timezone,
    this.timezonePrivacyFlags,
    this.accentColor,
    this.banner,
    this.email,
    this.verified = false,
    this.isProfileLoaded = false,
    this.usernameSignIn = false,
    this.passwordLastChangedAt,
    this.mfaEnabled = false,
    this.requiredActions = const <String>[],
    this.accountLimited = false,
    this.authenticatorTypes = const [],
    this.premiumWillCancel = false,
    this.premiumType,
    this.traits = const <String>[],
    this.premiumPerksDisabled = false,
    this.premiumSince,
    this.premiumLifetimeSequence,
    this.premiumBadgeHidden = false,
    this.premiumBadgeMasked = false,
    this.premiumBadgeTimestampHidden = false,
    this.premiumBadgeSequenceHidden = false,
    this.operatorPassSince,
    this.operatorPassBadgeHidden = false,
    this.operatorPassBadgeTimestampHidden = false,
    this.operatorPassBadgeCountHidden = false,
    this.hiddenProfileBadges = const <String>[],
    this.premiumDiscriminator = false,
    this.premiumUntil,
    this.premiumBillingCycle,
    this._editedPremiumBadgeHidden = _unset,
    this._editedPremiumBadgeMasked = _unset,
    this._editedPremiumBadgeTimestampHidden = _unset,
    this._editedPremiumBadgeSequenceHidden = _unset,
    this._editedOperatorPassBadgeHidden = _unset,
    this._editedOperatorPassBadgeTimestampHidden = _unset,
    this._editedOperatorPassBadgeCountHidden = _unset,
    this._editedHiddenProfileBadges = _unset,
    this._editedDisplayName = _unset,
    this._editedBio = _unset,
    this._editedPronouns = _unset,
    this._editedTimezone = _unset,
    this._editedTimezonePrivacyFlags = _unset,
    this._editedAccentColor = _unset,
    this.editedAvatarBase64,
    this.editedBannerBase64,
    this.avatarCleared = false,
    this.bannerCleared = false,
    this.isSaving = false,
    this.error,
    this.selectedGuildId,
    this.isLoadingGuildProfile = false,
    this.guildNick,
    this.guildBio,
    this.guildPronouns,
    this.guildAccentColor,
    this.guildAvatar,
    this.guildBanner,
    this.guildProfileFlags = 0,
    this.guildPermissions = 0,
    this._editedNick = _unset,
    this._editedGuildBio = _unset,
    this._editedGuildPronouns = _unset,
    this._editedGuildAccentColor = _unset,
    this.editedGuildAvatarBase64,
    this.editedGuildBannerBase64,
    this.guildAvatarCleared = false,
    this.guildBannerCleared = false,
    this.guildAvatarMode = GuildAssetMode.inherit,
    this.guildBannerMode = GuildAssetMode.inherit,
    this.initialGuildAvatarMode = GuildAssetMode.inherit,
    this.initialGuildBannerMode = GuildAssetMode.inherit,
  });

  String? get editedDisplayName =>
      _editedDisplayName == _unset ? null : _editedDisplayName as String?;
  bool get isEditedDisplayNameSet => _editedDisplayName != _unset;

  String? get editedBio => _editedBio == _unset ? null : _editedBio as String?;
  bool get isEditedBioSet => _editedBio != _unset;

  String? get editedPronouns =>
      _editedPronouns == _unset ? null : _editedPronouns as String?;
  bool get isEditedPronounsSet => _editedPronouns != _unset;

  String? get editedTimezone =>
      _editedTimezone == _unset ? null : _editedTimezone as String?;
  bool get isEditedTimezoneSet => _editedTimezone != _unset;

  int? get editedTimezonePrivacyFlags => _editedTimezonePrivacyFlags == _unset
      ? null
      : _editedTimezonePrivacyFlags as int?;
  bool get isEditedTimezonePrivacyFlagsSet =>
      _editedTimezonePrivacyFlags != _unset;

  String? get effectiveTimezone =>
      isEditedTimezoneSet ? editedTimezone : timezone;

  int get resolvedTimezonePrivacyFlags =>
      timezonePrivacyFlags ?? ProfileTimezonePrivacyFlags.defaultFlags;

  int get effectiveTimezonePrivacyFlags => isEditedTimezonePrivacyFlagsSet
      ? (editedTimezonePrivacyFlags ?? ProfileTimezonePrivacyFlags.defaultFlags)
      : resolvedTimezonePrivacyFlags;

  int? get previewTimezoneOffset {
    if (isPerGuildProfile) {
      return null;
    }
    final String? tz = effectiveTimezone;
    if (tz == null || effectiveTimezonePrivacyFlags == 0) {
      return null;
    }
    return currentOffsetMinutesForTimezone(tz);
  }

  int? get editedAccentColor =>
      _editedAccentColor == _unset ? null : _editedAccentColor as int?;
  bool get isEditedAccentColorSet => _editedAccentColor != _unset;

  bool? get editedPremiumBadgeHidden => _editedPremiumBadgeHidden == _unset
      ? null
      : _editedPremiumBadgeHidden as bool?;
  bool get isEditedPremiumBadgeHiddenSet => _editedPremiumBadgeHidden != _unset;

  bool? get editedPremiumBadgeMasked => _editedPremiumBadgeMasked == _unset
      ? null
      : _editedPremiumBadgeMasked as bool?;
  bool get isEditedPremiumBadgeMaskedSet => _editedPremiumBadgeMasked != _unset;

  bool? get editedPremiumBadgeTimestampHidden =>
      _editedPremiumBadgeTimestampHidden == _unset
      ? null
      : _editedPremiumBadgeTimestampHidden as bool?;
  bool get isEditedPremiumBadgeTimestampHiddenSet =>
      _editedPremiumBadgeTimestampHidden != _unset;

  bool? get editedPremiumBadgeSequenceHidden =>
      _editedPremiumBadgeSequenceHidden == _unset
      ? null
      : _editedPremiumBadgeSequenceHidden as bool?;
  bool get isEditedPremiumBadgeSequenceHiddenSet =>
      _editedPremiumBadgeSequenceHidden != _unset;

  bool? get editedOperatorPassBadgeHidden =>
      _editedOperatorPassBadgeHidden == _unset
      ? null
      : _editedOperatorPassBadgeHidden as bool?;
  bool get isEditedOperatorPassBadgeHiddenSet =>
      _editedOperatorPassBadgeHidden != _unset;

  bool? get editedOperatorPassBadgeTimestampHidden =>
      _editedOperatorPassBadgeTimestampHidden == _unset
      ? null
      : _editedOperatorPassBadgeTimestampHidden as bool?;
  bool get isEditedOperatorPassBadgeTimestampHiddenSet =>
      _editedOperatorPassBadgeTimestampHidden != _unset;

  bool? get editedOperatorPassBadgeCountHidden =>
      _editedOperatorPassBadgeCountHidden == _unset
      ? null
      : _editedOperatorPassBadgeCountHidden as bool?;
  bool get isEditedOperatorPassBadgeCountHiddenSet =>
      _editedOperatorPassBadgeCountHidden != _unset;

  List<String>? get editedHiddenProfileBadges =>
      _editedHiddenProfileBadges == _unset
      ? null
      : List<String>.from(_editedHiddenProfileBadges! as List<String>);
  bool get isEditedHiddenProfileBadgesSet =>
      _editedHiddenProfileBadges != _unset;

  List<String> get effectiveHiddenProfileBadges =>
      editedHiddenProfileBadges ?? hiddenProfileBadges;

  bool get hasOperatorPassProfileBadge => operatorPassSince != null;

  bool get isPremium => computeIsEffectivelyPremium(
    premiumType: premiumType,
    traits: traits,
    premiumPerksDisabled: premiumPerksDisabled,
  );

  bool get hasLifetimePremium => premiumType == UserPremiumTypes.lifetime.json;

  bool get hasVerifiedEmail => email != null;

  bool get isClaimed => usernameSignIn
      ? passwordLastChangedAt != null || traits.contains('sso')
      : hasVerifiedEmail;

  bool get isKnownUnclaimed => isProfileLoaded && !isClaimed;

  bool get isVerified => usernameSignIn || verified;

  bool get needsKnownEmailVerification =>
      !usernameSignIn && isProfileLoaded && hasVerifiedEmail && !verified;

  bool get hasTotpMfa => authenticatorTypes.contains(0);

  bool get hasPasskeyMfa => authenticatorTypes.contains(2);

  bool get lacksMfa =>
      isProfileLoaded && !mfaEnabled && authenticatorTypes.isEmpty;

  bool get trustAllDomains =>
      external_link_utils.trustAllDomains(trustedDomains);

  int get trustedDomainsCount => trustAllDomains ? 0 : trustedDomains.length;

  bool get effectivePremiumBadgeHidden =>
      editedPremiumBadgeHidden ?? premiumBadgeHidden;

  bool get effectivePremiumBadgeMasked =>
      editedPremiumBadgeMasked ?? premiumBadgeMasked;

  bool get effectivePremiumBadgeTimestampHidden =>
      editedPremiumBadgeTimestampHidden ?? premiumBadgeTimestampHidden;

  bool get effectivePremiumBadgeSequenceHidden =>
      editedPremiumBadgeSequenceHidden ?? premiumBadgeSequenceHidden;

  bool get effectiveOperatorPassBadgeHidden =>
      editedOperatorPassBadgeHidden ?? operatorPassBadgeHidden;

  bool get effectiveOperatorPassBadgeTimestampHidden =>
      editedOperatorPassBadgeTimestampHidden ??
      operatorPassBadgeTimestampHidden;

  bool get effectiveOperatorPassBadgeCountHidden =>
      editedOperatorPassBadgeCountHidden ?? operatorPassBadgeCountHidden;

  bool get isPerGuildProfile => selectedGuildId != null;

  String? get editedNick =>
      _editedNick == _unset ? null : _editedNick as String?;
  bool get isEditedNickSet => _editedNick != _unset;

  String? get editedGuildBio =>
      _editedGuildBio == _unset ? null : _editedGuildBio as String?;
  bool get isEditedGuildBioSet => _editedGuildBio != _unset;

  String? get editedGuildPronouns =>
      _editedGuildPronouns == _unset ? null : _editedGuildPronouns as String?;
  bool get isEditedGuildPronounsSet => _editedGuildPronouns != _unset;

  int? get editedGuildAccentColor => _editedGuildAccentColor == _unset
      ? null
      : _editedGuildAccentColor as int?;
  bool get isEditedGuildAccentColorSet => _editedGuildAccentColor != _unset;

  bool get canChangeNickname =>
      hasPermission(guildPermissions, PermissionBits.changeNickname);

  String? get avatarUrl {
    return FluxerMediaUrl.userAvatar(userId: userId, hash: avatar);
  }

  String? get bannerUrl {
    return FluxerMediaUrl.userBanner(userId: userId, hash: banner);
  }

  String? get previewAvatarBase64 {
    if (!isPerGuildProfile) {
      return editedAvatarBase64;
    }
    return switch (guildAvatarMode) {
      GuildAssetMode.unset => null,
      GuildAssetMode.custom => editedGuildAvatarBase64,
      GuildAssetMode.inherit => editedAvatarBase64,
    };
  }

  String? get previewBannerBase64 {
    if (!isPerGuildProfile) {
      return editedBannerBase64;
    }
    return switch (guildBannerMode) {
      GuildAssetMode.unset => null,
      GuildAssetMode.custom => editedGuildBannerBase64,
      GuildAssetMode.inherit => editedBannerBase64,
    };
  }

  bool get previewAvatarCleared {
    if (!isPerGuildProfile) {
      return avatarCleared;
    }
    return switch (guildAvatarMode) {
      GuildAssetMode.unset => true,
      GuildAssetMode.custom =>
        !(editedGuildAvatarBase64 != null) && guildAvatarCleared,
      GuildAssetMode.inherit => avatarCleared,
    };
  }

  bool get previewBannerCleared {
    if (!isPerGuildProfile) {
      return bannerCleared;
    }
    return switch (guildBannerMode) {
      GuildAssetMode.unset => true,
      GuildAssetMode.custom =>
        !(editedGuildBannerBase64 != null) && guildBannerCleared,
      GuildAssetMode.inherit => bannerCleared,
    };
  }

  String? get previewAvatarUrl {
    if (!isPerGuildProfile) {
      return _previewUserAvatarUrl();
    }
    return switch (guildAvatarMode) {
      GuildAssetMode.unset => null,
      GuildAssetMode.custom => _previewGuildAvatarUrl(),
      GuildAssetMode.inherit => _previewUserAvatarUrl(),
    };
  }

  String? get previewBannerUrl {
    if (!isPerGuildProfile) {
      return _previewUserBannerUrl();
    }
    return switch (guildBannerMode) {
      GuildAssetMode.unset => null,
      GuildAssetMode.custom => _previewGuildBannerUrl(),
      GuildAssetMode.inherit => _previewUserBannerUrl(),
    };
  }

  String? _previewUserAvatarUrl() {
    return FluxerMediaUrl.userAvatar(
      userId: userId,
      hash: avatar,
      size: MediaProxySizes.avatarProfile,
      animated: true,
    );
  }

  String? _previewUserBannerUrl() {
    return FluxerMediaUrl.userBanner(
      userId: userId,
      hash: banner,
      animated: true,
    );
  }

  String? _previewGuildAvatarUrl() {
    if (editedGuildAvatarBase64 != null || guildAvatarCleared) {
      return null;
    }
    final String? guildId = selectedGuildId;
    final String? hash = guildAvatar;
    if (guildId == null || hash == null) {
      return null;
    }
    return FluxerMediaUrl.guildMemberMedia(
      guildId: guildId,
      userId: userId,
      type: GuildMemberMediaType.avatar,
      hash: hash,
      animated: true,
    );
  }

  String? _previewGuildBannerUrl() {
    if (editedGuildBannerBase64 != null || guildBannerCleared) {
      return null;
    }
    final String? guildId = selectedGuildId;
    final String? hash = guildBanner;
    if (guildId == null || hash == null) {
      return null;
    }
    return FluxerMediaUrl.guildMemberMedia(
      guildId: guildId,
      userId: userId,
      type: GuildMemberMediaType.banner,
      hash: hash,
      size: MediaProxySizes.profileBannerModal,
      animated: true,
    );
  }

  DateTime get resolvedMemberSince {
    final DateTime? stored = memberSince;
    if (stored != null) {
      return stored;
    }
    return dateTimeFromUserSnowflakeOrNull(userId) ??
        DateTime.fromMillisecondsSinceEpoch(kSnowflakeEpochMs, isUtc: true);
  }

  bool get isDirty {
    if (isPerGuildProfile) {
      return _isGuildDirty;
    }
    if (isEditedDisplayNameSet && editedDisplayName != displayName) {
      return true;
    }
    if (isEditedBioSet && editedBio != bio) {
      return true;
    }
    if (isEditedPronounsSet && editedPronouns != pronouns) {
      return true;
    }
    if (isEditedTimezoneSet && editedTimezone != timezone) {
      return true;
    }
    if (isEditedTimezonePrivacyFlagsSet &&
        editedTimezonePrivacyFlags != timezonePrivacyFlags) {
      return true;
    }
    if (isEditedAccentColorSet && editedAccentColor != accentColor) {
      return true;
    }
    if (editedAvatarBase64 != null || avatarCleared) {
      return true;
    }
    if (editedBannerBase64 != null || bannerCleared) {
      return true;
    }
    if (isEditedPremiumBadgeHiddenSet &&
        editedPremiumBadgeHidden != premiumBadgeHidden) {
      return true;
    }
    if (isEditedPremiumBadgeMaskedSet &&
        editedPremiumBadgeMasked != premiumBadgeMasked) {
      return true;
    }
    if (isEditedPremiumBadgeTimestampHiddenSet &&
        editedPremiumBadgeTimestampHidden != premiumBadgeTimestampHidden) {
      return true;
    }
    if (isEditedPremiumBadgeSequenceHiddenSet &&
        editedPremiumBadgeSequenceHidden != premiumBadgeSequenceHidden) {
      return true;
    }
    if (isEditedOperatorPassBadgeHiddenSet &&
        editedOperatorPassBadgeHidden != operatorPassBadgeHidden) {
      return true;
    }
    if (isEditedOperatorPassBadgeTimestampHiddenSet &&
        editedOperatorPassBadgeTimestampHidden !=
            operatorPassBadgeTimestampHidden) {
      return true;
    }
    if (isEditedOperatorPassBadgeCountHiddenSet &&
        editedOperatorPassBadgeCountHidden != operatorPassBadgeCountHidden) {
      return true;
    }
    if (isEditedHiddenProfileBadgesSet &&
        !profileBadgeKeyListsEqual(
          editedHiddenProfileBadges!,
          hiddenProfileBadges,
        )) {
      return true;
    }
    return false;
  }

  bool get _isGuildDirty {
    if (isEditedNickSet && editedNick != guildNick) {
      return true;
    }
    if (isEditedGuildBioSet && editedGuildBio != guildBio) {
      return true;
    }
    if (isEditedGuildPronounsSet && editedGuildPronouns != guildPronouns) {
      return true;
    }
    if (isEditedGuildAccentColorSet &&
        editedGuildAccentColor != guildAccentColor) {
      return true;
    }
    if (editedGuildAvatarBase64 != null || guildAvatarCleared) {
      return true;
    }
    if (editedGuildBannerBase64 != null || guildBannerCleared) {
      return true;
    }
    if (guildAvatarMode != initialGuildAvatarMode) {
      return true;
    }
    if (guildBannerMode != initialGuildBannerMode) {
      return true;
    }
    return false;
  }

  UserSettingsViewState copyWith({
    String? userId,
    String? username,
    String? displayName,
    String? discriminator,
    Object? avatar = _unset,
    Object? avatarColor = _unset,
    Object? memberSince = _unset,
    String? status,
    bool? messageDisplayCompact,
    bool? developerMode,
    List<String>? trustedDomains,
    bool? inlineEmbedMedia,
    bool? inlineAttachmentMedia,
    bool? renderEmbeds,
    bool? renderReactions,
    RenderSpoilers? renderSpoilers,
    bool? gifAutoPlay,
    bool? animateEmoji,
    StickerAnimationOptions? animateStickers,
    bool? defaultHideMutedChannels,
    int? publicFlags,
    Object? bio = _unset,
    Object? pronouns = _unset,
    Object? timezone = _unset,
    Object? timezonePrivacyFlags = _unset,
    Object? editedTimezone = _unset,
    Object? editedTimezonePrivacyFlags = _unset,
    Object? accentColor = _unset,
    Object? banner = _unset,
    Object? email = _unset,
    bool? verified,
    bool? isProfileLoaded,
    bool? usernameSignIn,
    Object? passwordLastChangedAt = _unset,
    bool? mfaEnabled,
    List<String>? requiredActions,
    bool? accountLimited,
    List<int>? authenticatorTypes,
    bool? premiumWillCancel,
    Object? premiumType = _unset,
    List<String>? traits,
    bool? premiumPerksDisabled,
    Object? premiumSince = _unset,
    Object? premiumLifetimeSequence = _unset,
    bool? premiumBadgeHidden,
    bool? premiumBadgeMasked,
    bool? premiumBadgeTimestampHidden,
    bool? premiumBadgeSequenceHidden,
    Object? operatorPassSince = _unset,
    bool? operatorPassBadgeHidden,
    bool? operatorPassBadgeTimestampHidden,
    bool? operatorPassBadgeCountHidden,
    List<String>? hiddenProfileBadges,
    bool? premiumDiscriminator,
    Object? premiumUntil = _unset,
    Object? premiumBillingCycle = _unset,
    Object? editedPremiumBadgeHidden = _unset,
    Object? editedPremiumBadgeMasked = _unset,
    Object? editedPremiumBadgeTimestampHidden = _unset,
    Object? editedPremiumBadgeSequenceHidden = _unset,
    Object? editedOperatorPassBadgeHidden = _unset,
    Object? editedOperatorPassBadgeTimestampHidden = _unset,
    Object? editedOperatorPassBadgeCountHidden = _unset,
    Object? editedHiddenProfileBadges = _unset,
    Object? editedDisplayName = _unset,
    Object? editedBio = _unset,
    Object? editedPronouns = _unset,
    Object? editedAccentColor = _unset,
    Object? editedAvatarBase64 = _unset,
    Object? editedBannerBase64 = _unset,
    bool? avatarCleared,
    bool? bannerCleared,
    bool? isSaving,
    Object? error = _unset,
    Object? selectedGuildId = _unset,
    bool? isLoadingGuildProfile,
    Object? guildNick = _unset,
    Object? guildBio = _unset,
    Object? guildPronouns = _unset,
    Object? guildAccentColor = _unset,
    Object? guildAvatar = _unset,
    Object? guildBanner = _unset,
    int? guildProfileFlags,
    int? guildPermissions,
    Object? editedNick = _unset,
    Object? editedGuildBio = _unset,
    Object? editedGuildPronouns = _unset,
    Object? editedGuildAccentColor = _unset,
    Object? editedGuildAvatarBase64 = _unset,
    Object? editedGuildBannerBase64 = _unset,
    bool? guildAvatarCleared,
    bool? guildBannerCleared,
    GuildAssetMode? guildAvatarMode,
    GuildAssetMode? guildBannerMode,
    GuildAssetMode? initialGuildAvatarMode,
    GuildAssetMode? initialGuildBannerMode,
  }) {
    return UserSettingsViewState(
      userId: userId ?? this.userId,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      discriminator: discriminator ?? this.discriminator,
      avatar: avatar == _unset ? this.avatar : avatar as String?,
      avatarColor: avatarColor == _unset
          ? this.avatarColor
          : avatarColor as int?,
      memberSince: memberSince == _unset
          ? this.memberSince
          : memberSince as DateTime?,
      status: status ?? this.status,
      messageDisplayCompact:
          messageDisplayCompact ?? this.messageDisplayCompact,
      developerMode: developerMode ?? this.developerMode,
      trustedDomains: trustedDomains ?? this.trustedDomains,
      inlineEmbedMedia: inlineEmbedMedia ?? this.inlineEmbedMedia,
      inlineAttachmentMedia:
          inlineAttachmentMedia ?? this.inlineAttachmentMedia,
      renderEmbeds: renderEmbeds ?? this.renderEmbeds,
      renderReactions: renderReactions ?? this.renderReactions,
      renderSpoilers: renderSpoilers ?? this.renderSpoilers,
      gifAutoPlay: gifAutoPlay ?? this.gifAutoPlay,
      animateEmoji: animateEmoji ?? this.animateEmoji,
      animateStickers: animateStickers ?? this.animateStickers,
      defaultHideMutedChannels:
          defaultHideMutedChannels ?? this.defaultHideMutedChannels,
      publicFlags: publicFlags ?? this.publicFlags,
      bio: bio == _unset ? this.bio : bio as String?,
      pronouns: pronouns == _unset ? this.pronouns : pronouns as String?,
      timezone: timezone == _unset ? this.timezone : timezone as String?,
      timezonePrivacyFlags: timezonePrivacyFlags == _unset
          ? this.timezonePrivacyFlags
          : timezonePrivacyFlags as int?,
      accentColor: accentColor == _unset
          ? this.accentColor
          : accentColor as int?,
      banner: banner == _unset ? this.banner : banner as String?,
      email: email == _unset ? this.email : email as String?,
      verified: verified ?? this.verified,
      isProfileLoaded: isProfileLoaded ?? this.isProfileLoaded,
      usernameSignIn: usernameSignIn ?? this.usernameSignIn,
      passwordLastChangedAt: passwordLastChangedAt == _unset
          ? this.passwordLastChangedAt
          : passwordLastChangedAt as String?,
      mfaEnabled: mfaEnabled ?? this.mfaEnabled,
      requiredActions: requiredActions ?? this.requiredActions,
      accountLimited: accountLimited ?? this.accountLimited,
      authenticatorTypes: authenticatorTypes ?? this.authenticatorTypes,
      premiumWillCancel: premiumWillCancel ?? this.premiumWillCancel,
      premiumType: premiumType == _unset
          ? this.premiumType
          : premiumType as int?,
      traits: traits ?? this.traits,
      premiumPerksDisabled: premiumPerksDisabled ?? this.premiumPerksDisabled,
      premiumSince: premiumSince == _unset
          ? this.premiumSince
          : premiumSince as String?,
      premiumLifetimeSequence: premiumLifetimeSequence == _unset
          ? this.premiumLifetimeSequence
          : premiumLifetimeSequence as int?,
      premiumBadgeHidden: premiumBadgeHidden ?? this.premiumBadgeHidden,
      premiumBadgeMasked: premiumBadgeMasked ?? this.premiumBadgeMasked,
      premiumBadgeTimestampHidden:
          premiumBadgeTimestampHidden ?? this.premiumBadgeTimestampHidden,
      premiumBadgeSequenceHidden:
          premiumBadgeSequenceHidden ?? this.premiumBadgeSequenceHidden,
      operatorPassSince: operatorPassSince == _unset
          ? this.operatorPassSince
          : operatorPassSince as String?,
      operatorPassBadgeHidden:
          operatorPassBadgeHidden ?? this.operatorPassBadgeHidden,
      operatorPassBadgeTimestampHidden:
          operatorPassBadgeTimestampHidden ??
          this.operatorPassBadgeTimestampHidden,
      operatorPassBadgeCountHidden:
          operatorPassBadgeCountHidden ?? this.operatorPassBadgeCountHidden,
      hiddenProfileBadges: hiddenProfileBadges ?? this.hiddenProfileBadges,
      premiumDiscriminator: premiumDiscriminator ?? this.premiumDiscriminator,
      premiumUntil: premiumUntil == _unset
          ? this.premiumUntil
          : premiumUntil as String?,
      premiumBillingCycle: premiumBillingCycle == _unset
          ? this.premiumBillingCycle
          : premiumBillingCycle as String?,
      editedPremiumBadgeHidden: editedPremiumBadgeHidden == _unset
          ? _editedPremiumBadgeHidden
          : editedPremiumBadgeHidden == _resetEdited
          ? _unset
          : editedPremiumBadgeHidden,
      editedPremiumBadgeMasked: editedPremiumBadgeMasked == _unset
          ? _editedPremiumBadgeMasked
          : editedPremiumBadgeMasked == _resetEdited
          ? _unset
          : editedPremiumBadgeMasked,
      editedPremiumBadgeTimestampHidden:
          editedPremiumBadgeTimestampHidden == _unset
          ? _editedPremiumBadgeTimestampHidden
          : editedPremiumBadgeTimestampHidden == _resetEdited
          ? _unset
          : editedPremiumBadgeTimestampHidden,
      editedPremiumBadgeSequenceHidden:
          editedPremiumBadgeSequenceHidden == _unset
          ? _editedPremiumBadgeSequenceHidden
          : editedPremiumBadgeSequenceHidden == _resetEdited
          ? _unset
          : editedPremiumBadgeSequenceHidden,
      editedOperatorPassBadgeHidden: editedOperatorPassBadgeHidden == _unset
          ? _editedOperatorPassBadgeHidden
          : editedOperatorPassBadgeHidden == _resetEdited
          ? _unset
          : editedOperatorPassBadgeHidden,
      editedOperatorPassBadgeTimestampHidden:
          editedOperatorPassBadgeTimestampHidden == _unset
          ? _editedOperatorPassBadgeTimestampHidden
          : editedOperatorPassBadgeTimestampHidden == _resetEdited
          ? _unset
          : editedOperatorPassBadgeTimestampHidden,
      editedOperatorPassBadgeCountHidden:
          editedOperatorPassBadgeCountHidden == _unset
          ? _editedOperatorPassBadgeCountHidden
          : editedOperatorPassBadgeCountHidden == _resetEdited
          ? _unset
          : editedOperatorPassBadgeCountHidden,
      editedHiddenProfileBadges: editedHiddenProfileBadges == _unset
          ? _editedHiddenProfileBadges
          : editedHiddenProfileBadges == _resetEdited
          ? _unset
          : editedHiddenProfileBadges,
      editedDisplayName: editedDisplayName == _unset
          ? _editedDisplayName
          : editedDisplayName == _resetEdited
          ? _unset
          : editedDisplayName,
      editedBio: editedBio == _unset
          ? _editedBio
          : editedBio == _resetEdited
          ? _unset
          : editedBio,
      editedPronouns: editedPronouns == _unset
          ? _editedPronouns
          : editedPronouns == _resetEdited
          ? _unset
          : editedPronouns,
      editedTimezone: editedTimezone == _unset
          ? _editedTimezone
          : editedTimezone == _resetEdited
          ? _unset
          : editedTimezone,
      editedTimezonePrivacyFlags: editedTimezonePrivacyFlags == _unset
          ? _editedTimezonePrivacyFlags
          : editedTimezonePrivacyFlags == _resetEdited
          ? _unset
          : editedTimezonePrivacyFlags,
      editedAccentColor: editedAccentColor == _unset
          ? _editedAccentColor
          : editedAccentColor == _resetEdited
          ? _unset
          : editedAccentColor,
      editedAvatarBase64: editedAvatarBase64 == _unset
          ? this.editedAvatarBase64
          : editedAvatarBase64 as String?,
      editedBannerBase64: editedBannerBase64 == _unset
          ? this.editedBannerBase64
          : editedBannerBase64 as String?,
      avatarCleared: avatarCleared ?? this.avatarCleared,
      bannerCleared: bannerCleared ?? this.bannerCleared,
      isSaving: isSaving ?? this.isSaving,
      error: error == _unset ? this.error : error as String?,
      selectedGuildId: selectedGuildId == _unset
          ? this.selectedGuildId
          : selectedGuildId as String?,
      isLoadingGuildProfile:
          isLoadingGuildProfile ?? this.isLoadingGuildProfile,
      guildNick: guildNick == _unset ? this.guildNick : guildNick as String?,
      guildBio: guildBio == _unset ? this.guildBio : guildBio as String?,
      guildPronouns: guildPronouns == _unset
          ? this.guildPronouns
          : guildPronouns as String?,
      guildAccentColor: guildAccentColor == _unset
          ? this.guildAccentColor
          : guildAccentColor as int?,
      guildAvatar: guildAvatar == _unset
          ? this.guildAvatar
          : guildAvatar as String?,
      guildBanner: guildBanner == _unset
          ? this.guildBanner
          : guildBanner as String?,
      guildProfileFlags: guildProfileFlags ?? this.guildProfileFlags,
      guildPermissions: guildPermissions ?? this.guildPermissions,
      editedNick: editedNick == _unset
          ? _editedNick
          : editedNick == _resetEdited
          ? _unset
          : editedNick,
      editedGuildBio: editedGuildBio == _unset
          ? _editedGuildBio
          : editedGuildBio == _resetEdited
          ? _unset
          : editedGuildBio,
      editedGuildPronouns: editedGuildPronouns == _unset
          ? _editedGuildPronouns
          : editedGuildPronouns == _resetEdited
          ? _unset
          : editedGuildPronouns,
      editedGuildAccentColor: editedGuildAccentColor == _unset
          ? _editedGuildAccentColor
          : editedGuildAccentColor == _resetEdited
          ? _unset
          : editedGuildAccentColor,
      editedGuildAvatarBase64: editedGuildAvatarBase64 == _unset
          ? this.editedGuildAvatarBase64
          : editedGuildAvatarBase64 as String?,
      editedGuildBannerBase64: editedGuildBannerBase64 == _unset
          ? this.editedGuildBannerBase64
          : editedGuildBannerBase64 as String?,
      guildAvatarCleared: guildAvatarCleared ?? this.guildAvatarCleared,
      guildBannerCleared: guildBannerCleared ?? this.guildBannerCleared,
      guildAvatarMode: guildAvatarMode ?? this.guildAvatarMode,
      guildBannerMode: guildBannerMode ?? this.guildBannerMode,
      initialGuildAvatarMode:
          initialGuildAvatarMode ?? this.initialGuildAvatarMode,
      initialGuildBannerMode:
          initialGuildBannerMode ?? this.initialGuildBannerMode,
    );
  }
}

typedef _WatchedUserFields = ({
  String username,
  String displayName,
  String discriminator,
  String? avatar,
  int? avatarColor,
  String? bio,
  String? pronouns,
  int? accentColor,
  String? banner,
  bool? premiumBadgeHidden,
  bool? premiumBadgeMasked,
  bool? premiumBadgeTimestampHidden,
  bool? premiumBadgeSequenceHidden,
  bool? operatorPassBadgeHidden,
  bool? operatorPassBadgeTimestampHidden,
  bool? operatorPassBadgeCountHidden,
  List<String> hiddenProfileBadges,
});

List<String> _decodeHiddenProfileBadgesJson(String? json) {
  if (json == null || json.isEmpty) {
    return const <String>[];
  }
  try {
    final Object? decoded = jsonDecode(json);
    if (decoded is! List) {
      return const <String>[];
    }
    return decoded.whereType<String>().toList(growable: false);
  } on Object {
    return const <String>[];
  }
}

_WatchedUserFields? _watchedUserFieldsFromUser(User? user) {
  if (user == null) {
    return null;
  }
  return (
    username: user.username,
    displayName: user.globalName ?? user.username,
    discriminator: user.discriminator,
    avatar: user.avatar,
    avatarColor: user.avatarColor,
    bio: user.bio,
    pronouns: user.pronouns,
    accentColor: user.accentColor,
    banner: user.banner,
    premiumBadgeHidden: user.premiumBadgeHidden,
    premiumBadgeMasked: user.premiumBadgeMasked,
    premiumBadgeTimestampHidden: user.premiumBadgeTimestampHidden,
    premiumBadgeSequenceHidden: user.premiumBadgeSequenceHidden,
    operatorPassBadgeHidden: user.operatorPassBadgeHidden,
    operatorPassBadgeTimestampHidden: user.operatorPassBadgeTimestampHidden,
    operatorPassBadgeCountHidden: user.operatorPassBadgeCountHidden,
    hiddenProfileBadges: _decodeHiddenProfileBadgesJson(
      user.hiddenProfileBadgesJson,
    ),
  );
}

bool _optionalBoolWouldChange(bool? incoming, bool current) =>
    incoming != null && incoming != current;

bool _watchedUserFieldsDifferFromState(
  UserSettingsViewState state,
  _WatchedUserFields fields,
) {
  if (state.username != fields.username) {
    return true;
  }
  if (state.displayName != fields.displayName) {
    return true;
  }
  if (state.discriminator != fields.discriminator) {
    return true;
  }
  if (state.avatar != fields.avatar) {
    return true;
  }
  if (state.avatarColor != fields.avatarColor) {
    return true;
  }
  if (state.bio != fields.bio) {
    return true;
  }
  if (state.pronouns != fields.pronouns) {
    return true;
  }
  if (state.accentColor != fields.accentColor) {
    return true;
  }
  if (state.banner != fields.banner) {
    return true;
  }
  if (_optionalBoolWouldChange(
    fields.premiumBadgeHidden,
    state.premiumBadgeHidden,
  )) {
    return true;
  }
  if (_optionalBoolWouldChange(
    fields.premiumBadgeMasked,
    state.premiumBadgeMasked,
  )) {
    return true;
  }
  if (_optionalBoolWouldChange(
    fields.premiumBadgeTimestampHidden,
    state.premiumBadgeTimestampHidden,
  )) {
    return true;
  }
  if (_optionalBoolWouldChange(
    fields.premiumBadgeSequenceHidden,
    state.premiumBadgeSequenceHidden,
  )) {
    return true;
  }
  if (_optionalBoolWouldChange(
    fields.operatorPassBadgeHidden,
    state.operatorPassBadgeHidden,
  )) {
    return true;
  }
  if (_optionalBoolWouldChange(
    fields.operatorPassBadgeTimestampHidden,
    state.operatorPassBadgeTimestampHidden,
  )) {
    return true;
  }
  if (_optionalBoolWouldChange(
    fields.operatorPassBadgeCountHidden,
    state.operatorPassBadgeCountHidden,
  )) {
    return true;
  }
  return !profileBadgeKeyListsEqual(
    state.hiddenProfileBadges,
    fields.hiddenProfileBadges,
  );
}

UserSettingsViewState _withWatchedUserFields(
  UserSettingsViewState state,
  _WatchedUserFields fields,
) {
  return state.copyWith(
    username: fields.username,
    displayName: fields.displayName,
    discriminator: fields.discriminator,
    avatar: fields.avatar,
    avatarColor: fields.avatarColor,
    bio: fields.bio,
    pronouns: fields.pronouns,
    accentColor: fields.accentColor,
    banner: fields.banner,
    premiumBadgeHidden: fields.premiumBadgeHidden,
    premiumBadgeMasked: fields.premiumBadgeMasked,
    premiumBadgeTimestampHidden: fields.premiumBadgeTimestampHidden,
    premiumBadgeSequenceHidden: fields.premiumBadgeSequenceHidden,
    operatorPassBadgeHidden: fields.operatorPassBadgeHidden,
    operatorPassBadgeTimestampHidden: fields.operatorPassBadgeTimestampHidden,
    operatorPassBadgeCountHidden: fields.operatorPassBadgeCountHidden,
    hiddenProfileBadges: fields.hiddenProfileBadges,
  );
}

@Riverpod(keepAlive: true)
class UserSettingsViewModel extends _$UserSettingsViewModel {
  @override
  UserSettingsViewState build() {
    final String? userId = accountUserIdOrNull(ref, watch: true);
    if (userId != null) {
      ref.listen<UserPrivateResponse?>(currentUserPrivateReadProvider(userId), (
        UserPrivateResponse? _,
        UserPrivateResponse? next,
      ) {
        if (next == null || next.id != state.userId) {
          return;
        }
        applyPrivateProfile(next);
      });
      _watchUser(userId);
      _watchSettings(userId);
    }
    ref.listen<AccountIdentityFlags>(accountIdentityProvider, (
      AccountIdentityFlags? previous,
      AccountIdentityFlags next,
    ) {
      if (previous?.usernameSignIn != next.usernameSignIn) {
        state = state.copyWith(usernameSignIn: next.usernameSignIn);
      }
    });
    return UserSettingsViewState(
      userId: userId ?? '',
      username: '',
      displayName: '',
      discriminator: '0',
      avatar: null,
      avatarColor: null,
      memberSince: null,
      status: 'offline',
      messageDisplayCompact: false,
      developerMode: false,
      trustedDomains: const [],
      usernameSignIn: ref.read(accountIdentityProvider).usernameSignIn,
    );
  }

  RenderSpoilers _parseRenderSpoilers(Object? value) {
    if (value is int) {
      final parsed = RenderSpoilers.fromJson(value);
      return parsed == RenderSpoilers.$unknown
          ? RenderSpoilers.onClick
          : parsed;
    }
    return RenderSpoilers.onClick;
  }

  StickerAnimationOptions _parseStickerAnimation(Object? value) {
    if (value is int) {
      final parsed = StickerAnimationOptions.fromJson(value);
      return parsed == StickerAnimationOptions.$unknown
          ? StickerAnimationOptions.alwaysAnimate
          : parsed;
    }
    return StickerAnimationOptions.alwaysAnimate;
  }

  void _watchUser(String userId) {
    final db = ref.read(fluxerDatabaseProvider);
    final subscription = db.userDao
        .watchUserById(userId)
        .map(_watchedUserFieldsFromUser)
        .distinct()
        .listen((fields) {
          if (fields == null ||
              !_watchedUserFieldsDifferFromState(state, fields)) {
            return;
          }
          state = _withWatchedUserFields(state, fields);
        });
    ref.onDispose(subscription.cancel);
  }

  void _watchSettings(String userId) {
    final db = ref.read(fluxerDatabaseProvider);
    final subscription = db.userSettingsDao
        .watchSettings(userId)
        .distinct(
          (UserSettingsTableData? a, UserSettingsTableData? b) =>
              a?.data == b?.data,
        )
        .listen((row) {
          if (row == null) {
            return;
          }
          final data = jsonDecode(row.data) as Map<String, dynamic>;
          final developerMode = data['developer_mode'] as bool? ?? false;
          final trustedDomains =
              (data['trusted_domains'] as List<dynamic>? ?? const [])
                  .whereType<String>()
                  .toList(growable: false);
          state = state.copyWith(
            developerMode: developerMode,
            trustedDomains: trustedDomains,
            inlineEmbedMedia: data['inline_embed_media'] as bool? ?? true,
            inlineAttachmentMedia:
                data['inline_attachment_media'] as bool? ?? true,
            renderEmbeds: data['render_embeds'] as bool? ?? true,
            renderReactions: data['render_reactions'] as bool? ?? true,
            renderSpoilers: _parseRenderSpoilers(data['render_spoilers']),
            gifAutoPlay: data['gif_auto_play'] as bool? ?? true,
            animateEmoji: data['animate_emoji'] as bool? ?? true,
            animateStickers: _parseStickerAnimation(data['animate_stickers']),
            defaultHideMutedChannels:
                data['default_hide_muted_channels'] as bool? ?? false,
            messageDisplayCompact:
                data['message_display_compact'] as bool? ?? false,
          );
        });
    ref.onDispose(subscription.cancel);
  }

  Future<void> loadProfile() async {
    try {
      final client = ref.read(fluxerClientProvider);
      final profile = await client.users.getCurrentUser();
      applyPrivateProfile(profile);
    } on Exception catch (e) {
      talker.error('Failed to load profile', e);
      if (!ref.mounted) {
        return;
      }
      state = state.copyWith(error: 'Failed to load profile');
    }
  }

  void applyStartupProfile(UserPrivateResponse profile) {
    if (profile.id != state.userId) {
      return;
    }
    applyPrivateProfile(profile);
  }

  void applyPrivateProfile(UserPrivateResponse profile) {
    if (!ref.mounted) {
      return;
    }
    final bool lacksMfaBefore = state.lacksMfa;
    final db = ref.read(fluxerDatabaseProvider);
    unawaited(
      db.userDao.upsertUserIfChanged(
        UsersCompanion(
          id: Value(profile.id),
          username: Value(profile.username),
          mentionFlags: Value(
            readMentionReplyFlags(
              mentionReplyFlags: profile.mentionReplyFlags,
              mentionFlags: profile.mentionFlags,
            ),
          ),
          bio: Value(profile.bio),
          pronouns: Value(profile.pronouns),
          accentColor: Value(profile.accentColor),
          banner: Value(profile.banner),
          premiumBadgeHidden: Value(profile.premiumBadgeHidden),
          premiumBadgeMasked: Value(profile.premiumBadgeMasked),
          premiumBadgeTimestampHidden: Value(
            profile.premiumBadgeTimestampHidden,
          ),
          premiumBadgeSequenceHidden: Value(profile.premiumBadgeSequenceHidden),
          operatorPassBadgeHidden: Value(profile.operatorPassBadgeHidden),
          operatorPassBadgeTimestampHidden: Value(
            profile.operatorPassBadgeTimestampHidden,
          ),
          operatorPassBadgeCountHidden: Value(
            profile.operatorPassBadgeCountHidden,
          ),
          hiddenProfileBadgesJson: Value(
            jsonEncode(profile.hiddenProfileBadges),
          ),
        ),
      ),
    );

    state = state.copyWith(
      publicFlags: profile.flags,
      bio: profile.bio,
      pronouns: profile.pronouns,
      timezone: profile.timezone,
      timezonePrivacyFlags: profile.timezonePrivacyFlags,
      accentColor: profile.accentColor,
      banner: profile.banner,
      email: profile.email,
      verified: profile.verified,
      passwordLastChangedAt: profile.passwordLastChangedAt,
      mfaEnabled: profile.mfaEnabled,
      requiredActions: List<String>.from(profile.requiredActions),
      accountLimited: profile.accountLimited ?? false,
      authenticatorTypes:
          profile.authenticatorTypes
              ?.map((t) => t.json)
              .whereType<int>()
              .toList(growable: false) ??
          const [],
      premiumWillCancel: profile.premiumWillCancel,
      premiumType: profile.premiumType?.json,
      traits: List<String>.from(profile.traits),
      premiumPerksDisabled: profile.premiumPerksDisabled,
      premiumSince: profile.premiumSince,
      premiumLifetimeSequence: profile.premiumLifetimeSequence,
      premiumBadgeHidden: profile.premiumBadgeHidden,
      premiumBadgeMasked: profile.premiumBadgeMasked,
      premiumBadgeTimestampHidden: profile.premiumBadgeTimestampHidden,
      premiumBadgeSequenceHidden: profile.premiumBadgeSequenceHidden,
      operatorPassSince: profile.operatorPassSince,
      operatorPassBadgeHidden: profile.operatorPassBadgeHidden ?? false,
      operatorPassBadgeTimestampHidden:
          profile.operatorPassBadgeTimestampHidden ?? false,
      operatorPassBadgeCountHidden:
          profile.operatorPassBadgeCountHidden ?? false,
      hiddenProfileBadges: List<String>.from(profile.hiddenProfileBadges),
      premiumDiscriminator: profile.premiumDiscriminator,
      premiumUntil: profile.premiumUntil,
      premiumBillingCycle: profile.premiumBillingCycle,
      isProfileLoaded: true,
    );
    ref
        .read(currentUserEntitlementsProvider(readAccountUserId(ref)).notifier)
        .applyUserProfile(profile);
    ref
        .read(currentUserPremiumTypeProvider(readAccountUserId(ref)).notifier)
        .set(profile.premiumType?.json ?? 0);
    if (state.lacksMfa != lacksMfaBefore) {
      clearAllPermissionCaches(ref);
      unawaited(
        ref
            .read(guildPermissionsProvider(readAccountUserId(ref)).notifier)
            .revalidate(),
      );
    }
  }

  void updateDisplayName(String value) {
    state = state.copyWith(editedDisplayName: value);
  }

  void updateBio(String value) {
    state = state.copyWith(editedBio: value);
  }

  void updatePronouns(String value) {
    state = state.copyWith(editedPronouns: value);
  }

  void updateTimezone(String? value) {
    final String? trimmed = value?.trim();
    final String? next = trimmed == null || trimmed.isEmpty ? null : trimmed;
    final bool wasUnset = state.effectiveTimezone == null;
    if (wasUnset && next != null) {
      state = state.copyWith(
        editedTimezone: next,
        editedTimezonePrivacyFlags: ProfileTimezonePrivacyFlags.defaultFlags,
      );
      return;
    }
    state = state.copyWith(editedTimezone: next);
  }

  void updateTimezonePrivacyFlags(int flags) {
    state = state.copyWith(editedTimezonePrivacyFlags: flags);
  }

  void updateAccentColor(int value) {
    state = state.copyWith(editedAccentColor: value);
  }

  void resetAccentColor() {
    state = state.copyWith(editedAccentColor: null);
  }

  void setPremiumBadgeTimestampHidden({required bool value}) {
    state = state.copyWith(editedPremiumBadgeTimestampHidden: value);
  }

  void setPremiumBadgeMasked({required bool value}) {
    state = state.copyWith(editedPremiumBadgeMasked: value);
    if (value) {
      state = state.copyWith(editedPremiumBadgeSequenceHidden: true);
    }
  }

  void setPremiumBadgeSequenceHidden({required bool value}) {
    state = state.copyWith(editedPremiumBadgeSequenceHidden: value);
  }

  void setOperatorPassBadgeTimestampHidden({required bool value}) {
    state = state.copyWith(editedOperatorPassBadgeTimestampHidden: value);
  }

  void setOperatorPassBadgeCountHidden({required bool value}) {
    state = state.copyWith(editedOperatorPassBadgeCountHidden: value);
  }

  void setProfileBadgeHidden({required String key, required bool hidden}) {
    if (!isProfileBadgeKey(key)) {
      return;
    }
    state = state.copyWith(
      editedHiddenProfileBadges: profileBadgeKeysWithHidden(
        current: state.effectiveHiddenProfileBadges,
        key: key,
        hidden: hidden,
      ),
    );
  }

  void setProfileBadgeVariant(
    ProfileBadgeVariantField field, {
    required bool value,
  }) {
    switch (field) {
      case ProfileBadgeVariantField.premiumBadgeTimestampHidden:
        setPremiumBadgeTimestampHidden(value: value);
      case ProfileBadgeVariantField.premiumBadgeMasked:
        setPremiumBadgeMasked(value: value);
      case ProfileBadgeVariantField.operatorPassBadgeTimestampHidden:
        setOperatorPassBadgeTimestampHidden(value: value);
      case ProfileBadgeVariantField.operatorPassBadgeCountHidden:
        setOperatorPassBadgeCountHidden(value: value);
    }
  }

  void setAvatar(String base64) {
    state = state.copyWith(editedAvatarBase64: base64, avatarCleared: false);
  }

  void clearAvatar() {
    state = state.copyWith(avatarCleared: true, editedAvatarBase64: null);
  }

  void setBanner(String base64) {
    state = state.copyWith(editedBannerBase64: base64, bannerCleared: false);
  }

  void clearBanner() {
    state = state.copyWith(bannerCleared: true, editedBannerBase64: null);
  }

  Future<void> selectGuild(String? guildId) async {
    if (!ref.mounted) {
      return;
    }
    if (guildId == null) {
      state = state.copyWith(
        selectedGuildId: null,
        isLoadingGuildProfile: false,
        guildNick: null,
        guildBio: null,
        guildPronouns: null,
        guildAccentColor: null,
        guildAvatar: null,
        guildBanner: null,
        guildProfileFlags: 0,
        guildPermissions: 0,
        guildAvatarMode: GuildAssetMode.inherit,
        guildBannerMode: GuildAssetMode.inherit,
        initialGuildAvatarMode: GuildAssetMode.inherit,
        initialGuildBannerMode: GuildAssetMode.inherit,
      );
      _resetGuildEdits();
      return;
    }

    state = state.copyWith(
      selectedGuildId: guildId,
      isLoadingGuildProfile: true,
    );
    _resetGuildEdits();

    try {
      final client = ref.read(fluxerClientProvider);
      final profile = await client.users.getUserProfile(
        targetId: state.userId,
        guildId: guildId,
      );

      final member = profile.guildMember;
      final guildProfile = profile.guildMemberProfile;

      final flags = member?.profileFlags ?? 0;

      GuildAssetMode avatarMode;
      if (flags & _kGuildProfileFlagAvatarUnset != 0) {
        avatarMode = GuildAssetMode.unset;
      } else if (member?.avatar != null) {
        avatarMode = GuildAssetMode.custom;
      } else {
        avatarMode = GuildAssetMode.inherit;
      }

      GuildAssetMode bannerMode;
      if (flags & _kGuildProfileFlagBannerUnset != 0) {
        bannerMode = GuildAssetMode.unset;
      } else if (guildProfile?.banner != null) {
        bannerMode = GuildAssetMode.custom;
      } else {
        bannerMode = GuildAssetMode.inherit;
      }

      final permissions = await ref
          .read(guildPermissionsProvider(readAccountUserId(ref)).notifier)
          .getPermissions(guildId);
      if (!ref.mounted) {
        return;
      }

      state = state.copyWith(
        isLoadingGuildProfile: false,
        guildNick: member?.nick,
        guildBio: guildProfile?.bio,
        guildPronouns: guildProfile?.pronouns,
        guildAccentColor: guildProfile?.accentColor,
        guildAvatar: member?.avatar,
        guildBanner: guildProfile?.banner,
        guildProfileFlags: flags,
        guildPermissions: permissions,
        guildAvatarMode: avatarMode,
        guildBannerMode: bannerMode,
        initialGuildAvatarMode: avatarMode,
        initialGuildBannerMode: bannerMode,
      );
    } on Exception catch (e) {
      talker.error('Failed to load guild profile', e);
      if (!ref.mounted) {
        return;
      }
      state = state.copyWith(
        isLoadingGuildProfile: false,
        error: 'Failed to load guild profile',
      );
    }
  }

  void updateNick(String value) {
    state = state.copyWith(editedNick: value);
  }

  void updateGuildBio(String value) {
    state = state.copyWith(editedGuildBio: value);
  }

  void updateGuildPronouns(String value) {
    state = state.copyWith(editedGuildPronouns: value);
  }

  void updateGuildAccentColor(int value) {
    state = state.copyWith(editedGuildAccentColor: value);
  }

  void resetGuildAccentColor() {
    state = state.copyWith(editedGuildAccentColor: null);
  }

  void setGuildAvatar(String base64) {
    state = state.copyWith(
      editedGuildAvatarBase64: base64,
      guildAvatarCleared: false,
      guildAvatarMode: GuildAssetMode.custom,
    );
  }

  void clearGuildAvatar() {
    state = state.copyWith(
      guildAvatarCleared: true,
      editedGuildAvatarBase64: null,
    );
  }

  void setGuildBanner(String base64) {
    state = state.copyWith(
      editedGuildBannerBase64: base64,
      guildBannerCleared: false,
      guildBannerMode: GuildAssetMode.custom,
    );
  }

  void clearGuildBanner() {
    state = state.copyWith(
      guildBannerCleared: true,
      editedGuildBannerBase64: null,
    );
  }

  void setGuildAvatarMode(GuildAssetMode mode) {
    if (mode != GuildAssetMode.custom) {
      state = state.copyWith(
        guildAvatarMode: mode,
        editedGuildAvatarBase64: null,
        guildAvatarCleared: mode == GuildAssetMode.unset,
      );
    } else {
      state = state.copyWith(guildAvatarMode: mode);
    }
  }

  void setGuildBannerMode(GuildAssetMode mode) {
    if (mode != GuildAssetMode.custom) {
      state = state.copyWith(
        guildBannerMode: mode,
        editedGuildBannerBase64: null,
        guildBannerCleared: mode == GuildAssetMode.unset,
      );
    } else {
      state = state.copyWith(guildBannerMode: mode);
    }
  }

  Future<void> saveGuildProfile() async {
    final guildId = state.selectedGuildId;
    if (guildId == null || !state._isGuildDirty) {
      return;
    }

    state = state.copyWith(isSaving: true, error: null);

    try {
      final s = state;

      var profileFlags = 0;
      if (s.guildAvatarMode == GuildAssetMode.unset) {
        profileFlags |= _kGuildProfileFlagAvatarUnset;
      }
      if (s.guildBannerMode == GuildAssetMode.unset) {
        profileFlags |= _kGuildProfileFlagBannerUnset;
      }

      final body = buildGuildMemberProfileUpdateRequest(
        s,
        profileFlags: profileFlags,
      );

      final client = ref.read(fluxerClientProvider);
      await client.guilds.updateCurrentGuildMember(
        guildId: guildId,
        body: body,
      );

      await selectGuild(guildId);
      await ref
          .read(fluxerDatabaseProvider)
          .memberDao
          .upsertMember(
            MembersCompanion.insert(
              userId: state.userId,
              guildId: guildId,
              serverAvatar: state.guildAvatarMode == GuildAssetMode.custom
                  ? Value(state.guildAvatar)
                  : const Value(null),
              profileFlags: Value(state.guildProfileFlags),
            ),
          );
      reset();
    } on Exception catch (e) {
      talker.error('Failed to save guild profile', e);
      if (!ref.mounted) {
        return;
      }
      state = state.copyWith(
        isSaving: false,
        error: 'Failed to save guild profile',
      );
      unawaited(showApiErrorFromRoot(ApiErrorAction.generic, e));
    }
  }

  void _resetGuildEdits() {
    state = state.copyWith(
      editedNick: UserSettingsViewState._resetEdited,
      editedGuildBio: UserSettingsViewState._resetEdited,
      editedGuildPronouns: UserSettingsViewState._resetEdited,
      editedGuildAccentColor: UserSettingsViewState._resetEdited,
      editedGuildAvatarBase64: null,
      editedGuildBannerBase64: null,
      guildAvatarCleared: false,
      guildBannerCleared: false,
    );
  }

  Future<void> save() async {
    if (state.isPerGuildProfile) {
      return await saveGuildProfile();
    }

    if (!state.isDirty) {
      return;
    }

    state = state.copyWith(isSaving: true, error: null);

    try {
      final s = state;
      final body = buildCurrentUserProfileUpdateRequest(s);

      final client = ref.read(fluxerClientProvider);
      await client.users.updateCurrentUser(body: body);

      await loadProfile();
      await ref.read(currentUserFullProfileProvider.notifier).refresh();
      if (!ref.mounted) {
        return;
      }
      ref
        ..invalidate(ownProfileBadgesSettingsPreviewProvider)
        ..invalidate(ownProfileBadgesPreviewProvider);
      reset();
    } on Exception catch (e) {
      talker.error('Failed to save profile', e);
      if (!ref.mounted) {
        return;
      }
      state = state.copyWith(isSaving: false, error: 'Failed to save profile');
      unawaited(showApiErrorFromRoot(ApiErrorAction.generic, e));
    }
  }

  void reset() {
    if (!ref.mounted) {
      return;
    }
    if (state.isPerGuildProfile) {
      _resetGuildEdits();
      state = state.copyWith(
        guildAvatarMode: state.initialGuildAvatarMode,
        guildBannerMode: state.initialGuildBannerMode,
        isSaving: false,
        error: null,
      );
      return;
    }

    state = state.copyWith(
      editedDisplayName: UserSettingsViewState._resetEdited,
      editedBio: UserSettingsViewState._resetEdited,
      editedPronouns: UserSettingsViewState._resetEdited,
      editedTimezone: UserSettingsViewState._resetEdited,
      editedTimezonePrivacyFlags: UserSettingsViewState._resetEdited,
      editedAccentColor: UserSettingsViewState._resetEdited,
      editedPremiumBadgeHidden: UserSettingsViewState._resetEdited,
      editedPremiumBadgeMasked: UserSettingsViewState._resetEdited,
      editedPremiumBadgeTimestampHidden: UserSettingsViewState._resetEdited,
      editedPremiumBadgeSequenceHidden: UserSettingsViewState._resetEdited,
      editedOperatorPassBadgeHidden: UserSettingsViewState._resetEdited,
      editedOperatorPassBadgeTimestampHidden:
          UserSettingsViewState._resetEdited,
      editedOperatorPassBadgeCountHidden: UserSettingsViewState._resetEdited,
      editedHiddenProfileBadges: UserSettingsViewState._resetEdited,
      editedAvatarBase64: null,
      editedBannerBase64: null,
      avatarCleared: false,
      bannerCleared: false,
      isSaving: false,
      error: null,
    );
  }

  Future<void> setMessageDisplayCompact({required bool value}) async {
    final bool previous = state.messageDisplayCompact;
    state = state.copyWith(messageDisplayCompact: value);
    try {
      final client = ref.read(fluxerClientProvider);
      await client.users.updateCurrentUserSettings(
        body: UserSettingsUpdateRequest(messageDisplayCompact: value),
      );
    } on Object catch (e, st) {
      if (ref.mounted) {
        state = state.copyWith(messageDisplayCompact: previous);
      }
      talker.error('Failed to update messageDisplayCompact', e, st);
      rethrow;
    }
  }

  bool isTrustedDomain(String hostname) {
    return external_link_utils.isTrustedDomain(
      hostname,
      trustedDomains: state.trustedDomains,
      currentHostname: Uri.base.host,
    );
  }

  Future<void> addTrustedDomain(String domain) async {
    if (state.trustAllDomains || domain.isEmpty) {
      return;
    }

    final current = [...state.trustedDomains];
    if (current.contains(domain)) {
      return;
    }

    await _updateTrustedDomains([...current, domain]);
  }

  Future<void> setTrustAllDomains({required bool trustAll}) async {
    await _updateTrustedDomains(trustAll ? const ['*'] : const []);
  }

  Future<void> _updateTrustedDomains(List<String> trustedDomains) async {
    final client = ref.read(fluxerClientProvider);
    await client.users.updateCurrentUserSettings(
      body: UserSettingsUpdateRequest(trustedDomains: trustedDomains),
    );
    if (!ref.mounted) {
      return;
    }
    state = state.copyWith(trustedDomains: trustedDomains);
  }

  Future<void> setInlineEmbedMedia({required bool value}) async {
    state = state.copyWith(inlineEmbedMedia: value);
    try {
      final client = ref.read(fluxerClientProvider);
      await client.users.updateCurrentUserSettings(
        body: UserSettingsUpdateRequest(inlineEmbedMedia: value),
      );
    } on Object catch (e, st) {
      if (ref.mounted) {
        state = state.copyWith(inlineEmbedMedia: !value);
      }
      talker.error('Failed to update inlineEmbedMedia', e, st);
      rethrow;
    }
  }

  Future<void> setInlineAttachmentMedia({required bool value}) async {
    state = state.copyWith(inlineAttachmentMedia: value);
    try {
      final client = ref.read(fluxerClientProvider);
      await client.users.updateCurrentUserSettings(
        body: UserSettingsUpdateRequest(inlineAttachmentMedia: value),
      );
    } on Object catch (e, st) {
      if (ref.mounted) {
        state = state.copyWith(inlineAttachmentMedia: !value);
      }
      talker.error('Failed to update inlineAttachmentMedia', e, st);
      rethrow;
    }
  }

  Future<void> setRenderEmbeds({required bool value}) async {
    state = state.copyWith(renderEmbeds: value);
    try {
      final client = ref.read(fluxerClientProvider);
      await client.users.updateCurrentUserSettings(
        body: UserSettingsUpdateRequest(renderEmbeds: value),
      );
    } on Object catch (e, st) {
      if (ref.mounted) {
        state = state.copyWith(renderEmbeds: !value);
      }
      talker.error('Failed to update renderEmbeds', e, st);
      rethrow;
    }
  }

  Future<void> setRenderReactions({required bool value}) async {
    state = state.copyWith(renderReactions: value);
    try {
      final client = ref.read(fluxerClientProvider);
      await client.users.updateCurrentUserSettings(
        body: UserSettingsUpdateRequest(renderReactions: value),
      );
    } on Object catch (e, st) {
      if (ref.mounted) {
        state = state.copyWith(renderReactions: !value);
      }
      talker.error('Failed to update renderReactions', e, st);
      rethrow;
    }
  }

  Future<void> setRenderSpoilers(RenderSpoilers value) async {
    final previous = state.renderSpoilers;
    state = state.copyWith(renderSpoilers: value);
    try {
      final client = ref.read(fluxerClientProvider);
      await client.users.updateCurrentUserSettings(
        body: UserSettingsUpdateRequest(
          renderSpoilers: RenderSpoilersInput.fromJson(value.json ?? 0),
        ),
      );
    } on Object catch (e, st) {
      if (ref.mounted) {
        state = state.copyWith(renderSpoilers: previous);
      }
      talker.error('Failed to update renderSpoilers', e, st);
      rethrow;
    }
  }

  Future<void> setGifAutoPlay({required bool value}) async {
    state = state.copyWith(gifAutoPlay: value);
    try {
      final client = ref.read(fluxerClientProvider);
      await client.users.updateCurrentUserSettings(
        body: UserSettingsUpdateRequest(gifAutoPlay: value),
      );
    } on Object catch (e, st) {
      if (ref.mounted) {
        state = state.copyWith(gifAutoPlay: !value);
      }
      talker.error('Failed to update gifAutoPlay', e, st);
      rethrow;
    }
  }

  Future<void> setAnimateEmoji({required bool value}) async {
    state = state.copyWith(animateEmoji: value);
    try {
      final client = ref.read(fluxerClientProvider);
      await client.users.updateCurrentUserSettings(
        body: UserSettingsUpdateRequest(animateEmoji: value),
      );
    } on Object catch (e, st) {
      if (ref.mounted) {
        state = state.copyWith(animateEmoji: !value);
      }
      talker.error('Failed to update animateEmoji', e, st);
      rethrow;
    }
  }

  Future<void> setAnimateStickers(StickerAnimationOptions value) async {
    final previous = state.animateStickers;
    state = state.copyWith(animateStickers: value);
    try {
      final client = ref.read(fluxerClientProvider);
      await client.users.updateCurrentUserSettings(
        body: UserSettingsUpdateRequest(
          animateStickers: StickerAnimationOptionsInput.fromJson(
            value.json ?? 0,
          ),
        ),
      );
    } on Object catch (e, st) {
      if (ref.mounted) {
        state = state.copyWith(animateStickers: previous);
      }
      talker.error('Failed to update animateStickers', e, st);
      rethrow;
    }
  }

  Future<void> setDefaultHideMutedChannels({required bool value}) async {
    state = state.copyWith(defaultHideMutedChannels: value);
    try {
      final client = ref.read(fluxerClientProvider);
      await client.users.updateCurrentUserSettings(
        body: UserSettingsUpdateRequest(defaultHideMutedChannels: value),
      );
    } on Object catch (e, st) {
      if (ref.mounted) {
        state = state.copyWith(defaultHideMutedChannels: !value);
      }
      talker.error('Failed to update defaultHideMutedChannels', e, st);
      rethrow;
    }
  }

  Future<void> setDeveloperMode({required bool value}) async {
    final previous = state.developerMode;
    state = state.copyWith(developerMode: value);
    try {
      final client = ref.read(fluxerClientProvider);
      await client.users.updateCurrentUserSettings(
        body: UserSettingsUpdateRequest(developerMode: value),
      );
    } on Object catch (e, st) {
      if (ref.mounted) {
        state = state.copyWith(developerMode: previous);
      }
      talker.error('Failed to update developerMode', e, st);
      rethrow;
    }
  }

  Future<void> applyDefaultHideMutedChannelsToExistingGuilds({
    required bool value,
  }) async {
    final db = ref.read(fluxerDatabaseProvider);
    final client = ref.read(fluxerClientProvider);
    final guilds = await db.guildDao.getServers();

    for (final guild in guilds) {
      final existing = await db.userGuildSettingsDao.getByGuildId(guild.id);
      final data = existing != null
          ? jsonDecode(existing.data) as Map<String, dynamic>
          : <String, dynamic>{};
      data['hide_muted_channels'] = value;

      await db.userGuildSettingsDao.upsert(
        UserGuildSettingsTableCompanion(
          guildId: Value(guild.id),
          data: Value(jsonEncode(data)),
        ),
      );

      unawaited(
        _updateGuildHideMutedChannels(
          client: client,
          guildId: guild.id,
          value: value,
        ),
      );
    }
  }

  Future<void> _updateGuildHideMutedChannels({
    required FluxerClient client,
    required String guildId,
    required bool value,
  }) async {
    try {
      await client.users.updateGuildSettingsForUser(
        guildId: guildId,
        body: UserGuildSettingsUpdateRequest(hideMutedChannels: value),
      );
    } on Object catch (e, st) {
      talker.error(
        'Failed to update hideMutedChannels for guild $guildId',
        e,
        st,
      );
    }
  }
}
