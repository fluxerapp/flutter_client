import 'dart:async';
import 'dart:math' show max;
import 'dart:ui' show lerpDouble;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/soundboard/presentation/sheets/picker_sheet.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_variant.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/voice/domain/stage_menu_placement.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_role_control.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/channel_chat_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/chat_unread_badge.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/hand_controls.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/role_controls.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/header/options_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/last_moderator_confirm.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/channel_text_chat_provider.dart';
import 'package:fluxer_app/features/voice/providers/self_can_stream_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_navigation.dart';
import 'package:fluxer_app/features/voice/utils/media/stream_blocked_reason.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_actions.dart';
import 'package:fluxer_app/features/voice/utils/stage/permissions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/fluxer_icons_fill.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart';

const double kVoiceControlCircleSize = 52;
const double kVoiceControlCompactCircleSize = 44;
const double kVoiceControlGap = 10;
const int kVoiceControlFullSizeMaxButtons = 5;
const double kVoiceControlBarVerticalPadding = 12;
const double kVoiceControlPillVerticalPadding = 10;
const double kVoiceControlSheetHandleHeight = 12;
const double kVoiceControlEmbeddedHandleGap = 4;
const double kVoiceControlEmbeddedBottomPadding = 8;

enum VoiceChannelControlBarStyle { floating, embedded }

const double kVoiceControlMorphingBarBorderWidth = 1;
const double kVoiceControlMorphingCollapsedRadius = 36;
const double kVoiceControlMorphingExpandedRadius = 20;

double voiceChannelControlMorphingBarRadius(double expansion) {
  final double t = expansion.clamp(0.0, 1.0);
  return kVoiceControlMorphingCollapsedRadius +
      ((kVoiceControlMorphingExpandedRadius -
              kVoiceControlMorphingCollapsedRadius) *
          t);
}

double voiceChannelControlCircleSize({
  required int buttonCount,
  bool narrow = false,
}) {
  return narrow || buttonCount > kVoiceControlFullSizeMaxButtons
      ? kVoiceControlCompactCircleSize
      : kVoiceControlCircleSize;
}

double voiceChannelControlMorphingHeaderHeight({
  double buttonSize = kVoiceControlCircleSize,
}) {
  return kVoiceControlSheetHandleHeight +
      kVoiceControlEmbeddedHandleGap +
      buttonSize +
      kVoiceControlEmbeddedBottomPadding +
      (kVoiceControlMorphingBarBorderWidth * 2);
}

double voiceChannelControlMorphingCollapsedWidth({
  required int buttonCount,
  double buttonSize = kVoiceControlCircleSize,
}) {
  if (buttonCount <= 0) {
    return 0;
  }
  const double embeddedHorizontalPadding = 10;
  return (embeddedHorizontalPadding * 2) +
      (buttonCount * buttonSize) +
      ((buttonCount - 1) * kVoiceControlGap) +
      (kVoiceControlMorphingBarBorderWidth * 2);
}

int voiceChannelControlButtonCount({
  required bool canScreenShare,
  bool hasSoundboard = false,
  StageRole? stageRole,
  bool canManageSpeakers = false,
}) {
  return switch (stageRole) {
    null => 4 + (canScreenShare ? 1 : 0) + (hasSoundboard ? 1 : 0),
    StageRole.speaker => canScreenShare ? 6 : 5,
    final StageRole role =>
      showsStageHandControl(role: role, canManageSpeakers: canManageSpeakers)
          ? 5
          : 4,
  };
}

double voiceChannelControlMorphingWidthExpansion({
  required double barInnerWidth,
  required double collapsedBarInnerWidth,
  required double expandedBarInnerWidth,
}) {
  if (expandedBarInnerWidth <= collapsedBarInnerWidth) {
    return 1;
  }
  return ((barInnerWidth - collapsedBarInnerWidth) /
          (expandedBarInnerWidth - collapsedBarInnerWidth))
      .clamp(0.0, 1.0);
}

