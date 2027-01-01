import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/chat_unread_badge.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/e2ee_indicator.dart';
import 'package:fluxer_app/features/voice/providers/channel_text_chat_provider.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/fluxer_icons_fill.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart';

const double _kLobbyActionSize = 56;
const double _kLobbyActionGap = 12;

sealed class VoiceChannelJoinSheetResult {
  const VoiceChannelJoinSheetResult();
}

class VoiceChannelJoinConnectResult extends VoiceChannelJoinSheetResult {
  const VoiceChannelJoinConnectResult({
    required this.initialSelfMute,
    required this.initialSelfDeaf,
    this.asSpeaker = false,
  });

  final bool initialSelfMute;
  final bool initialSelfDeaf;
  final bool asSpeaker;
}

class VoiceChannelJoinOpenChat extends VoiceChannelJoinSheetResult {
  const VoiceChannelJoinOpenChat();
}

Future<VoiceChannelJoinSheetResult?> showVoiceChannelJoinBottomSheet(
  BuildContext context, {
  required String channelName,
  required String guildId,
  required String channelId,
}) {
  return FluxerBottomSheet.show<VoiceChannelJoinSheetResult?>(
    context,
    title: channelName,
    builder: (BuildContext sheetContext, VoidCallback _) {
      return _VoiceChannelJoinSheetContent(
        guildId: guildId,
        channelId: channelId,
      );
    },
  );
}

class _VoiceChannelJoinSheetContent extends ConsumerWidget {
  const _VoiceChannelJoinSheetContent({
    required this.guildId,
    required this.channelId,
  });

