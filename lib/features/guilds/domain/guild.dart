import 'dart:convert';

import 'package:flutter/foundation.dart' show immutable, listEquals;
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_section.dart';

export 'package:fluxer_app/core/media/fluxer_media_cdn.dart'
    show fluxerMediaCdn;

@immutable
class Guild {
  final String id;
  final String name;
  final String? icon;
  final String? banner;
  final String? splash;
  final String? embedSplash;
  final int memberCount;
  final int onlineCount;
  final String? ownerId;
  final int position;
  final List<String> features;
  final List<String> badgeIds;
  final bool unavailable;
  final int disabledOperations;
  final int verificationLevel;
  final int mfaLevel;
  final bool nsfw;
  final int contentWarningLevel;
  final String? contentWarningText;
  final String? vanityUrlCode;
  final List<SelfAssignableRoleSection> selfAssignableRoleSections;

  const Guild({
    required this.id,
    required this.name,
    this.icon,
    this.banner,
    this.splash,
    this.embedSplash,
    this.memberCount = 0,
    this.onlineCount = 0,
    this.ownerId,
    this.position = 0,
    this.features = const [],
    this.badgeIds = const [],
    this.unavailable = false,
    this.disabledOperations = 0,
    this.verificationLevel = 0,
    this.mfaLevel = 0,
    this.nsfw = false,
    this.contentWarningLevel = 0,
    this.contentWarningText,
    this.vanityUrlCode,
    this.selfAssignableRoleSections = const <SelfAssignableRoleSection>[],
  });

  factory Guild.fromRow(db.Server row) {
    return Guild(
      id: row.id,
      name: row.name,
      icon: row.icon,
      banner: row.banner,
      splash: row.splash,
      embedSplash: row.embedSplash,
      memberCount: row.memberCount,
      onlineCount: row.onlineCount,
      ownerId: row.ownerId,
      position: row.position,
      features: (jsonDecode(row.featuresJson) as List<dynamic>).cast<String>(),
      badgeIds: (jsonDecode(row.badgeIdsJson) as List<dynamic>).cast<String>(),
      unavailable: row.unavailable,
      disabledOperations: row.disabledOperations,
      verificationLevel: row.verificationLevel,
      mfaLevel: row.mfaLevel,
      nsfw: row.nsfw,
      contentWarningLevel: row.contentWarningLevel,
      contentWarningText: row.contentWarningText,
      vanityUrlCode: row.vanityUrlCode,
      selfAssignableRoleSections: decodeSelfAssignableRoleSections(
        row.selfAssignableRoleSectionsJson,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Guild &&
            other.id == id &&
            other.name == name &&
            other.icon == icon &&
            other.banner == banner &&
            other.splash == splash &&
            other.embedSplash == embedSplash &&
            other.memberCount == memberCount &&
            other.onlineCount == onlineCount &&
            other.ownerId == ownerId &&
            other.position == position &&
            listEquals(other.features, features) &&
            listEquals(other.badgeIds, badgeIds) &&
            other.unavailable == unavailable &&
            other.disabledOperations == disabledOperations &&
            other.verificationLevel == verificationLevel &&
            other.mfaLevel == mfaLevel &&
            other.nsfw == nsfw &&
            other.contentWarningLevel == contentWarningLevel &&
            other.contentWarningText == contentWarningText &&
            other.vanityUrlCode == vanityUrlCode &&
            listEquals(
              other.selfAssignableRoleSections,
              selfAssignableRoleSections,
            );
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
    id,
    name,
    icon,
    banner,
    splash,
    embedSplash,
    memberCount,
    onlineCount,
    ownerId,
    position,
    Object.hashAll(features),
    Object.hashAll(badgeIds),
    unavailable,
    disabledOperations,
    verificationLevel,
    mfaLevel,
    nsfw,
    contentWarningLevel,
    contentWarningText,
    vanityUrlCode,
    Object.hashAll(selfAssignableRoleSections),
  ]);

  bool get isVerified => features.contains('VERIFIED');
  bool get isPartnered => features.contains('PARTNERED');
  bool get isDiscoverable => features.contains('DISCOVERABLE');
  bool get hasVoiceE2ee => features.contains('VOICE_E2EE');
  bool get isStaffOnlyAccessible =>
      features.contains('UNAVAILABLE_FOR_EVERYONE_BUT_STAFF');
  bool get isUnavailable => unavailable || isStaffOnlyAccessible;

  bool get isSendDisabled => (disabledOperations & (1 << 4)) != 0;

  bool get isMemberListUpdatesDisabled => (disabledOperations & (1 << 6)) != 0;

  bool get hasAnimatedIcon => icon?.startsWith('a_') ?? false;
  bool get hasAnimatedBanner => banner?.startsWith('a_') ?? false;

  String? get iconUrl {
    return FluxerMediaUrl.guildIcon(guildId: id, hash: icon);
  }

  String? get animatedIconUrl {
    if (!hasAnimatedIcon) {
      return null;
    }
    return FluxerMediaUrl.guildIcon(guildId: id, hash: icon, animated: true);
  }

  String? get bannerUrl {
    return FluxerMediaUrl.guildBanner(
      guildId: id,
      hash: banner,
      animated: hasAnimatedBanner,
    );
  }

  String? get splashUrl {
    return FluxerMediaUrl.guildSplash(guildId: id, hash: splash);
  }

  String? get embedSplashUrl {
    return FluxerMediaUrl.guildEmbedSplash(guildId: id, hash: embedSplash);
  }
}
