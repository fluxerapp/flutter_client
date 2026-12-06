import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_performance_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/popout/fluxer_popout.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/accept_invite_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/last_moderator_confirm.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/music/toggle.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_audio_processing_modal.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_connection_avatar_stack.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_connection_details_popout.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_connection_local_controls.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_signal_strength_icon.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_noise_filter_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/noise_suppression_labels.dart';
import 'package:fluxer_app/features/voice/utils/audio/processing_profile.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_navigation.dart';
import 'package:fluxer_app/features/voice/utils/menu_anchor.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';
import 'package:fluxer_dart/gateway.dart';

class VoiceConnectionStatus extends ConsumerWidget {
  const VoiceConnectionStatus({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final VoiceConnectionStatusInputs voice = ref.watch(
      voiceSessionProvider.select(voiceConnectionStatusInputs),
    );
    if (voice.connectFailed) {
      return const _FailedVoiceConnectionStatus();
    }
    if (!voice.isInVoice || voice.channelId == null) {
      return const SizedBox.shrink();
    }
    return _ResolvedVoiceConnectionStatus(voice: voice);
  }
}

typedef VoiceConnectionStatusInputs = ({
  bool connectFailed,
  bool isConnecting,
  bool isConnected,
  bool isReconnecting,
  String? guildId,
  String? channelId,
  String? activeConnectionId,
});

VoiceConnectionStatusInputs voiceConnectionStatusInputs(
  VoiceSessionState state,
) {
  return (
    connectFailed: state.connectFailed,
    isConnecting: state.isConnecting,
    isConnected: state.isConnected,
    isReconnecting: state.isReconnecting,
    guildId: state.guildId,
    channelId: state.channelId,
    activeConnectionId: state.activeConnectionId,
  );
}

extension on VoiceConnectionStatusInputs {
  bool get isInVoice =>
      (isConnecting || isConnected) &&
      channelId != null &&
      channelId!.isNotEmpty;
}

class _FailedVoiceConnectionStatus extends ConsumerWidget {
  const _FailedVoiceConnectionStatus();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final bool desktop = usesDesktopPointerUi(context);
    void retry() {
      unawaited(
        ref.read(voiceSessionProvider.notifier).retryFailedVoiceConnection(),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: desktop ? kUserAreaDesktopInnerInset : layout.s4,
        vertical: layout.s2,
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: desktop
                ? _DesktopVoiceStatusButton(
                    label: l10n.voiceConnectionFailed,
                    color: context.colors.statusDanger,
                    onTap: retry,
                  )
                : TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      alignment: AlignmentDirectional.centerStart,
                      foregroundColor: context.colors.statusDanger,
                    ),
                    onPressed: retry,
                    child: Text(
                      l10n.voiceConnectionFailed,
                      style: context.textStyles.categoryName.copyWith(
                        height: 18 / 14,
                        color: context.colors.statusDanger,
                      ),
                    ),
                  ),
          ),
          UserPanelControlButton(
            icon: const PhosphorIcon(PhosphorIconsBold.arrowClockwise),
            tooltip: l10n.voiceConnectionRetry,
            onPressed: retry,
          ),
          SizedBox(width: layout.s2),
          UserPanelControlButton(
            icon: const PhosphorIcon(PhosphorIconsBold.x),
            tooltip: l10n.voiceConnectionDismiss,
            onPressed: () {
              ref
                  .read(voiceSessionProvider.notifier)
                  .dismissFailedVoiceConnection();
            },
          ),
        ],
      ),
    );
  }
}

class _ResolvedVoiceConnectionStatus extends ConsumerWidget {
  const _ResolvedVoiceConnectionStatus({required this.voice});

  static const double _kSignalSlotSize = 24;

  final VoiceConnectionStatusInputs voice;

  bool get _isGuildVoice => voice.guildId != null && voice.guildId!.isNotEmpty;

  String _guildChannelKey() {
    if (_isGuildVoice) {
      return voiceChannelParticipantsFamilyKey(
        voice.guildId!,
        voice.channelId!,
      );
    }
    return voiceDmChannelParticipantsFamilyKey(voice.channelId!);
  }

