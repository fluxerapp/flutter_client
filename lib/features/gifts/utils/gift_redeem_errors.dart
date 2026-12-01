import 'package:dio/dio.dart';
import 'package:fluxer_app/core/api/dio_error_message.dart';
import 'package:fluxer_app/features/gifts/utils/claim_rules.dart';
import 'package:fluxer_app/features/gifts/utils/gift_duration_text.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/export.dart';

enum GiftRedeemFailure {
  invalid,
  alreadyRedeemed,
  notFound,
  visionaryCannotRedeem,
  linkExpired,
  recipientOnly,
  communityMembersOnly,
  nonPremiumOnly,
  generic,
}

GiftRedeemFailure giftRedeemFailureFromDio(DioException error) {
  final String? code = apiErrorCodeFromDioException(error);
  return switch (code) {
    'CANNOT_REDEEM_PLUTONIUM_WITH_VISIONARY' =>
      GiftRedeemFailure.visionaryCannotRedeem,
    'UNKNOWN_GIFT_CODE' => GiftRedeemFailure.invalid,
    'GIFT_CODE_ALREADY_REDEEMED' => GiftRedeemFailure.alreadyRedeemed,
    'GIFT_LINK_EXPIRED' => GiftRedeemFailure.linkExpired,
    'GIFT_CODE_RECIPIENT_ONLY' => GiftRedeemFailure.recipientOnly,
    'GIFT_CODE_COMMUNITY_MEMBERS_ONLY' =>
      GiftRedeemFailure.communityMembersOnly,
    'GIFT_CODE_NON_PREMIUM_ONLY' => GiftRedeemFailure.nonPremiumOnly,
    _ when error.response?.statusCode == 404 => GiftRedeemFailure.notFound,
    _ => GiftRedeemFailure.generic,
  };
}

String? giftClaimFailureText(
  FluxerLocalizations l10n,
  GiftRedeemFailure failure, {
  GiftCodeResponse? gift,
  Map<String, String> guildNames = const <String, String>{},
}) {
  switch (failure) {
    case GiftRedeemFailure.linkExpired:
      return l10n.giftLinkExpiredMessage;
    case GiftRedeemFailure.recipientOnly:
      return l10n.giftForSomeoneElse;
    case GiftRedeemFailure.communityMembersOnly:
      final String? name = gift == null
          ? null
          : giftCommunityName(gift.rules, guildNames);
      return name == null
          ? l10n.giftCommunityMembersOnlyUnknown
          : l10n.giftCommunityMembersOnly(name);
    case GiftRedeemFailure.nonPremiumOnly:
      return l10n.giftNonPremiumOnlyMessage(kPremiumProductName);
    case GiftRedeemFailure.invalid:
    case GiftRedeemFailure.alreadyRedeemed:
    case GiftRedeemFailure.notFound:
    case GiftRedeemFailure.visionaryCannotRedeem:
    case GiftRedeemFailure.generic:
      return null;
  }
}

String giftUpdateFailureText(FluxerLocalizations l10n, Object error) {
  final String? code = error is DioException
      ? apiErrorCodeFromDioException(error)
      : null;
  return switch (code) {
    'STRIPE_GIFT_REDEMPTION_IN_PROGRESS' => l10n.giftBusy,
    'GIFT_CODE_ALREADY_REDEEMED' => l10n.giftRedeemAlreadyRedeemedMessage,
    'UNKNOWN_GIFT_CODE' => l10n.giftRedeemNotFoundMessage,
    _ => l10n.giftUpdateFailedMessage,
  };
}
