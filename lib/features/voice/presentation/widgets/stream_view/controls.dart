import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/ui/voice/control_pill.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_panel.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/chat_unread_badge.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/volume.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_text_chat_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stream_view_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart';

class VoiceStreamControls extends ConsumerStatefulWidget {
  const VoiceStreamControls({
    required this.channelId,
    required this.streamKey,
    required this.isFullscreen,
    required this.showsParticipantsButton,
    required this.onToggleFullscreen,
    this.stretches = false,
    this.showsChatButton = true,
    this.keepsVolumeOpen = false,
    super.key,
  });

  final String channelId;
  final String? streamKey;
  final bool isFullscreen;
  final bool showsParticipantsButton;
  final VoidCallback? onToggleFullscreen;
  final bool stretches;
  final bool showsChatButton;
  final bool keepsVolumeOpen;

  @override
  ConsumerState<VoiceStreamControls> createState() =>
      _VoiceStreamControlsState();
}

class _VoiceStreamControlsState extends ConsumerState<VoiceStreamControls> {
  bool _volumeOpen = false;

  void _run(VoidCallback action) {
    ref.read(voiceCallOverlayProvider.notifier).reveal();
    action();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<bool>(
      voiceCallOverlayProvider.select(
        (VoiceCallOverlayState s) => s.showsOverlay,
      ),
      (_, bool shown) {
        if (!shown && _volumeOpen) {
          setState(() => _volumeOpen = false);
        }
      },
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StreamViewPanel panel = ref.watch(
      streamViewProvider.select((StreamViewState s) => s.panel),
    );
    final bool chatSupported =
        widget.showsChatButton &&
        (ref
                .watch(voiceChannelTextChatSupportedProvider(widget.channelId))
                .value ??
            false);
    final bool chatOpen = panel == StreamViewPanel.chat;
    final bool participantsOpen = panel == StreamViewPanel.participants;
    final String? streamKey = widget.streamKey;
    final bool volumeOpen =
        widget.stretches || widget.keepsVolumeOpen || _volumeOpen;
    final Widget? volume = streamKey == null
        ? null
        : VoiceStreamVolume(
            streamKey: streamKey,
            expanded: volumeOpen,
            stretches: widget.stretches,
            onExpand: () => _run(() => setState(() => _volumeOpen = true)),
          );
    final bool stretches = widget.stretches && volume != null;
    if (volume == null &&
        !chatSupported &&
        !widget.showsParticipantsButton &&
        widget.onToggleFullscreen == null) {
      return const SizedBox.shrink();
    }
    final Widget pill = VoiceControlPill(
      child: _GrowingPill(
        child: Row(
          mainAxisSize: stretches ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            if (volume != null)
              if (stretches)
                Expanded(child: volume)
              else
                Flexible(child: volume),
            if (widget.showsParticipantsButton)
              VoiceControlPillButton(
                icon: PhosphorIconsFill.users,
                label: participantsOpen
                    ? l10n.voiceFocusHideMembers
                    : l10n.voiceFocusShowMembers,
                selected: participantsOpen,
                toggled: participantsOpen,
                onPressed: () => _run(
                  () => ref
                      .read(streamViewProvider.notifier)
                      .togglePanel(StreamViewPanel.participants),
                ),
              ),
            if (chatSupported)
              VoiceControlPillButton(
                icon: PhosphorIconsFill.chatTeardrop,
                label: chatOpen
                    ? l10n.voiceStreamHideChat
                    : l10n.voiceTextChatShow,
                semanticLabel: chatOpen
                    ? null
                    : voiceChatAccessibilityLabel(
                        l10n: l10n,
                        unread: ref.watch(
                          channelUnreadOrLastKnownProvider(widget.channelId),
                        ),
                      ),
                selected: chatOpen,
                toggled: chatOpen,
                badge: chatOpen
                    ? null
                    : VoiceChatUnreadBadge(channelId: widget.channelId),
                onPressed: () => _run(
                  () => ref
                      .read(streamViewProvider.notifier)
                      .togglePanel(StreamViewPanel.chat),
                ),
              ),
            if (widget.onToggleFullscreen case final VoidCallback toggle)
              VoiceControlPillButton(
                icon: widget.isFullscreen
                    ? PhosphorIconsBold.cornersIn
                    : PhosphorIconsBold.cornersOut,
                label: widget.isFullscreen
                    ? l10n.voiceScreenShareExitFullscreenTooltip
                    : l10n.voiceScreenShareEnterFullscreenTooltip,
                onPressed: () => _run(toggle),
              ),
          ],
        ),
      ),
    );
    return widget.stretches && !stretches
        ? Align(alignment: AlignmentDirectional.centerEnd, child: pill)
        : pill;
  }
}

class VoiceStreamCallPill extends ConsumerWidget {
  const VoiceStreamCallPill({this.onMore, super.key});

  final VoidCallback? onMore;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? connectionId = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.activeConnectionId,
      ),
    );
    final bool muted =
        connectionId != null &&
        ref.watch(
          voiceStateForConnectionProvider(
            connectionId,
          ).select((VoiceState? voice) => voice?.selfMute ?? false),
        );
    final VoidCallback? onMore = this.onMore;
    return VoiceControlPill(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          VoiceControlPillButton(
            icon: muted
                ? PhosphorIconsFill.microphoneSlash
                : PhosphorIconsFill.microphone,
            label: muted ? l10n.voiceControlUnmute : l10n.voiceControlMute,
            semanticLabel: l10n.voiceControlMute,
            toggled: muted,
            danger: muted,
            onPressed: () {
              ref.read(voiceCallOverlayProvider.notifier).reveal();
              unawaited(
                ref.read(voiceSessionProvider.notifier).toggleSelfMute(),
              );
            },
          ),
          if (onMore != null)
            VoiceControlPillButton(
              icon: PhosphorIconsBold.dotsThree,
              label: l10n.voiceCallControlsSheetLabel,
              onPressed: onMore,
            ),
        ],
      ),
    );
  }
}

class _GrowingPill extends StatelessWidget {
  const _GrowingPill({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final Duration duration = context.motion.panel;
    if (duration <= Duration.zero) {
      return child;
    }
    return AnimatedSize(
      duration: duration,
      curve: context.motion.curve,
      alignment: AlignmentDirectional.centerEnd,
      child: child,
    );
  }
}