({double sideInset, double spacing}) voiceChannelControlMorphingRowLayout({
  required double rowWidth,
  required int buttonCount,
  required double expansion,
  double buttonSize = kVoiceControlCircleSize,
}) {
  if (buttonCount <= 0) {
    return (sideInset: 0, spacing: 0);
  }
  final int gapCount = buttonCount - 1;
  final double compactWidth =
      (buttonCount * buttonSize) + (gapCount * kVoiceControlGap);
  final double t = expansion.clamp(0.0, 1.0);
  final double expandedGap = max(
    0,
    (rowWidth - (buttonCount * buttonSize)) / (buttonCount + 1),
  );
  final double collapsedSideInset = gapCount == 0
      ? 0
      : ((rowWidth - compactWidth) / 2).clamp(0.0, double.infinity);
  return (
    sideInset: lerpDouble(collapsedSideInset, expandedGap, t) ?? expandedGap,
    spacing: lerpDouble(kVoiceControlGap, expandedGap, t) ?? expandedGap,
  );
}

const List<BoxShadow> kVoiceControlFloatingBarShadow = <BoxShadow>[
  BoxShadow(
    color: Color.fromRGBO(0, 0, 0, 0.22),
    blurRadius: 18,
    offset: Offset(0, 6),
  ),
];

BoxDecoration voiceChannelControlMorphingSurfaceDecoration(
  BuildContext context, {
  required BorderRadius borderRadius,
}) {
  return BoxDecoration(
    color: context.colors.backgroundFloating,
    borderRadius: borderRadius,
    border: Border.all(color: const Color(0x14FFFFFF)),
  );
}

BoxDecoration voiceChannelControlFloatingDecoration(
  BuildContext context, {
  required BorderRadius borderRadius,
}) {
  return BoxDecoration(
    color: context.colors.backgroundFloating,
    borderRadius: borderRadius,
    border: Border.all(color: const Color(0x14FFFFFF)),
    boxShadow: kVoiceControlFloatingBarShadow,
  );
}

class VoiceChannelControlBar extends ConsumerWidget {
  const VoiceChannelControlBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (
      bool isInVoice,
      bool isConnected,
      String? connectionId,
      String? channelId,
      String? guildId,
    ) = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => (
          s.isInVoice,
          s.isConnected,
          s.activeConnectionId,
          s.channelId,
          s.guildId,
        ),
      ),
    );
    if (!isInVoice) {
      return const SizedBox.shrink();
    }
    return SafeArea(
      top: false,
      child: VoiceChannelControlBarContent(
        isConnected: isConnected,
        connectionId: connectionId,
      ),
    );
  }
}

class VoiceChannelControlBarContent extends ConsumerWidget {
  const VoiceChannelControlBarContent({
    required this.isConnected,
    this.connectionId,
    this.style = VoiceChannelControlBarStyle.floating,
    this.barInnerWidth,
    this.expansion,
    this.canScreenShare,
    this.useCompactControls = false,
    super.key,
  });

  final String? connectionId;
  final bool isConnected;
  final VoiceChannelControlBarStyle style;
  final double? barInnerWidth;
  final double? expansion;
  final bool? canScreenShare;
  final bool useCompactControls;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoiceState? selfVs = connectionId == null
        ? null
        : ref.watch(voiceStateForConnectionProvider(connectionId!));
    final bool isMuted = selfVs?.selfMute ?? false;
    final bool isDeafened = selfVs?.selfDeaf ?? false;
    final bool isVideoOn = selfVs?.selfVideo ?? false;
    final bool isScreenSharing = selfVs?.selfStream ?? false;
    final bool canScreenShare =
        this.canScreenShare ??
        ref
            .watch(screenShareCapabilityProvider)
            .maybeWhen(data: (bool value) => value, orElse: () => false);
    final bool canStream = ref.watch(selfCanStreamProvider);
    final bool isEmbedded = style == VoiceChannelControlBarStyle.embedded;
    final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
    final StageRole? stageRole = stage == null
        ? null
        : ref.watch(stageSelfRoleProvider(stage.guildId, stage.channelId));
    final bool stageSpeaker = stageRole == StageRole.speaker;
    final Channel? stageChannel = stage == null
        ? null
        : ref.watch(channelByIdProvider(stage.channelId)).value;
    final bool hasSoundboard = ref.watch(soundboardCallProvider) != null;
    final int buttonCount = voiceChannelControlButtonCount(
      canScreenShare: canScreenShare,
      hasSoundboard: hasSoundboard,
      stageRole: stageRole,
      canManageSpeakers:
          stage != null &&
          ref.watch(
            stagePermissionsProvider(
              stage.channelId,
            ).select((StagePermissions p) => p.canManageSpeakers),
          ),
    );
    final double buttonSize = voiceChannelControlCircleSize(
      buttonCount: buttonCount,
      narrow: useCompactControls,
    );
    void onControlPressed(VoidCallback action) {
      ref.read(voiceCallOverlayProvider.notifier).reveal();
      action();
    }

