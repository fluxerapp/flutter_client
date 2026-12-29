abstract final class GuildFeatures {
  static const String animatedIcon = 'ANIMATED_ICON';
  static const String animatedBanner = 'ANIMATED_BANNER';
  static const String banner = 'BANNER';
  static const String detachedBanner = 'DETACHED_BANNER';
  static const String inviteSplash = 'INVITE_SPLASH';
  static const String vanityUrl = 'VANITY_URL';
  static const String textChannelFlexibleNames = 'TEXT_CHANNEL_FLEXIBLE_NAMES';
  static const String hideOwnerCrown = 'HIDE_OWNER_CROWN';
  static const String invitesDisabled = 'INVITES_DISABLED';
  static const String raidDetected = 'RAID_DETECTED';
  static const String unlimitedEmoji = 'UNLIMITED_EMOJI';
  static const String unlimitedStickers = 'UNLIMITED_STICKERS';
  static const String cloneEmojiDisabled = 'CLONE_EMOJI_DISABLED';
  static const String cloneStickerDisabled = 'CLONE_STICKER_DISABLED';
  static const String expressionPurgeAllowed = 'EXPRESSION_PURGE_ALLOWED';
  static const String memberDmsDisabled = 'MEMBER_DMS_DISABLED';
  static const String stageChannels = 'STAGE_CHANNELS';
  static const String stageChannelsDisabled = 'STAGE_CHANNELS_DISABLED';
  static const String polls = 'POLLS';
  static const String fluxerVoice = 'FLUXER_VOICE';
  static const String moreSoundboard = 'MORE_SOUNDBOARD';
  static const String selfAssignableRoles = 'SELF_ASSIGNABLE_ROLES';
  static const String selfAssignableRolesEnabled =
      'SELF_ASSIGNABLE_ROLES_ENABLED';
}

bool isCloneEmojiAllowed(List<String> features) {
  return !hasGuildFeature(features, GuildFeatures.cloneEmojiDisabled);
}

bool isCloneStickerAllowed(List<String> features) {
  return !hasGuildFeature(features, GuildFeatures.cloneStickerDisabled);
}

bool hasGuildFeature(List<String> features, String feature) {
  return features.contains(feature);
}

bool shouldShowOwnerCrown({
  required bool isOwner,
  required List<String> features,
}) {
  return isOwner && !hasGuildFeature(features, GuildFeatures.hideOwnerCrown);
}

List<String> setGuildFeatureEnabled({
  required List<String> features,
  required String feature,
  required bool enabled,
}) {
  final List<String> next = List<String>.from(features);
  if (enabled) {
    if (!next.contains(feature)) {
      next.add(feature);
    }
  } else {
    next.remove(feature);
  }
  return next;
}

bool areGuildFeaturesEqual(List<String> left, List<String> right) {
  if (left.length != right.length) {
    return false;
  }
  final Set<String> leftSet = left.toSet();
  return right.every(leftSet.contains);
}

List<String>? buildGuildFeaturesUpdate({
  required List<String> original,
  required List<String> updated,
}) {
  if (areGuildFeaturesEqual(original, updated)) {
    return null;
  }
  return updated;
}
