import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/gifts/providers/viewer_provider.dart';
import 'package:fluxer_app/features/gifts/utils/link_export.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';
import 'package:fluxer_dart/export.dart';

Future<void> copyGiftLinks(
  BuildContext context,
  WidgetRef ref,
  List<GiftCodeMetadataResponse> gifts,
) {
  return copyToClipboard(
    context: context,
    value: giftLinksText(
      giftBaseUrl: ref.read(instanceGiftBaseUrlProvider),
      gifts: gifts,
    ),
  );
}

Future<void> saveGiftLinks(
  BuildContext context,
  WidgetRef ref,
  List<GiftCodeMetadataResponse> gifts,
) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String csv = giftLinksCsv(
    l10n: l10n,
    giftBaseUrl: ref.read(instanceGiftBaseUrlProvider),
    gifts: gifts,
    guildNames: ref.read(joinedGuildNamesProvider),
  );
  try {
    final Uri? saved = await FilePicker.saveFile(
      dialogTitle: l10n.giftInventoryDownloadLinks,
      fileName: giftLinksFileName(DateTime.now()),
      bytes: Uint8List.fromList(utf8.encode(csv)),
    );
    if (saved != null && context.mounted) {
      ref
          .read(toastProvider.notifier)
          .show(
            FluxerToast(
              message: l10n.giftInventoryLinksSaved,
              variant: FluxerToastVariant.success,
            ),
          );
    }
  } on PlatformException catch (error) {
    talker.warning('[Gifts] Saving gift links failed: $error');
  }
}