  void _navigateToChannel(BuildContext context, WidgetRef ref) {
    navigateToActiveVoiceSession(
      context,
      voice: ref.read(voiceSessionProvider),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final VoiceSettingsState settings = ref.watch(voiceSettingsProvider);
    final String? connectionId = voice.activeConnectionId;
    final VoiceState? selfVs = connectionId == null
        ? null
        : ref.watch(voiceStateForConnectionProvider(connectionId));

    final String channelLabel;
    final String guildLabel;
    final String? channelId = voice.channelId;
    if (_isGuildVoice) {
      final String? channelName = channelId == null
          ? null
          : ref.watch(
              channelListViewModelProvider.select(
                (ChannelListState state) =>
                    findChannelById(state, channelId)?.name,
              ),
            );
      channelLabel = channelName ?? channelId ?? '';
      final String? guildId = voice.guildId;
      guildLabel =
          ref.watch(
            guildListViewModelProvider.select(
              (s) => s.guilds
                  .where((Guild g) => g.id == guildId)
                  .firstOrNull
                  ?.name,
            ),
          ) ??
          '';
    } else {
      final String? dmName = channelId == null
          ? null
          : ref.watch(
              dmViewModelProvider.select((s) {
                final DmConversation? dm = findDmById(
                  s.conversations,
                  channelId,
                );
                return dm == null ? null : dmConversationDisplayName(l10n, dm);
              }),
            );
      channelLabel = dmName ?? channelId ?? '';
      guildLabel = '';
    }

    final String? stageChannelId =
        _isGuildVoice &&
            channelId != null &&
            ref
                .read(stageChannelIndexProvider(readAccountUserId(ref)))
                .isStage(channelId)
        ? channelId
        : null;
    final StageRole? stageRole = stageChannelId == null
        ? null
        : ref.watch(stageSelfRoleProvider(voice.guildId!, stageChannelId));
    final String statusText;
    final Color statusColor;
    if (voice.isConnected && stageRole != null) {
      statusText = l10n.stageInStageStatus;
      statusColor = colors.statusOnline;
    } else if (voice.isConnected) {
      statusText = l10n.voiceInChat;
      statusColor = colors.statusOnline;
    } else if (voice.isConnecting || voice.isReconnecting) {
      statusText = l10n.voiceChannelStatusConnecting;
      statusColor = colors.statusIdle;
    } else {
      statusText = l10n.voiceConnectionDisconnected;
      statusColor = colors.statusDanger;
    }

    final NoiseSuppressionBackend effectiveBackend = resolveVoiceProcessing(
      settings: settings,
      unavailableBackends: ref.watch(voiceNoiseFilterProvider),
    ).backend;

    final bool showAvatars =
        settings.showVoiceConnectionAvatarStack &&
        voice.isConnected &&
        stageRole == null;
    final bool showConnectionId =
        settings.showVoiceConnectionId &&
        connectionId != null &&
        stageRole == null;

    final String channelSourceLabel = _isGuildVoice
        ? '$channelLabel / $guildLabel'
        : channelLabel;
    final bool desktop = usesDesktopPointerUi(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: desktop ? kUserAreaDesktopInnerInset : layout.s4,
        vertical: layout.s2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              if (voice.isConnected)
                const _VoiceLatencyIcon()
              else
                const SizedBox.square(dimension: _kSignalSlotSize),
              SizedBox(width: layout.s2),
              Expanded(
                child: FluxerPopout(
                  semanticLabel: statusText,
                  position: FluxerPopoutPosition.above,
                  gap: desktop ? 16 : 4,
                  fadeOnDesktop: false,
                  backgroundColor: desktop
                      ? fluxerFormSurfaceBackground(context)
                      : null,
                  anchorBuilder: (BuildContext context, VoidCallback toggle) {
                    final Map<CustomSemanticsAction, VoidCallback>
                    displayOptionsActions =
                        <CustomSemanticsAction, VoidCallback>{
                          CustomSemanticsAction(
                            label: l10n.a11yMoreOptions,
                          ): () => unawaited(
                            _showDisplayOptions(
                              context,
                              ref,
                              voiceMenuAnchor(context),
                              desktop: desktop,
                            ),
                          ),
                        };
                    if (desktop) {
                      return _DesktopVoiceStatusButton(
                        label: statusText,
                        color: statusColor,
                        onTap: toggle,
                        onSecondaryTapUp: (TapUpDetails details) {
                          unawaited(
                            _showDisplayOptions(
                              context,
                              ref,
                              details.globalPosition,
                              desktop: desktop,
                            ),
                          );
                        },
                      );
                    }
                    return MergeSemantics(
                      child: Semantics(
                        customSemanticsActions: displayOptionsActions,
                        child: FluxerGestureDetector(
                          excludeFromSemantics: true,
                          onLongPressStart: (LongPressStartDetails details) {
                            unawaited(
                              _showDisplayOptions(
                                context,
                                ref,
                                details.globalPosition,
                                desktop: desktop,
                              ),
                            );
                          },
                          child: TextButton(
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              alignment: AlignmentDirectional.centerStart,
                              foregroundColor: statusColor,
                            ),
                            onPressed: toggle,
                            child: Text(
                              statusText,
                              style: context.textStyles.categoryName.copyWith(
                                height: 18 / 14,
                                color: statusColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  contentBuilder: (BuildContext context, VoidCallback close) {
                    return VoiceConnectionDetailsPopout(onClose: close);
                  },
                ),
              ),
              if (voice.isConnected && stageRole == StageRole.invited)
                VoiceStageAcceptInviteButton(
                  guildId: voice.guildId!,
                  channelId: stageChannelId!,
                )
              else
                Visibility(
                  visible: stageRole == null || stageRole == StageRole.speaker,
                  maintainSize: true,
                  maintainAnimation: true,
                  maintainState: true,
                  child: UserPanelControlButton(
                    icon: const PhosphorIcon(PhosphorIconsFill.waveform),
                    isSelected: voiceProcessingActive(
                      mode: settings.voiceProcessingMode,
                      backend: effectiveBackend,
                    ),
                    tooltip: voiceAudioProcessingTooltip(
                      l10n,
                      mode: settings.voiceProcessingMode,
                      backend: effectiveBackend,
                    ),
                    onPressed: () {
                      unawaited(showVoiceAudioProcessingModal(context));
                    },
                  ),
                ),
              SizedBox(width: layout.s2),
              if (stageRole != null) ...<Widget>[
                const VoiceStageMusicToggle(),
                SizedBox(width: layout.s2),
              ],
              UserPanelControlButton(
                icon: const PhosphorIcon(PhosphorIconsFill.phoneX),
                tooltip: l10n.voiceControlDisconnect,
                onPressed: () {
                  unawaited(
                    stageRole != null
                        ? leaveVoiceStageOrConfirm(context, ref)
                        : ref.read(voiceSessionProvider.notifier).leaveVoice(),
                  );
                },
              ),
            ],
          ),
          SizedBox(height: layout.s3),
          if (desktop)
            _DesktopChannelSourceLink(
              semanticLabel: l10n.voiceJumpToChannel(channelSourceLabel),
              channelLabel: channelLabel,
              guildLabel: _isGuildVoice ? guildLabel : null,
              onTap: () => _navigateToChannel(context, ref),
              onSecondaryTapUp: (TapUpDetails details) {
                unawaited(
                  _showDisplayOptions(
                    context,
                    ref,
                    details.globalPosition,
                    desktop: desktop,
                  ),
                );
              },
            )
          else
            Tooltip(
              message: l10n.voiceJumpToChannel(channelSourceLabel),
              child: Semantics(
                container: true,
                link: true,
                customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
                  CustomSemanticsAction(label: l10n.a11yMoreOptions): () =>
                      unawaited(
                        _showDisplayOptions(
                          context,
                          ref,
                          voiceMenuAnchor(context),
                          desktop: desktop,
                        ),
                      ),
                },
                child: InkWell(
                  onTap: () => _navigateToChannel(context, ref),
                  child: Text.rich(
                    TextSpan(
                      style: context.textStyles.timestamp.copyWith(
                        color: colors.textSecondary,
                        height: 16 / 12,
                      ),
                      children: _isGuildVoice
                          ? <InlineSpan>[
                              TextSpan(text: channelLabel),
                              const TextSpan(text: ' / '),
                              TextSpan(text: guildLabel),
                            ]
                          : <InlineSpan>[TextSpan(text: channelLabel)],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          if (showConnectionId) ...<Widget>[
            SizedBox(height: layout.s2),
            Row(
              children: <Widget>[
                PhosphorIcon(
                  (selfVs?.isMobile ?? false)
                      ? PhosphorIconsRegular.deviceMobile
                      : PhosphorIconsRegular.desktop,
                  size: 16,
                  color: colors.textTertiary,
                ),
                SizedBox(width: layout.s2),
                Expanded(
                  child: Tooltip(
                    message: connectionId,
                    child: Text(
                      connectionId,
                      style: context.textStyles.timestamp.copyWith(
                        color: colors.textSecondary,
                        height: 16 / 12,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ],
          if (showAvatars) ...<Widget>[
            SizedBox(height: layout.s2),
            VoiceConnectionAvatarStack(
              guildChannelKey: _guildChannelKey(),
              desktop: desktop,
            ),
          ],
          VoiceConnectionLocalControls(
            stage: stageRole == null
                ? null
                : (
                    speaker: stageRole == StageRole.speaker,
                    canStream:
                        stageRole == StageRole.speaker &&
                        ref
                            .watch(stagePermissionsProvider(stageChannelId!))
                            .canStream &&
                        ref.watch(
                          stageVideoAllowedProvider(
                            voice.guildId!,
                            stageChannelId,
                          ),
                        ),
                  ),
          ),
        ],
      ),
    );
  }

  Future<void> _showDisplayOptions(
    BuildContext context,
    WidgetRef ref,
    Offset position, {
    required bool desktop,
  }) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    await FluxerActionMenu.show(
      context,
      position: position,
      builder: (BuildContext menuContext, VoidCallback close) {
        void toggleAvatars() {
          close();
          unawaited(
            ref
                .read(voiceSettingsProvider.notifier)
                .setShowVoiceConnectionAvatarStack(
                  value: !settings.showVoiceConnectionAvatarStack,
                ),
          );
        }

        void toggleConnectionId() {
          close();
          unawaited(
            ref
                .read(voiceSettingsProvider.notifier)
                .setShowVoiceConnectionId(
                  value: !settings.showVoiceConnectionId,
                ),
          );
        }

        if (desktop) {
          return <Widget>[
            FluxerMenuCheckboxItem(
              label: l10n.voiceShowCallAvatars,
              isChecked: settings.showVoiceConnectionAvatarStack,
              onPressed: toggleAvatars,
            ),
            FluxerMenuCheckboxItem(
              label: l10n.voiceShowConnectionId,
              isChecked: settings.showVoiceConnectionId,
              onPressed: toggleConnectionId,
            ),
          ];
        }
        return <Widget>[
          FluxerMenuRadioItem(
            label: l10n.voiceShowCallAvatars,
            isSelected: settings.showVoiceConnectionAvatarStack,
            onPressed: toggleAvatars,
          ),
          FluxerMenuRadioItem(
            label: l10n.voiceShowConnectionId,
            isSelected: settings.showVoiceConnectionId,
            onPressed: toggleConnectionId,
          ),
        ];
      },
    );
  }
}

class _VoiceLatencyIcon extends ConsumerWidget {
  const _VoiceLatencyIcon();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (int? latencyMs, VoiceLatencySignalTone tone) = ref.watch(
      voiceConnectionStatsProvider.select((VoiceConnectionStats stats) {
        return (
          stats.currentLatencyMs,
          voiceLatencySignalTone(
            latencyMs: stats.currentLatencyMs,
            history: stats.latencyHistory,
          ),
        );
      }),
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String quality = switch (tone) {
      VoiceLatencySignalTone.green => l10n.voiceA11yConnectionGood,
      VoiceLatencySignalTone.yellow => l10n.voiceA11yConnectionFair,
      VoiceLatencySignalTone.orange ||
      VoiceLatencySignalTone.red => l10n.voiceA11yConnectionPoor,
      VoiceLatencySignalTone.loading => l10n.voiceMeasuringLatency,
    };
    return Semantics(
      label: latencyMs == null
          ? l10n.voiceMeasuringLatency
          : l10n.voiceA11yConnectionQuality(quality, latencyMs),
      excludeSemantics: true,
      child: Tooltip(
        message: latencyMs == null
            ? l10n.voiceMeasuringLatency
            : l10n.voicePingMs(latencyMs),
        excludeFromSemantics: true,
        child: VoiceSignalStrengthIcon(
          tone: tone,
          desktop: usesDesktopPointerUi(context),
        ),
      ),
    );
  }
}

class _DesktopVoiceStatusButton extends StatelessWidget {
  const _DesktopVoiceStatusButton({
    required this.label,
    required this.color,
    required this.onTap,
    this.onSecondaryTapUp,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;
  final GestureTapUpCallback? onSecondaryTapUp;

  @override
  Widget build(BuildContext context) {
    return FluxerTappable(
      onTap: onTap,
      onSecondaryTapUp: onSecondaryTapUp,
      semanticLabel: label,
      excludeChildSemantics: true,
      builder: (BuildContext context, Set<WidgetState> states) => Align(
        alignment: AlignmentDirectional.centerStart,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textStyles.categoryName.copyWith(
            height: 18 / 14,
            color: color,
          ),
        ),
      ),
    );
  }
}

class _DesktopChannelSourceLink extends StatelessWidget {
  const _DesktopChannelSourceLink({
    required this.semanticLabel,
    required this.channelLabel,
    required this.guildLabel,
    required this.onTap,
    required this.onSecondaryTapUp,
  });

  final String semanticLabel;
  final String channelLabel;
  final String? guildLabel;
  final VoidCallback onTap;
  final GestureTapUpCallback onSecondaryTapUp;

  @override
  Widget build(BuildContext context) {
    final Color color = context.colors.textSecondary;
    final String? guildLabel = this.guildLabel;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: FluxerTappable(
        onTap: onTap,
        onSecondaryTapUp: onSecondaryTapUp,
        link: true,
        semanticLabel: semanticLabel,
        excludeChildSemantics: true,
        builder: (BuildContext context, Set<WidgetState> states) {
          final TextStyle style = context.textStyles.timestamp.copyWith(
            color: color,
            height: 16 / 12,
            decoration: states.contains(WidgetState.hovered)
                ? TextDecoration.underline
                : TextDecoration.none,
            decorationColor: color,
          );
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Flexible(
                child: Text(
                  channelLabel,
                  style: style,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (guildLabel != null) ...<Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Text('/', style: style, maxLines: 1),
                ),
                Flexible(
                  child: Text(
                    guildLabel,
                    style: style,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
