import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/shell/foldable/local_fold.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_mode.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_state.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/stream_view_provider.dart';
import 'package:fluxer_app/features/voice/providers/watched_stream_tile_id_provider.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_fullscreen.dart';
import 'package:fluxer_app/material_ui.dart';

StreamViewMode resolveStreamViewMode({
  required bool isWatching,
  required bool isOpen,
  required bool isFullscreen,
}) {
  if (!isWatching) {
    return StreamViewMode.call;
  }
  if (isFullscreen) {
    return StreamViewMode.full;
  }
  return isOpen ? StreamViewMode.beside : StreamViewMode.call;
}

StreamViewMode watchStreamViewMode(BuildContext context, WidgetRef ref) {
  final String? tileId = ref.watch(watchedStreamTileIdProvider);
  final (bool isOpen, bool hasEnded) = ref.watch(
    streamViewProvider.select(
      (StreamViewState s) => (s.isOpen, s.ended != null),
    ),
  );
  if (hasEnded) {
    return StreamViewMode.beside;
  }
  final VoiceScreenShareFullscreenPrefs prefs = ref.watch(
    voiceScreenShareFullscreenProvider,
  );
  final String? expandedTileId = prefs.expandedTileId;
  if (tileId == null || (expandedTileId != null && expandedTileId != tileId)) {
    return StreamViewMode.call;
  }
  final bool folded = LocalFold.postureOf(context).avoidsFloatingSurfaces;
  return resolveStreamViewMode(
    isWatching: true,
    isOpen: isOpen || (folded && prefs.userExpanded),
    isFullscreen:
        !folded &&
        resolveVoiceScreenShareExpanded(
          watchedTileIds: ref.watch(voiceScreenShareWatchTileProvider),
          landscape: isSidewaysPhone(context),
          prefs: prefs,
        ),
  );
}
