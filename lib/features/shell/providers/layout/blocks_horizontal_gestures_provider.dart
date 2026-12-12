import 'package:fluxer_app/features/chat/providers/channel/details_drawer_provider.dart';
import 'package:fluxer_app/features/shell/providers/layout/manual_gesture_block_provider.dart';
import 'package:fluxer_app/features/shell/providers/layout/popup_overlay_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'blocks_horizontal_gestures_provider.g.dart';

@Riverpod(keepAlive: true)
bool shellBlocksHorizontalGestures(Ref ref) {
  return ref.watch(shellHasPopupOverlayProvider) ||
      ref.watch(shellManualGestureBlockProvider) ||
      ref.watch(channelDetailsDrawerIsOpenProvider);
}
