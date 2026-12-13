import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/favorites/providers/upload_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_upload_source_sheet.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> pickFavoriteUploads(BuildContext context) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final FavoritesUploadNotifier uploads = ProviderScope.containerOf(
    context,
    listen: false,
  ).read(favoritesUploadProvider.notifier);
  FluxerUploadSource source = FluxerUploadSource.files;
  if (defaultTargetPlatform == TargetPlatform.iOS ||
      defaultTargetPlatform == TargetPlatform.android) {
    final FluxerUploadSource? picked = await showFluxerUploadSourceSheet(
      context,
    );
    if (picked == null) {
      return;
    }
    source = picked;
  }
  await uploads.pickAndUpload(l10n, source: source);
}
