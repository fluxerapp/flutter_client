import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/open_provider.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_fade_switcher.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_reveal.dart';
import 'package:fluxer_app/features/voice/domain/connection_display.dart';
import 'package:fluxer_app/features/voice/domain/local_streams.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/audio_processing_modal.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/channel_link.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/connection_id.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/failure_actions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/icon_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/media_buttons.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/music_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/soundboard_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/stage_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/status_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/stream_row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_status/avatar_stack.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/hand_controls.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/last_moderator_confirm.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pending_command.dart';
import 'package:fluxer_app/features/voice/providers/capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/connection_display_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_streams_provider.dart';
import 'package:fluxer_app/features/voice/providers/priority_speaking_provider.dart';
import 'package:fluxer_app/features/voice/providers/self_can_stream_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_waiting_music_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/noise_suppression_labels.dart';
import 'package:fluxer_app/features/voice/utils/audio/processing_profile.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_channel_label.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/gateway.dart';

typedef _Call = ({String? guildId, String channelId, String? connectionId});

class VoiceConnectionPanel extends ConsumerStatefulWidget {
  const VoiceConnectionPanel({super.key});

  @override
  ConsumerState<VoiceConnectionPanel> createState() =>
      _VoiceConnectionPanelState();
}

class _VoiceConnectionPanelState extends ConsumerState<VoiceConnectionPanel>
    with VoiceStagePendingCommand<VoiceConnectionPanel> {
  static const double _kPopoutGap = 12;
  static const double _kAvatarInset = 24;

  Widget? _last;

  _Call? _watchCall() {
    final (String? guildId, String? channelId, String? connectionId) = ref
        .watch(
          voiceSessionProvider.select(
            (VoiceSessionState s) => (
              s.connectFailed ? s.connectFailedTarget?.guildId : s.guildId,
              s.connectFailed ? s.connectFailedTarget?.channelId : s.channelId,
              s.activeConnectionId,
            ),
          ),
        );
    return channelId == null
        ? null
        : (guildId: guildId, channelId: channelId, connectionId: connectionId);
  }

  @override
  Widget build(BuildContext context) {
    final ConnectionDisplay? display = ref.watch(connectionDisplayProvider);
    final _Call? call = _watchCall();
    if (display == null || call == null) {
      return _last ?? const SizedBox.shrink();
    }
    final EdgeInsets sides = EdgeInsets.symmetric(
      horizontal: usesDesktopPointerUi(context)
          ? kUserAreaDesktopInnerInset
          : context.layout.s4,
    );
    final double gap = context.layout.s2;
    final LocalStreams streams = ref.watch(localStreamsProvider);
    final VoiceSettingsState settings = ref.watch(voiceSettingsProvider);
    final Widget? idRow = _connectionId(settings, call);
    final Widget? avatars = _avatars(context, settings, call);
    return _last = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        FluxerReveal(
          child: streams.screen
              ? Padding(
                  padding: sides + EdgeInsets.only(top: gap),
                  child: ConnectionStreamRow(streams: streams),
                )
              : null,
        ),
        Padding(
          padding: sides + EdgeInsets.symmetric(vertical: gap),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: gap,
            children: <Widget>[
              _header(
                context,
                display: display,
                call: call,
                settings: settings,
                isSharing: streams.screen,
              ),
              FluxerFadeSwitcher(
                value: _actionsKey(display),
                child: _actions(context, display: display, streams: streams),
              ),
            ],
          ),
        ),
        for (final Widget? row in <Widget?>[idRow, avatars])
          FluxerReveal(
            child: row == null
                ? null
                : Padding(
                    padding: sides + EdgeInsets.only(bottom: gap),
                    child: row,
                  ),
          ),
      ],
    );
  }

  Widget _header(
    BuildContext context, {
    required ConnectionDisplay display,
    required _Call call,
    required VoiceSettingsState settings,
    required bool isSharing,
  }) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String channel = watchVoiceChannelLabel(
      ref,
      l10n,
      guildId: call.guildId,
      channelId: call.channelId,
    ).text;
    final NoiseSuppressionBackend backend = requestedNoiseSuppressionBackend(
      settings,
    ).inEngine;
    final bool processes = voiceProcessingActive(
      mode: settings.voiceProcessingMode,
      backend: backend,
    );
    return Row(
      spacing: context.layout.s1,
      children: <Widget>[
        Expanded(
          child: Padding(
            padding: EdgeInsetsDirectional.only(end: context.layout.s1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ConnectionStatusButton(
                  display: display,
                  channelLabel: channel,
                  priority: ref.watch(ownPriorityProvider),
                  popoutGap: isSharing
                      ? _kPopoutGap +
                            context.layout.s2 +
                            ConnectionStreamRow.heightOf(context)
                      : _kPopoutGap,
                ),
                ConnectionChannelLink(label: channel),
              ],
            ),
          ),
        ),
        ConnectionPanelIconButton(
          icon: PhosphorIconsBold.waveform,
          label: voiceAudioProcessingTooltip(
            l10n,
            mode: settings.voiceProcessingMode,
            backend: backend,
          ),
          isLit: processes,
          onPressed: () => unawaited(showVoiceAudioProcessingModal(context)),
        ),
        ConnectionPanelIconButton(
          icon: PhosphorIconsFill.phoneX,
          label: display.isFailed
              ? l10n.voiceConnectionDismiss
              : l10n.voiceControlDisconnect,
          isDanger: true,
          onPressed: () => _hangUp(display),
        ),
      ],
    );
  }

  void _hangUp(ConnectionDisplay display) {
    final VoiceSession session = ref.read(voiceSessionProvider.notifier);
    if (display.isFailed) {
      session.dismissFailedVoiceConnection();
    } else {
      unawaited(
        display.stageRole == null
            ? session.leaveVoice()
            : leaveVoiceStageOrConfirm(context, ref),
      );
    }
  }

  Object _actionsKey(ConnectionDisplay display) => display.isFailed
      ? ConnectionStatus.failed
      : switch (display.stageRole) {
          null || StageRole.speaker => ConnectionStatus.connected,
          final StageRole role => role,
        };

  Widget _actions(
    BuildContext context, {
    required ConnectionDisplay display,
    required LocalStreams streams,
  }) {
    if (display.isFailed) {
      return ConnectionFailureActions(failure: display.failure);
    }
    final StageRole? role = display.stageRole;
    final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
    if (stage != null && role != null && role != StageRole.speaker) {
      return ConnectionStageButton(
        role: role,
        control: voiceStageHandControl(
          ref: ref,
          l10n: FluxerLocalizations.of(context),
          stage: stage,
          role: role,
          permissions: ref.watch(stagePermissionsProvider(stage.channelId)),
          pending: pending,
          runCommand: runCommand,
        ),
        onAccept: () => runCommand(
          (StageCommands commands) =>
              commands.acceptSpeakerInvite(stage.guildId, stage.channelId),
        ),
      );
    }
    return ConnectionMediaButtons(
      streams: streams,
      access: (
        connected: ref.watch(
          voiceSessionProvider.select((VoiceSessionState s) => s.isConnected),
        ),
        canStream: ref.watch(selfCanStreamProvider),
        hasCamera: ref.watch(videoCameraCapabilityProvider).value ?? false,
        canShare: ref.watch(screenShareCapabilityProvider).value ?? false,
      ),
      extra: stage != null
          ? ConnectionMusicButton(
              music: ref.watch(stageWaitingMusicStateProvider),
            )
          : ref.watch(soundboardCallProvider) != null
          ? ConnectionSoundboardButton(
              isOpen: ref.watch(openSoundboardProvider) != null,
            )
          : null,
    );
  }

  Widget? _connectionId(VoiceSettingsState settings, _Call call) {
    final String? id = call.connectionId;
    if (!settings.showVoiceConnectionId || id == null) {
      return null;
    }
    return ConnectionIdRow(
      id: id,
      isMobile: ref.watch(
        voiceStateForConnectionProvider(
          id,
        ).select((VoiceState? self) => self?.isMobile ?? false),
      ),
    );
  }

  Widget? _avatars(
    BuildContext context,
    VoiceSettingsState settings,
    _Call call,
  ) {
    if (!settings.showVoiceConnectionAvatarStack || call.connectionId == null) {
      return null;
    }
    final String? guildId = call.guildId;
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: _kAvatarInset),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: VoiceConnectionAvatarStack(
          guildChannelKey: guildId == null || guildId.isEmpty
              ? voiceDmChannelParticipantsFamilyKey(call.channelId)
              : voiceChannelParticipantsFamilyKey(guildId, call.channelId),
          desktop: usesDesktopPointerUi(context),
        ),
      ),
    );
  }
}
