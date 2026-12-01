import 'package:fluxer_app/features/gifts/domain/claim_status.dart';
import 'package:fluxer_app/features/gifts/utils/gift_duration_text.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/export.dart';

const String kDeletedUserUsername = 'DeletedUser';

class GiftViewer {
  const GiftViewer({
    required this.userId,
    required this.hasPremium,
    required this.guildNames,
  });

  final String? userId;
  final bool hasPremium;
  final Map<String, String> guildNames;

  bool isMemberOf(String guildId) => guildNames.containsKey(guildId);
}

String? giftCommunityName(
  GiftClaimRulesResponse rules,
  Map<String, String> guildNames,
) {
  final GiftClaimGuildResponse? guild = rules.guild;
  if (guild == null) {
    return null;
  }
  return guildNames[guild.id] ?? guild.name;
}

bool giftRecipientGone(GiftClaimRulesResponse rules) {
  return rules.recipient?.username == kDeletedUserUsername;
}

List<String> giftRuleLines(
  FluxerLocalizations l10n,
  GiftClaimRulesResponse rules, {
  required bool includeAnyone,
  required Map<String, String> guildNames,
}) {
  final List<String> lines = <String>[];
  final UserPartialResponse? recipient = rules.recipient;
  final String? communityName = giftCommunityName(rules, guildNames);
  if (recipient != null) {
    lines.add(l10n.giftForUser(giftCreatorDisplayName(recipient)));
  } else if (communityName != null) {
    lines.add(l10n.giftForCommunityMembers(communityName));
  } else if (includeAnyone) {
    lines.add(l10n.giftForAnyone);
  }
  if (rules.nonPremiumOnly) {
    lines.add(l10n.giftOnlyWithoutPremium(kPremiumProductName));
  }
  return lines;
}

GiftClaimStatus giftClaimStatus(
  FluxerLocalizations l10n,
  GiftCodeResponse gift,
  GiftViewer viewer,
) {
  final String? viewerId = viewer.userId;
  if (viewerId != null && gift.createdBy?.id == viewerId) {
    return const GiftSentByViewer();
  }
  if (gift.expired) {
    return GiftClaimBlocked(
      reason: l10n.giftLinkExpiredMessage,
      short: l10n.giftLinkExpiredShort,
      expired: true,
    );
  }
  final GiftClaimRulesResponse rules = gift.rules;
  final UserPartialResponse? recipient = rules.recipient;
  if (recipient != null && recipient.id != viewerId) {
    return GiftClaimBlocked(
      reason: l10n.giftForSomeoneElse,
      short: l10n.giftForUser(giftCreatorDisplayName(recipient)),
      expired: false,
    );
  }
  final GiftClaimGuildResponse? guild = rules.guild;
  if (guild != null && !viewer.isMemberOf(guild.id)) {
    final String? name = guild.name;
    return GiftClaimBlocked(
      reason: name == null
          ? l10n.giftCommunityMembersOnlyUnknown
          : l10n.giftCommunityMembersOnly(name),
      short: name == null
          ? l10n.giftCommunityMembersOnlyUnknown
          : l10n.giftForCommunityMembers(name),
      expired: false,
    );
  }
  if (rules.nonPremiumOnly && viewer.hasPremium) {
    return GiftClaimBlocked(
      reason: l10n.giftNonPremiumOnlyMessage(kPremiumProductName),
      short: l10n.giftOnlyWithoutPremium(kPremiumProductName),
      expired: false,
    );
  }
  return const GiftClaimable();
}

String? giftLinkExpiryText(
  FluxerLocalizations l10n,
  DateTime? linkExpiresAt, {
  DateTime? now,
}) {
  if (linkExpiresAt == null) {
    return null;
  }
  final Duration remaining = linkExpiresAt.difference(now ?? DateTime.now());
  if (remaining <= Duration.zero) {
    return l10n.giftLinkExpiredShort;
  }
  if (remaining < const Duration(hours: 1)) {
    return l10n.giftLinkExpiresInMinutes(
      (remaining.inSeconds / Duration.secondsPerMinute).ceil(),
    );
  }
  if (remaining < const Duration(days: 1)) {
    return l10n.giftLinkExpiresInHours(
      (remaining.inMinutes / Duration.minutesPerHour).round(),
    );
  }
  return l10n.giftLinkExpiresInDays(
    (remaining.inHours / Duration.hoursPerDay).round(),
  );
}

bool giftIsReadyToSend(GiftCodeMetadataResponse gift) {
  return gift.state == GiftShareStateSchema.held ||
      gift.state == GiftShareStateSchema.expired;
}

List<List<GiftCodeMetadataResponse>> groupReadyGifts(
  List<GiftCodeMetadataResponse> gifts,
) {
  final List<GiftCodeMetadataResponse> ready =
      gifts.where(giftIsReadyToSend).toList()
        ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  final Map<String, List<GiftCodeMetadataResponse>> groups =
      <String, List<GiftCodeMetadataResponse>>{};
  for (final GiftCodeMetadataResponse gift in ready) {
    groups.putIfAbsent(giftDurationKey(gift), () => []).add(gift);
  }
  return groups.values.toList();
}
