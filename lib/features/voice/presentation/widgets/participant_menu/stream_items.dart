import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/volume_items.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/stream_audio_provider.dart';
import 'package:fluxer_app/features/voice/utils/participant/menu_capabilities.dart';
import 'package:fluxer_app/features/voice/utils/participant/menu_target.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_actions.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_capability.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

List<Widget> buildVoiceStreamMenuItems(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required BuildContext hostContext,
  required WidgetRef hostRef,
  required VoidCallback close,
  required VoiceParticipantMenuTarget target,
  required VoiceParticipantMenuCapabilities capabilities,
}) {
  if (capabilities.isOwnScreenShare) {
    return <Widget>[
      FluxerMenuItem(
        label: l10n.voiceParticipantMenuStopStreaming,
        icon: PhosphorIconsFill.monitor,
        isDanger: true,
        onPressed: () {
          close();
          unawaited(
            ref
                .read(voiceSessionProvider.notifier)
                .toggleSelfStream(
                  screenShareNotificationText:
                      l10n.voiceScreenShareNotificationText,
                ),
          );
        },
      ),
      if (usesScreenShareSourcePicker)
        FluxerMenuItem(
          label: l10n.voiceScreenShareChangeStream,
          icon: PhosphorIconsFill.monitorPlay,
          onPressed: () {
            close();
            if (hostContext.mounted) {
              unawaited(changeScreenShareSource(hostContext, hostRef));
            }
          },
        ),
    ];
  }
  final String? streamKey = capabilities.streamKey;
  final VoiceScreenShareWatchTile watch = ref.read(
    voiceScreenShareWatchTileProvider.notifier,
  );
  return fluxerMenuGroups(<List<Widget>>[
    <Widget>[
      FluxerMenuItem(
        label: capabilities.isWatching
            ? l10n.voiceStopWatching
            : l10n.voiceWatchStream,
        icon: capabilities.isWatching
            ? PhosphorIconsFill.eyeSlash
            : PhosphorIconsFill.eye,
        onPressed: () {
          close();
          if (capabilities.isWatching) {
            watch.unwatch(target.tileId);
          } else {
            watch.watch(target.tileId);
          }
        },
      ),
    ],
    if (capabilities.showStreamControls && streamKey != null)
      <Widget>[
        FluxerMenuCheckboxItem(
          label: l10n.voiceControlMute,
          isChecked: capabilities.isStreamMuted,
          onPressed: () => unawaited(
            ref
                .read(voiceStreamAudioProvider.notifier)
                .setMuted(streamKey, muted: !capabilities.isStreamMuted),
          ),
        ),
        voiceVolumeSliderItem(
          label: l10n.voiceParticipantMenuStreamVolume,
          value: capabilities.streamVolumePercent,
          maxValue: capabilities.maxVolumePercent,
          commitOnEnd: true,
          onChanged: (int value) => unawaited(
            ref
                .read(voiceStreamAudioProvider.notifier)
                .setVolume(streamKey, value),
          ),
        ),
      ],
  ]);
}
