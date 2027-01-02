import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/ui/voice/control_pill.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/stream_volume.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/stop_watching.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_dart/gateway.dart';

class VoicePipStreamControls extends ConsumerWidget {
  const VoicePipStreamControls({required this.tileId, super.key});

  final String tileId;

  static const double kHeight = 56;
  static const double _kGap = 6;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? identity = parseVoiceParticipantTileId(tileId)?.identity;
    final VoiceState? stream = identity == null
        ? null
        : ref.watch(voiceStateForConnectionProvider(identity));
    if (stream == null) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? streamKey = buildViewerStreamKey(
      voice: stream,
      isScreenShareTile: true,
    );
    final bool micMuted = ref.watch(
      localVoiceStateProvider.select((state) => state.selfMute),
    );
    final String name =
        watchGuildScopedUserDisplay(
          ref: ref,
          userId: stream.userId,
          guildId: stream.guildId,
          currentUserId: ref.watch(currentUserIdProvider),
        )?.displayName ??
        stream.userId;
    return Padding(
      padding: const EdgeInsets.only(top: _kGap),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: VoiceControlPill(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              VoiceControlPillButton(
                icon: micMuted
                    ? PhosphorIconsFill.microphoneSlash
                    : PhosphorIconsFill.microphone,
                label: micMuted
                    ? l10n.voiceControlUnmute
                    : l10n.voiceControlMute,
                semanticLabel: l10n.voiceControlMute,
                toggled: micMuted,
                danger: micMuted,
                onPressed: () => unawaited(
                  ref.read(voiceSessionProvider.notifier).toggleSelfMute(),
                ),
              ),
              if (streamKey != null) _StreamSoundButton(streamKey: streamKey),
              VoiceControlPillButton(
                icon: PhosphorIconsFill.eyeSlash,
                label: l10n.voiceStopWatching,
                onPressed: () =>
                    stopWatchingStream(ref, l10n, tileId: tileId, name: name),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StreamSoundButton extends ConsumerWidget {
  const _StreamSoundButton({required this.streamKey});

  final String streamKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final (:int volume, maxVolume: _, :bool muted) = watchStreamVolume(
      ref,
      streamKey,
    );
    return VoiceControlPillButton(
      icon: streamVolumeIcon(volume, muted: muted),
      label: muted
          ? l10n.voicePanelUnmuteStreamAudio
          : l10n.voicePanelMuteStreamAudio,
      toggled: muted,
      onPressed: () => toggleStreamMute(ref, streamKey),
    );
  }
}