  final String guildId;
  final String channelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final double horizontalPadding = context.layout.s4;
    final (
      bool isInVoiceSession,
      String? sessionChannelId,
      String? connectionId,
    ) = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) =>
            (s.isInVoice, s.channelId, s.activeConnectionId),
      ),
    );
    final bool inVoice = isInVoiceSession && sessionChannelId != null;
    final VoiceState? selfVs = connectionId == null
        ? null
        : ref.watch(voiceStateForConnectionProvider(connectionId));
    final bool isMuted;
    final bool isDeafened;
    if (inVoice) {
      isMuted = selfVs?.selfMute ?? false;
      isDeafened = selfVs?.selfDeaf ?? false;
    } else {
      final LocalVoiceStateData localVoice = ref.watch(localVoiceStateProvider);
      isMuted = localVoice.selfMute;
      isDeafened = localVoice.selfDeaf;
    }
    final AsyncValue<bool> textChatSupportedAsync = ref.watch(
      voiceChannelTextChatSupportedProvider(channelId),
    );
    final bool showChatButton = textChatSupportedAsync.value ?? false;
    final bool stage = ref
        .read(stageChannelIndexProvider(readAccountUserId(ref)))
        .isStage(channelId);
    final bool canJoinAsSpeaker =
        stage &&
        ref.watch(
          stagePermissionsProvider(
            channelId,
          ).select((StagePermissions p) => p.canManageSpeakers),
        );
    final bool canJoinVoice =
        ref.watch(voiceJoinEligibilityProvider(channelId)).value?.canJoin ??
        true;
    final UnreadState? unread = showChatButton
        ? ref.watch(channelUnreadProvider(channelId)).value
        : null;
    final String chatSemanticsLabel = voiceChatAccessibilityLabel(
      l10n: l10n,
      unread: unread,
    );
    void connect({required bool asSpeaker}) {
      Navigator.of(context).pop(
        VoiceChannelJoinConnectResult(
          initialSelfMute: isDeafened || isMuted,
          initialSelfDeaf: isDeafened,
          asSpeaker: asSpeaker,
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        SizedBox(height: context.layout.s3),
        const Divider(),
        SizedBox(height: context.layout.s3),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: context.layout.s2,
            children: <Widget>[
              _ConnectButton(
                label: canJoinAsSpeaker
                    ? l10n.stageJoinAsSpeaker
                    : stage
                    ? l10n.stageJoin
                    : l10n.voiceChannelJoinConnect,
                enabled: canJoinVoice,
                onPressed: () => connect(asSpeaker: canJoinAsSpeaker),
              ),
              if (canJoinAsSpeaker)
                _ConnectButton(
                  label: l10n.stageJoinAsAudience,
                  enabled: canJoinVoice,
                  secondary: true,
                  onPressed: () => connect(asSpeaker: false),
                ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: VoiceE2eeIndicator(
            guildId: guildId,
            channelId: channelId,
            variant: VoiceE2eeIndicatorVariant.voiceChannel,
          ),
        ),
        SizedBox(height: context.layout.s4),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Expanded(
                  child: _LobbyActionTile(
                    isActive: isMuted,
                    activeIsDanger: true,
                    primaryWhenNotActive: true,
                    label: isMuted
                        ? l10n.voiceControlUnmute
                        : l10n.voiceControlMute,
                    icon: isMuted
                        ? PhosphorIconsFill.microphoneSlash
                        : PhosphorIconsFill.microphone,
                    onPressed: () {
                      unawaited(
                        inVoice
                            ? ref
                                  .read(voiceSessionProvider.notifier)
                                  .toggleSelfMute()
                            : ref
                                  .read(localVoiceStateProvider.notifier)
                                  .toggleSelfMute(),
                      );
                    },
                  ),
                ),
                const SizedBox(width: _kLobbyActionGap),
                Expanded(
                  child: _LobbyActionTile(
                    isActive: isDeafened,
                    activeIsDanger: true,
                    primaryWhenNotActive: false,
                    label: isDeafened
                        ? l10n.voiceControlUndeafen
                        : l10n.voiceControlDeafen,
                    icon: isDeafened
                        ? FluxerIconsFill.headphonesSlash
                        : PhosphorIconsFill.headphones,
                    onPressed: () {
                      unawaited(
                        inVoice
                            ? ref
                                  .read(voiceSessionProvider.notifier)
                                  .toggleSelfDeafen()
                            : ref
                                  .read(localVoiceStateProvider.notifier)
                                  .toggleSelfDeaf(),
                      );
                    },
                  ),
                ),
                if (showChatButton) ...<Widget>[
                  const SizedBox(width: _kLobbyActionGap),
                  Expanded(
                    child: Stack(
                      clipBehavior: Clip.none,
                      fit: StackFit.expand,
                      children: <Widget>[
                        _LobbyActionTile(
                          isActive: false,
                          activeIsDanger: false,
                          primaryWhenNotActive: true,
                          label: l10n.voiceControlChat,
                          icon: PhosphorIconsFill.chatTeardrop,
                          semanticsLabel: chatSemanticsLabel,
                          onPressed: () {
                            if (context.mounted) {
                              Navigator.of(
                                context,
                              ).pop(const VoiceChannelJoinOpenChat());
                            }
                          },
                        ),
                        VoiceChatUnreadBadge(channelId: channelId),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ConnectButton extends StatelessWidget {
  const _ConnectButton({
    required this.label,
    required this.enabled,
    required this.onPressed,
    this.secondary = false,
  });

  final String label;
  final bool enabled;
  final bool secondary;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final VoidCallback? action = enabled ? onPressed : null;
    final Widget button = secondary
        ? FluxerButton.secondary(label: label, onPressed: action)
        : FluxerButton.primary(label: label, onPressed: action);
    if (enabled) {
      return button;
    }
    return Tooltip(
      message: FluxerLocalizations.of(context).voiceChannelNoConnectPermission,
      child: button,
    );
  }
}

class _LobbyActionTile extends StatelessWidget {
  const _LobbyActionTile({
    required this.isActive,
    required this.activeIsDanger,
    required this.primaryWhenNotActive,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.semanticsLabel,
  });

  final bool isActive;
  final bool activeIsDanger;
  final bool primaryWhenNotActive;
  final String label;
  final PhosphorIconData icon;
  final VoidCallback? onPressed;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final FluxerColorTheme colors = context.colors;
    final bool isEmphasis =
        (activeIsDanger && isActive) || primaryWhenNotActive;
    final Color baseColor = activeIsDanger && isActive
        ? colors.statusDanger
        : primaryWhenNotActive
        ? colors.brandPrimary
        : colors.backgroundTertiary;
    final Color iconColor = isEmphasis
        ? colors.textOnBrandPrimary
        : colors.textPrimary;
    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: semanticsLabel ?? label,
      onTap: onPressed,
      excludeSemantics: true,
      child: FluxerGestureDetector(
        onTap: onPressed,
        child: Material(
          color: colors.buttonSecondaryFill,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            child: Column(
              children: <Widget>[
                Material(
                  color: baseColor,
                  shape: const CircleBorder(),
                  child: SizedBox(
                    width: _kLobbyActionSize,
                    height: _kLobbyActionSize,
                    child: PhosphorIcon(
                      icon,
                      size: 24,
                      color: iconColor.withValues(
                        alpha: onPressed == null ? 0.45 : 1,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: context.layout.s2),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.bodySmall.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
