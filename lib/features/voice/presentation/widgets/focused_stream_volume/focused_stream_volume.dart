import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/providers/semantics_enabled_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_corner_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/focused_stream_volume/vertical_slider.dart';
import 'package:fluxer_app/features/voice/providers/call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/remote_volume_max_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stream_audio_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart';

const double _kPopoutGap = 8;

String? watchFocusedRemoteStreamKey(WidgetRef ref) {
  final String? pinned = ref.watch(
    voiceCallLayoutProvider.select((VoiceCallLayoutState s) => s.pinnedTileId),
  );
  if (pinned == null) {
    return null;
  }
  final ({String identity, VoiceParticipantTileSource source})? parsed =
      parseVoiceParticipantTileId(pinned);
  if (parsed == null ||
      parsed.source != VoiceParticipantTileSource.screenShare) {
    return null;
  }
  final VoiceState? voice = ref.watch(
    voiceStateForConnectionProvider(parsed.identity),
  );
  final (VoiceMediaRoom? media, String? localConnectionId) = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) => (s.media, s.activeConnectionId),
    ),
  );
  if (voice == null || voice.connectionId == localConnectionId) {
    return null;
  }
  final VoiceMediaParticipant? participant = resolveVoiceParticipant(
    media: media,
    voice: voice,
    userId: voice.userId,
    currentUserId: ref.watch(currentUserIdProvider),
    localConnectionId: localConnectionId,
  );
  if (participant == null || !participant.hasScreenShareAudio) {
    return null;
  }
  return buildViewerStreamKey(voice: voice, isScreenShareTile: true);
}

String? _watchStreamOwnerName(WidgetRef ref) {
  final String? pinned = ref.watch(
    voiceCallLayoutProvider.select((VoiceCallLayoutState s) => s.pinnedTileId),
  );
  final ({String identity, VoiceParticipantTileSource source})? parsed =
      pinned == null ? null : parseVoiceParticipantTileId(pinned);
  if (parsed == null) {
    return null;
  }
  final VoiceState? voice = ref.watch(
    voiceStateForConnectionProvider(parsed.identity),
  );
  if (voice == null) {
    return null;
  }
  final GuildUserDisplay? display = watchGuildScopedUserDisplay(
    ref: ref,
    userId: voice.userId,
    guildId: ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.guildId),
    ),
    currentUserId: ref.watch(currentUserIdProvider),
  );
  return display?.displayName;
}

PhosphorIconData _volumeIcon(int volume, {required bool muted}) {
  if (muted || volume == 0) {
    return PhosphorIconsFill.speakerX;
  }
  if (volume < 50) {
    return PhosphorIconsFill.speakerLow;
  }
  return PhosphorIconsFill.speakerHigh;
}

class VoiceFocusedStreamVolumeControl extends ConsumerStatefulWidget {
  const VoiceFocusedStreamVolumeControl({required this.streamKey, super.key});

  final String streamKey;

  @override
  ConsumerState<VoiceFocusedStreamVolumeControl> createState() =>
      _VoiceFocusedStreamVolumeControlState();
}

class _VoiceFocusedStreamVolumeControlState
    extends ConsumerState<VoiceFocusedStreamVolumeControl> {
  bool _dragging = false;
  bool _focused = false;

  void _setVolume(double value) {
    final VoiceStreamAudio notifier = ref.read(
      voiceStreamAudioProvider.notifier,
    );
    unawaited(notifier.setVolume(widget.streamKey, value.round()));
    if (value > 0 &&
        ref.read(voiceStreamAudioProvider).isMuted(widget.streamKey)) {
      unawaited(notifier.setMuted(widget.streamKey, muted: false));
    }
  }

  void _toggleMute() {
    final bool muted = ref
        .read(voiceStreamAudioProvider)
        .isMuted(widget.streamKey);
    unawaited(
      ref
          .read(voiceStreamAudioProvider.notifier)
          .setMuted(widget.streamKey, muted: !muted),
    );
  }

  KeyEventResult _onKey(FocusNode _, KeyEvent event) {
    if (event is KeyUpEvent) {
      return KeyEventResult.ignored;
    }
    final int maxVolume = ref.read(remoteVolumeMaxProvider);
    final int volume = math.min(
      ref.read(voiceStreamAudioProvider).volumeFor(widget.streamKey),
      maxVolume,
    );
    final LogicalKeyboardKey key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowUp ||
        key == LogicalKeyboardKey.arrowRight) {
      _setVolume((volume + 10).clamp(0, maxVolume).toDouble());
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown ||
        key == LogicalKeyboardKey.arrowLeft) {
      _setVolume((volume - 10).clamp(0, maxVolume).toDouble());
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.keyM) {
      _toggleMute();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoiceStreamAudioPrefsState prefs = ref.watch(
      voiceStreamAudioProvider,
    );
    final bool muted = prefs.isMuted(widget.streamKey);
    final int maxVolume = ref.watch(remoteVolumeMaxProvider);
    final int volume = math.min(prefs.volumeFor(widget.streamKey), maxVolume);
    final colors = context.colors;
    final String? ownerName = ref.watch(semanticsEnabledProvider)
        ? _watchStreamOwnerName(ref)
        : null;
    final String muteLabel = ownerName == null || ownerName.isEmpty
        ? l10n.voiceA11yMuteStream
        : l10n.voiceA11yMuteStreamOf(ownerName);
    final int increased = (volume + 10).clamp(0, maxVolume);
    final int decreased = (volume - 10).clamp(0, maxVolume);
    return FluxerHoverPopout(
      forceOpen: _dragging || _focused,
      targetAnchor: Alignment.topCenter,
      followerAnchor: Alignment.bottomCenter,
      offset: const Offset(0, -_kPopoutGap),
      popoutBuilder: (BuildContext _, VoidCallback _) => Container(
        width: VoiceDesktopCornerButton.kSize,
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: fluxerFloatingSurfaceBackground(context),
          border: Border.all(color: colors.backgroundModifierAccent),
          borderRadius: BorderRadius.circular(8),
          boxShadow: const <BoxShadow>[
            BoxShadow(
              color: Color(0x3D000000),
              blurRadius: 16,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Center(
          child: VoiceVerticalVolumeSlider(
            value: muted ? 0 : volume.toDouble(),
            maxValue: maxVolume.toDouble(),
            semanticLabel: l10n.voiceParticipantMenuStreamVolume,
            onChanged: _setVolume,
            onDragChanged: (bool dragging) =>
                setState(() => _dragging = dragging),
          ),
        ),
      ),
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onKeyEvent: _onKey,
        onFocusChange: (bool focused) => setState(() => _focused = focused),
        child: Semantics(
          value: muted
              ? l10n.voiceA11yStreamVolumeMuted(volume)
              : l10n.settingsA11yPercent(volume),
          increasedValue: l10n.settingsA11yPercent(increased),
          decreasedValue: l10n.settingsA11yPercent(decreased),
          onIncrease: () => _setVolume(increased.toDouble()),
          onDecrease: () => _setVolume(decreased.toDouble()),
          child: VoiceDesktopCornerButton(
            icon: _volumeIcon(volume, muted: muted),
            tooltip: muted ? l10n.voiceControlUnmute : l10n.voiceControlMute,
            semanticLabel: muteLabel,
            toggled: muted,
            onPressed: _toggleMute,
          ),
        ),
      ),
    );
  }
}