    final String? videoBlocked = streamBlockedReason(
      isConnected: isConnected,
      active: isVideoOn,
      canStream: canStream,
      isStage: stage != null,
      noPermission: l10n.voiceControlVideoNoPermission,
      stageBlocked: l10n.voiceA11yStageMediaBlocked,
    );
    final String? screenShareBlocked = streamBlockedReason(
      isConnected: isConnected,
      active: isScreenSharing,
      canStream: canStream,
      isStage: stage != null,
      noPermission: l10n.voiceControlScreenShareNoPermission,
      stageBlocked: l10n.voiceA11yStageMediaBlocked,
    );

    final Widget deafenButton = _VoiceControlCircle(
      size: buttonSize,
      color: isDeafened
          ? context.colors.statusDanger
          : context.colors.backgroundTertiary,
      tooltip: isDeafened ? l10n.voiceControlUndeafen : l10n.voiceControlDeafen,
      semanticLabel: l10n.voiceControlDeafen,
      icon: isDeafened
          ? FluxerIconsFill.headphonesSlash
          : PhosphorIconsFill.headphones,
      toggled: isDeafened,
      onPressed: () {
        onControlPressed(() {
          unawaited(ref.read(voiceSessionProvider.notifier).toggleSelfDeafen());
        });
      },
    );
    final Widget disconnectButton = _VoiceControlCircle(
      size: buttonSize,
      color: context.colors.statusDanger,
      tooltip: l10n.voiceControlDisconnect,
      icon: PhosphorIconsFill.phoneDisconnect,
      onPressed: () {
        unawaited(endPhoneVoiceCall(context: context, ref: ref));
      },
    );
    final Widget muteButton = _VoiceControlCircle(
      size: buttonSize,
      color: isMuted
          ? context.colors.statusDanger
          : context.colors.backgroundTertiary,
      tooltip: isMuted ? l10n.voiceControlUnmute : l10n.voiceControlMute,
      semanticLabel: l10n.voiceControlMute,
      icon: isMuted
          ? PhosphorIconsFill.microphoneSlash
          : PhosphorIconsFill.microphone,
      toggled: isMuted,
      onPressed: () {
        onControlPressed(() {
          unawaited(ref.read(voiceSessionProvider.notifier).toggleSelfMute());
        });
      },
    );
    final Widget videoButton = _VoiceControlCircle(
      size: buttonSize,
      color: isVideoOn
          ? context.colors.statusOnline
          : context.colors.backgroundTertiary,
      tooltip: videoBlocked ?? l10n.voiceControlVideo,
      semanticLabel: l10n.voiceControlVideo,
      semanticHint: videoBlocked,
      icon: PhosphorIconsFill.videoCamera,
      toggled: isVideoOn,
      onPressed: isConnected && videoBlocked == null
          ? () {
              onControlPressed(() {
                unawaited(
                  ref.read(voiceSessionProvider.notifier).toggleSelfVideo(),
                );
              });
            }
          : null,
    );
    final Widget screenShareButton = _VoiceControlCircle(
      size: buttonSize,
      color: isScreenSharing
          ? context.colors.statusOnline
          : context.colors.backgroundTertiary,
      tooltip: screenShareBlocked ?? l10n.voiceControlScreenShare,
      semanticLabel: l10n.voiceControlScreenShare,
      semanticHint: screenShareBlocked,
      icon: PhosphorIconsFill.monitor,
      toggled: isScreenSharing,
      onPressed: isConnected && screenShareBlocked == null
          ? () {
              onControlPressed(() {
                unawaited(startOrStopScreenShare(context, ref));
              });
            }
          : null,
    );
    final Widget soundboardButton = _VoiceControlCircle(
      size: buttonSize,
      color: context.colors.backgroundTertiary,
      tooltip: l10n.soundboardTitle,
      icon: PhosphorIconsFill.confetti,
      onPressed: () =>
          onControlPressed(() => unawaited(showSoundboardSheet(context))),
    );
    List<Widget> buttons(double spacing) {
      final SizedBox gap = SizedBox(width: spacing);
      if (stage == null) {
        return <Widget>[
          muteButton,
          gap,
          deafenButton,
          gap,
          videoButton,
          if (canScreenShare) ...<Widget>[gap, screenShareButton],
          if (hasSoundboard) ...<Widget>[gap, soundboardButton],
          gap,
          disconnectButton,
        ];
      }
      final Channel? channel = stageChannel;
      Widget stageRoleButton(BuildContext context, StageRoleControl control) {
        final bool? moveUp = control.moveUp;
        return _VoiceControlCircle(
          size: buttonSize,
          semanticEnabled: !control.disabled && !control.pending,
          semanticHint: control.disabled
              ? l10n.voiceA11yStageMediaBlocked
              : null,
          color: control.active
              ? context.colors.statusOnline
              : context.colors.backgroundTertiary,
          tooltip: control.label,
          icon: moveUp == null
              ? PhosphorIconsFill.handPalm
              : PhosphorIconsFill.user,
          badge: moveUp == null
              ? null
              : moveUp
              ? PhosphorIconsBold.arrowUp
              : PhosphorIconsBold.arrowDown,
          toggled: control.active,
          onPressed: control.pending
              ? null
              : () {
                  if (!control.disabled) {
                    onControlPressed(control.onPressed);
                  }
                },
        );
      }

      return <Widget>[
        VoiceStageControlSlot(shown: stageSpeaker, child: muteButton),
        VoiceStageControlSlot(shown: !stageSpeaker, child: deafenButton),
        VoiceStageControlSlot(
          shown: stageSpeaker,
          leadingGap: spacing,
          child: videoButton,
        ),
        if (canScreenShare)
          VoiceStageControlSlot(
            shown: stageSpeaker,
            leadingGap: spacing,
            child: screenShareButton,
          ),
        gap,
        VoiceStageRoleControls(stage: stage, builder: stageRoleButton),
        VoiceStageHandControls(
          stage: stage,
          leadingGap: spacing,
          builder: stageRoleButton,
        ),
        gap,
        if (channel == null)
          SizedBox.square(dimension: buttonSize)
        else
          Builder(
            builder: (BuildContext anchor) => _VoiceControlCircle(
              size: buttonSize,
              color: context.colors.backgroundTertiary,
              tooltip: l10n.stageMoreOptions,
              icon: PhosphorIconsBold.dotsThree,
              onPressed: () => unawaited(
                showVoiceStageMenu(
                  context,
                  ref,
                  channel: channel,
                  placement: StageMenuPlacement.bar,
                  anchor: voiceStageMenuAnchorOf(anchor),
                  deafenItem: true,
                ),
              ),
            ),
          ),
        gap,
        _VoiceControlCircle(
          size: buttonSize,
          color: context.colors.statusDanger,
          tooltip: l10n.voiceControlDisconnect,
          icon: PhosphorIconsFill.phoneDisconnect,
          onPressed: () => unawaited(leaveVoiceStageOrConfirm(context, ref)),
        ),
      ];
    }

