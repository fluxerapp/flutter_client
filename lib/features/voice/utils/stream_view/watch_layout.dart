import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/mobile_keyboard_metrics_provider.dart';
import 'package:fluxer_app/features/shell/foldable/device_fold_posture.dart';
import 'package:fluxer_app/features/shell/foldable/local_fold.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_mode.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_panel.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_state.dart';
import 'package:fluxer_app/features/voice/providers/channel_text_chat_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stream_view_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/call_grid_stage_insets.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/layout.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/layout_resolver.dart';
import 'package:fluxer_app/material_ui.dart';

StreamViewLayout watchStreamViewLayout(
  BuildContext context,
  WidgetRef ref, {
  required Size size,
  required StreamViewMode mode,
  double aspect = 16 / 9,
}) {
  final String? channelId = ref.watch(
    voiceSessionProvider.select((VoiceSessionState s) => s.channelId),
  );
  final bool mirrored = Directionality.of(context) == TextDirection.rtl;
  final EdgeInsets viewPadding = unclaimedStreamInsets(
    padding: MediaQuery.paddingOf(context),
    viewPadding: MediaQuery.viewPaddingOf(context),
  );
  EdgeInsets insets = viewPadding;
  DeviceFoldPosture posture = LocalFold.postureOf(context);
  final Rect? hinge = posture.hingeBounds;
  if (mirrored) {
    insets = insets.copyWith(left: viewPadding.right, right: viewPadding.left);
    if (hinge != null) {
      posture = DeviceFoldPosture(
        kind: posture.kind,
        hingeBounds: Rect.fromLTRB(
          size.width - hinge.right,
          hinge.top,
          size.width - hinge.left,
          hinge.bottom,
        ),
      );
    }
  }
  final StreamViewPanel panel = ref.watch(
    streamViewProvider.select((StreamViewState s) => s.panel),
  );
  final StreamViewLayout layout = resolveStreamViewLayout(
    size: size,
    insets: insets,
    callBarExtent: voiceCallHandheldControlBottomReserve(context),
    mode: mode,
    panel: panel,
    keyboardHeight: panel == StreamViewPanel.chat
        ? _watchKeyboardHeight(ref)
        : 0,
    streamAspect: aspect,
    chatSupported:
        channelId != null &&
        (ref.watch(voiceChannelTextChatSupportedProvider(channelId)).value ??
            false),
    posture: posture,
  );
  return mirrored ? layout.mirrored(size.width) : layout;
}

EdgeInsets unclaimedStreamInsets({
  required EdgeInsets padding,
  required EdgeInsets viewPadding,
}) => viewPadding.copyWith(
  left: math.min(padding.left, viewPadding.left),
  right: math.min(padding.right, viewPadding.right),
);

double _watchKeyboardHeight(WidgetRef ref) {
  final bool panelOpen =
      ref.watch(expressionPanelProvider) || ref.watch(attachmentPanelProvider);
  return ref.watch(
    mobileKeyboardMetricsProvider.select(
      (MobileKeyboardMetricsState s) =>
          panelOpen || s.isKeyboardVisible ? s.resolveAnchorHeight() : 0,
    ),
  );
}
