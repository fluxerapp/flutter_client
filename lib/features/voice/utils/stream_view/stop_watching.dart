import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

void stopWatchingStream(
  WidgetRef ref,
  FluxerLocalizations l10n, {
  required String tileId,
  required String name,
}) {
  final VoiceScreenShareWatchTile watched = ref.read(
    voiceScreenShareWatchTileProvider.notifier,
  )..unwatch(tileId);
  ref
      .read(toastProvider.notifier)
      .show(
        FluxerToast(
          message: l10n.voiceStreamStoppedWatching(name),
          action: FluxerToastAction(
            label: l10n.favoriteItemsUndo,
            onPressed: () => watched.setActiveTileId(tileId),
          ),
        ),
      );
}
