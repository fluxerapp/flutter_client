import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/active_share_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/stream_settings_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/open_item.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_actions.dart';
import 'package:fluxer_app/material_ui.dart';

void showConnectionShareMenu(
  BuildContext anchor,
  WidgetRef ref, {
  required bool isSharing,
}) {
  void openSettings() => unawaited(openVoiceVideoSettings(anchor, ref));
  unawaited(
    showVoiceHudMenu(
      anchor,
      ref,
      builder: (VoidCallback close) => isSharing
          ? VoiceActiveShareMenu(
              onClose: close,
              onStop: () => unawaited(stopScreenShare(anchor, ref)),
              onChangeSource: () =>
                  unawaited(changeScreenShareSource(anchor, ref)),
              onOpenSettings: openSettings,
            )
          : VoiceStreamSettingsMenu(
              onClose: close,
              onOpenSettings: openSettings,
            ),
    ),
  );
}
