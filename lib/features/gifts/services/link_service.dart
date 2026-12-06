import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/gifts/utils/gift_redeem_errors.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_dart/export.dart';

const String kGiftLinksCapability = 'gift_links';

Future<List<GiftCodeMetadataResponse>> fetchUserGifts(FluxerClient client) {
  return client.users.listUserGifts(xFluxerCapabilities: kGiftLinksCapability);
}

Future<GiftCodeMetadataResponse> updateGiftClaimRules(
  FluxerClient client,
  String code, {
  required String? recipientUserId,
  required String? guildId,
  required bool nonPremiumOnly,
}) {
  return client.users.updateUserGiftClaimRules(
    code: code,
    body: UpdateGiftClaimRulesRequest(
      recipientUserId: JsonNullable<SnowflakeType>.of(recipientUserId),
      guildId: JsonNullable<SnowflakeType>.of(guildId),
      nonPremiumOnly: JsonNullable<bool>.of(nonPremiumOnly),
    ),
  );
}

Future<GiftCodeMetadataResponse> createGiftLink(
  FluxerClient client,
  String code,
  GiftLinkExpiresInSchema? expiresIn,
) {
  return client.users.createUserGiftLink(
    code: code,
    body: CreateGiftLinkRequest(
      expiresIn: JsonNullable<GiftLinkExpiresInSchema>.of(expiresIn),
    ),
  );
}

Future<GiftCodeMetadataResponse> stopGiftLink(
  FluxerClient client,
  String code,
) {
  return client.users.deleteUserGiftLink(code: code);
}

Future<CreateGiftLinksResponse> createGiftLinks(
  FluxerClient client, {
  required GiftCodeDurationTypeSchema durationType,
  required int durationQuantity,
  required int count,
  required String? guildId,
  required bool nonPremiumOnly,
  required GiftLinkExpiresInSchema? expiresIn,
  required String idempotencyKey,
}) {
  return client.users.createUserGiftLinks(
    body: CreateGiftLinksRequest(
      durationType: durationType,
      durationQuantity: durationQuantity,
      count: count,
      idempotencyKey: idempotencyKey,
      guildId: JsonNullable<SnowflakeType>.of(guildId),
      nonPremiumOnly: JsonNullable<bool>.of(nonPremiumOnly),
      expiresIn: JsonNullable<GiftLinkExpiresInSchema>.of(expiresIn),
    ),
  );
}

Future<T?> runGiftUpdate<T>(
  BuildContext context,
  WidgetRef ref,
  Future<T> Function(FluxerClient client) action,
) async {
  try {
    return await action(ref.read(fluxerClientProvider));
  } on Object catch (error) {
    talker.warning('[Gifts] Gift update failed: $error');
    if (context.mounted) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(context);
      await showErrorDialog(
        context,
        title: l10n.giftUpdateFailedTitle,
        body: giftUpdateFailureText(l10n, error),
      );
    }
    return null;
  }
}
