import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/features/gifts/presentation/sheets/purchase/sheet.dart';
import 'package:fluxer_app/features/gifts/presentation/sheets/send/sheet.dart';
import 'package:fluxer_app/features/gifts/services/link_service.dart';
import 'package:fluxer_app/features/gifts/utils/claim_rules.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

Future<void> openChatGift(
  BuildContext context,
  WidgetRef ref,
  String? channelId,
) async {
  List<GiftCodeMetadataResponse> gifts;
  try {
    gifts = await fetchUserGifts(ref.read(fluxerClientProvider));
  } on Object {
    gifts = const <GiftCodeMetadataResponse>[];
  }
  if (!context.mounted) {
    return;
  }
  if (gifts.any(giftIsReadyToSend)) {
    await showGiftSendSheet(context, channelId: channelId, showBuyMore: true);
    return;
  }
  await showGiftPurchaseSheet(context, chatChannelId: channelId);
}