    final Widget controls;
    if (isEmbedded && barInnerWidth != null && expansion != null) {
      const double embeddedHorizontalPadding = 10;
      final double rowWidth = barInnerWidth! - (embeddedHorizontalPadding * 2);
      final ({double sideInset, double spacing}) rowLayout =
          voiceChannelControlMorphingRowLayout(
            rowWidth: rowWidth,
            buttonCount: buttonCount,
            expansion: expansion!,
            buttonSize: buttonSize,
          );
      controls = Padding(
        padding: EdgeInsets.symmetric(horizontal: rowLayout.sideInset),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(children: buttons(rowLayout.spacing)),
        ),
      );
    } else {
      controls = Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: buttons(kVoiceControlGap),
      );
    }
    if (isEmbedded) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(
          10,
          kVoiceControlEmbeddedHandleGap,
          10,
          kVoiceControlEmbeddedBottomPadding,
        ),
        child: controls,
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: kVoiceControlBarVerticalPadding,
      ),
      child: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DecoratedBox(
            decoration: voiceChannelControlFloatingDecoration(
              context,
              borderRadius: BorderRadius.circular(36),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: kVoiceControlPillVerticalPadding,
              ),
              child: controls,
            ),
          ),
        ),
      ),
    );
  }
}

class _VoiceControlCircle extends StatefulWidget {
  const _VoiceControlCircle({
    required this.size,
    required this.color,
    required this.tooltip,
    required this.icon,
    required this.onPressed,
    this.toggled,
    this.semanticLabel,
    this.semanticHint,
    this.semanticEnabled,
    this.badge,
  });

