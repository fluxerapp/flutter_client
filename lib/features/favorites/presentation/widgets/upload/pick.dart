import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/upload_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_upload_source_sheet.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> pickFavoriteUploads(BuildContext context) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final FavoritesUploadNotifier uploads = _uploads(context);
  final FluxerUploadSource? source = await _pickSource(context);
  if (source == null) {
    return;
  }
  await uploads.pickAndUpload(l10n, source: source);
}

Future<void> pickFavoriteRestore(
  BuildContext context,
  FavoriteItem item,
) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final ProviderContainer container = ProviderScope.containerOf(
    context,
    listen: false,
  );
  final FavoritesUploadNotifier uploads = _uploads(context);
  final FluxerUploadSource? source = await _pickSource(context);
  if (source == null) {
    return;
  }
  final FavoriteRestoreOutcome? outcome = await uploads.pickAndRestore(
    l10n,
    item,
    source: source,
  );
  if (outcome?.hasFileAgain ?? false) {
    container.read(favoritesCopiesProvider.notifier).noteFileBack(item.id);
  }
}

FavoritesUploadNotifier _uploads(BuildContext context) =>
    ProviderScope.containerOf(
      context,
      listen: false,
    ).read(favoritesUploadProvider.notifier);

Future<FluxerUploadSource?> _pickSource(BuildContext context) async {
  if (defaultTargetPlatform == TargetPlatform.iOS ||
      defaultTargetPlatform == TargetPlatform.android) {
    return await showFluxerUploadSourceSheet(context);
  }
  return FluxerUploadSource.files;
}