  final double size;
  final Color color;
  final String tooltip;
  final PhosphorIconData icon;
  final PhosphorIconData? badge;
  final VoidCallback? onPressed;
  final bool? toggled;
  final String? semanticLabel;
  final String? semanticHint;
  final bool? semanticEnabled;

  @override
  State<_VoiceControlCircle> createState() => _VoiceControlCircleState();
}

class _VoiceControlCircleState extends State<_VoiceControlCircle> {
  static const double _kBadgeSize = 11;
  static const Duration _kPressDuration = Duration(milliseconds: 110);

  bool _pressed = false;
  bool _focused = false;

  void _setPressed(bool value) {
    if (widget.onPressed == null || _pressed == value) {
      return;
    }
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final bool enabled = widget.onPressed != null;
    final bool semanticEnabled = widget.semanticEnabled ?? enabled;
    final Widget circle = AnimatedScale(
      scale: _pressed ? 0.9 : 1,
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : _kPressDuration,
      curve: Curves.easeOut,
      child: AnimatedContainer(
        duration: context.motion.normal,
        curve: Curves.easeOut,
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: widget.color,
          shape: BoxShape.circle,
          border: _focused && enabled
              ? Border.all(color: context.colors.textPrimary, width: 2)
              : null,
        ),
        child: Center(
          child: ExcludeSemantics(
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                PhosphorIcon(
                  widget.icon,
                  size: 24,
                  color: context.colors.textPrimary.withValues(
                    alpha: enabled && semanticEnabled ? 1 : 0.45,
                  ),
                ),
                if (widget.badge case final PhosphorIconData badge)
                  PositionedDirectional(
                    bottom: -3,
                    end: -6,
                    child: PhosphorIcon(
                      badge,
                      size: _kBadgeSize,
                      color: context.colors.textPrimary,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    return Semantics(
      button: true,
      label: widget.semanticLabel ?? widget.tooltip,
      hint: widget.semanticHint,
      toggled: widget.toggled,
      enabled: semanticEnabled,
      child: Tooltip(
        message: widget.tooltip,
        excludeFromSemantics: true,
        child: FocusableActionDetector(
          enabled: enabled,
          includeFocusSemantics: false,
          onShowFocusHighlight: (bool value) {
            if (_focused != value) {
              setState(() => _focused = value);
            }
          },
          actions: <Type, Action<Intent>>{
            ActivateIntent: CallbackAction<ActivateIntent>(
              onInvoke: (ActivateIntent intent) {
                widget.onPressed?.call();
                return null;
              },
            ),
          },
          child: FluxerGestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: (_) => _setPressed(true),
            onTapUp: (_) => _setPressed(false),
            onTapCancel: () => _setPressed(false),
            onTap: widget.onPressed,
            child: circle,
          ),
        ),
      ),
    );
  }
}

class ChatButton extends ConsumerWidget {
  const ChatButton({
    required this.channelId,
    required this.channelName,
    super.key,
  });

  final String channelId;
  final String? channelName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool textChatSupported =
        ref.watch(voiceChannelTextChatSupportedProvider(channelId)).value ??
        false;
    if (!textChatSupported) {
      return const SizedBox.shrink();
    }
    final UnreadState? unread = ref
        .watch(channelUnreadProvider(channelId))
        .value;
    final String semanticsLabel = voiceChatAccessibilityLabel(
      l10n: l10n,
      unread: unread,
    );
    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        FluxerButton.circle(
          icon: PhosphorIconsFill.chatTeardrop,
          variant: FluxerButtonVariant.secondary,
          size: FluxerButtonSize.small,
          iconSize: 20,
          semanticLabel: semanticsLabel,
          onPressed: () {
            unawaited(
              showVoiceChannelChatSheet(
                context,
                channelId: channelId,
                channelName: channelName,
              ),
            );
          },
        ),
        VoiceChatUnreadBadge(channelId: channelId),
      ],
    );
  }
}
