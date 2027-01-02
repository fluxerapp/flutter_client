import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/channel_header.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/wallpaper/wallpaper_text_theme.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/utils/route_sync_guard.dart';
import 'package:fluxer_app/features/shell/navigation/chat_back.dart';
import 'package:fluxer_app/features/shell/navigation/invoke_shell_back.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/voice/call_page_layout.dart';
import 'package:fluxer_app/features/ui/voice/local_camera_orientation_sync.dart';
import 'package:fluxer_app/features/voice/domain/stage_panel_kind.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/channel_chat_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/channel_chat_surface.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/channel_join_empty_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/chat_unread_badge.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_corner_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_stage.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/focused_stream_volume/focused_stream_volume.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/participant_grid.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/surface/surface.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_viewers/focused_stream_info.dart';
import 'package:fluxer_app/features/voice/providers/channel_text_chat_provider.dart';
import 'package:fluxer_app/features/voice/providers/chat_panel_provider.dart';
import 'package:fluxer_app/features/voice/providers/desktop_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_panel_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_watch_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/channel_chat_jump.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';

class VoiceChannelPageView extends ConsumerStatefulWidget {
  const VoiceChannelPageView({
    required this.guildId,
    required this.channelId,
    this.messageId,
    super.key,
  });

  final String guildId;
  final String channelId;
  final String? messageId;

  @override
  ConsumerState<VoiceChannelPageView> createState() =>
      _VoiceChannelPageViewState();
}

const double _kDesktopChatPanelWidth = 360;
const Key kDesktopVoiceChatToggleKey = Key('desktop-voice-chat-toggle');

class _VoiceChannelPageViewState extends ConsumerState<VoiceChannelPageView> {
  bool _jumpSheetOpen = false;
  String? _openedUnconsumedJumpTarget;
  String? _chatJumpTarget;
  late final VoiceDesktopFullscreen _fullscreen;

  @override
  void initState() {
    super.initState();
    _fullscreen = ref.read(voiceDesktopFullscreenProvider.notifier);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _switchOverviewChannelIfNeeded();
    });
  }

  @override
  void dispose() {
    final VoiceDesktopFullscreen fullscreen = _fullscreen;
    unawaited(Future<void>.microtask(fullscreen.exit));
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant VoiceChannelPageView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.channelId != widget.channelId) {
      _openedUnconsumedJumpTarget = null;
      _chatJumpTarget = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _switchOverviewChannelIfNeeded();
      });
    }
  }

  void _switchOverviewChannelIfNeeded() {
    if (!mounted || !chatRouteShouldSync(context)) {
      return;
    }
    if (_resolvedJumpTarget(ref.read(channelJumpTargetLedgerProvider)) !=
        null) {
      return;
    }
    unawaited(
      ref
          .read(chatViewModelProvider.notifier)
          .switchChannel(widget.channelId, loadMessages: false),
    );
  }

  String? _resolvedJumpTarget(ChannelJumpTargetConsumption consumption) {
    return resolveVoiceChannelChatJumpTarget(
      channelId: widget.channelId,
      routeTarget: widget.messageId,
      consumption: consumption,
    );
  }

  bool get _isChatPanelOpen =>
      ref.watch(voiceChatPanelOpenProvider(widget.channelId));

  void _toggleDesktopChat() {
    if (ref.read(voiceChatPanelOpenProvider(widget.channelId))) {
      _closeDesktopChat();
      return;
    }
    ref.read(voiceChatPanelProvider.notifier).open(widget.channelId);
  }

  void _closeDesktopChat() {
    _chatJumpTarget = null;
    ref.read(voiceChatPanelProvider.notifier).close(widget.channelId);
  }

  void _openChatForJumpIfNeeded({
    required String? jumpTarget,
    required bool textChatSupported,
    required bool useDesktopChat,
    String? channelName,
    bool isStage = false,
  }) {
    if (jumpTarget == null) {
      _openedUnconsumedJumpTarget = null;
      return;
    }
    if (!textChatSupported || _openedUnconsumedJumpTarget == jumpTarget) {
      return;
    }
    _openedUnconsumedJumpTarget = jumpTarget;
    _chatJumpTarget = jumpTarget;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      if (!useDesktopChat) {
        if (_jumpSheetOpen) {
          return;
        }
        _jumpSheetOpen = true;
        unawaited(
          showVoiceChannelChatSheet(
            context,
            channelId: widget.channelId,
            channelName: channelName,
            targetMessageId: jumpTarget,
          ).whenComplete(() {
            _jumpSheetOpen = false;
          }),
        );
        return;
      }
      if (isStage) {
        ref
            .read(stagePanelsProvider.notifier)
            .open(widget.channelId, StagePanelKind.chat);
        return;
      }
      ref.read(voiceChatPanelProvider.notifier).open(widget.channelId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final Channel? channel =
        ref.watch(channelByIdProvider(widget.channelId)).value ??
        findChannelById(
          ref.read(channelListViewModelProvider),
          widget.channelId,
        );
    final String name = channel?.name ?? '';
    final bool isStage = channel?.type.isStage ?? false;
    if (isStage) {
      ref.watch(
        stageWatchSubscriptionProvider(widget.guildId, widget.channelId),
      );
    }
    final bool inThisChannel = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.isInVoice && s.channelId == widget.channelId,
      ),
    );
    final bool usePhoneVoiceOverlay = isHandheldVoiceOverlay(context);
    final bool textChatSupported =
        ref
            .watch(voiceChannelTextChatSupportedProvider(widget.channelId))
            .value ??
        false;
    final String? jumpTarget = ref.watch(
      channelJumpTargetLedgerProvider.select(_resolvedJumpTarget),
    );
    _openChatForJumpIfNeeded(
      jumpTarget: jumpTarget,
      textChatSupported: textChatSupported,
      useDesktopChat:
          !usePhoneVoiceOverlay && !(isStage && isMobileLayout(context)),
      channelName: name,
      isStage: isStage,
    );
    if (isStage && channel != null) {
      return ChatSurfaceTheme(
        builder: (BuildContext context) => _buildStage(
          channel: channel,
          connected: inThisChannel,
          phone: usePhoneVoiceOverlay,
          jumpTarget: jumpTarget,
        ),
      );
    }
    return ChatSurfaceTheme(
      builder: (BuildContext context) {
        final Widget content = inThisChannel
            ? _buildConnected(
                context,
                usePhoneVoiceOverlay: usePhoneVoiceOverlay,
                showChatToggle: !usePhoneVoiceOverlay && textChatSupported,
              )
            : _buildEmpty(channel: channel);
        if (usePhoneVoiceOverlay) {
          return content;
        }
        return _wrapWithDesktopChat(
          context,
          content: content,
          channelName: name,
          textChatSupported: textChatSupported,
          jumpTarget: jumpTarget,
          showFloatingToggle: !inThisChannel,
        );
      },
    );
  }

  Widget _wrapWithDesktopChat(
    BuildContext context, {
    required Widget content,
    required String channelName,
    required bool textChatSupported,
    required String? jumpTarget,
    required bool showFloatingToggle,
  }) {
    if (!textChatSupported) {
      return content;
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          child: Stack(
            children: <Widget>[
              content,
              if (showFloatingToggle)
                PositionedDirectional(
                  top: 12,
                  end: 12,
                  child: _DesktopVoiceChatToggle(
                    key: kDesktopVoiceChatToggleKey,
                    channelId: widget.channelId,
                    isOpen: _isChatPanelOpen,
                    onTap: _toggleDesktopChat,
                  ),
                ),
            ],
          ),
        ),
        if (_isChatPanelOpen && !ref.watch(voiceDesktopFullscreenProvider))
          _DesktopVoiceChatDock(
            channelId: widget.channelId,
            channelName: channelName,
            targetMessageId: jumpTarget ?? _chatJumpTarget,
            onClose: _closeDesktopChat,
          ),
      ],
    );
  }

  Widget _buildDesktopStage(
    BuildContext context, {
    required bool showChatToggle,
  }) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool fullScreen = ref.watch(voiceDesktopFullscreenProvider);
    final String? focusedStreamKey = watchFocusedRemoteStreamKey(ref);
    final Widget stage = VoiceDesktopStage(
      header: ChannelHeader(
        channelId: widget.channelId,
        forceVoiceCallStyle: true,
        callInfo: const VoiceFocusedStreamInfo(),
      ),
      cornerControls: <Widget>[
        if (focusedStreamKey != null)
          VoiceFocusedStreamVolumeControl(
            key: ValueKey<String>('focused-stream-volume-$focusedStreamKey'),
            streamKey: focusedStreamKey,
          ),
        if (showChatToggle && !fullScreen)
          _DesktopChatCornerButton(
            key: kDesktopVoiceChatToggleKey,
            channelId: widget.channelId,
            isOpen: _isChatPanelOpen,
            onPressed: _toggleDesktopChat,
          ),
        VoiceDesktopCornerButton(
          icon: fullScreen
              ? PhosphorIconsBold.cornersIn
              : PhosphorIconsBold.cornersOut,
          tooltip: fullScreen
              ? l10n.voiceScreenShareExitFullscreenTooltip
              : l10n.voiceScreenShareEnterFullscreenTooltip,
          toggled: fullScreen,
          onPressed: () => unawaited(_fullscreen.toggle()),
        ),
      ],
      child: RepaintBoundary(
        child: VoiceParticipantGrid(
          key: const ValueKey<String>('voice-participant-grid'),
          guildId: widget.guildId,
          channelId: widget.channelId,
        ),
      ),
    );
    if (!fullScreen) {
      return stage;
    }
    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            unawaited(_fullscreen.exit()),
      },
      child: Focus(autofocus: true, child: stage),
    );
  }

  Widget _buildStage({
    required Channel channel,
    required bool connected,
    required bool phone,
    required String? jumpTarget,
  }) {
    final bool mobile = phone || isMobileLayout(context);
    final bool fullScreen = ref.watch(voiceDesktopFullscreenProvider);
    final Widget surface = VoiceStageSurface(
      guildId: widget.guildId,
      channel: channel,
      connected: connected,
      mobile: mobile,
      onBack:
          mobile && showsChannelHeaderBackButton(context, ref, isThread: false)
          ? () => invokeShellBack(context, ref)
          : null,
      onOpenChat: mobile
          ? () => unawaited(
              showVoiceChannelChatSheet(
                context,
                channelId: widget.channelId,
                channelName: channel.name,
              ),
            )
          : null,
      cornerControls: <Widget>[
        if (!mobile && connected)
          VoiceDesktopCornerButton(
            icon: fullScreen
                ? PhosphorIconsBold.cornersIn
                : PhosphorIconsBold.cornersOut,
            tooltip: fullScreen
                ? FluxerLocalizations.of(context).stageExitFullScreen
                : FluxerLocalizations.of(context).stageFullScreen,
            toggled: fullScreen,
            onPressed: () => unawaited(_fullscreen.toggle()),
          ),
      ],
      chatTargetMessageId: jumpTarget,
      showControlStrip: !phone,
    );
    final bool streamExpanded =
        phone &&
        connected &&
        resolveVoiceScreenShareExpanded(
          watchedTileIds: ref.watch(voiceScreenShareWatchTileProvider),
          landscape: isSidewaysPhone(context),
          prefs: ref.watch(voiceScreenShareFullscreenProvider),
        );
    final Widget content = !connected
        ? surface
        : phone
        ? LocalCameraOrientationSync(
            child: VoiceCallMobilePageLayout(
              channelId: widget.channelId,
              hostsStream: streamExpanded,
              persistentControls: !streamExpanded,
              child: streamExpanded
                  ? RepaintBoundary(
                      child: VoiceParticipantGrid(
                        key: const ValueKey<String>('stage-fullscreen-grid'),
                        guildId: widget.guildId,
                        channelId: widget.channelId,
                        embedded: true,
                        hostsStream: true,
                      ),
                    )
                  : surface,
            ),
          )
        : LocalCameraOrientationSync(child: surface);
    if (!fullScreen) {
      return content;
    }
    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            unawaited(_fullscreen.exit()),
      },
      child: Focus(autofocus: true, child: content),
    );
  }

  Widget _buildEmpty({required Channel? channel}) {
    return VoiceChannelJoinEmptyState(
      guildId: widget.guildId,
      channelId: widget.channelId,
      channel: channel,
    );
  }

  Widget _buildConnected(
    BuildContext context, {
    required bool usePhoneVoiceOverlay,
    required bool showChatToggle,
  }) {
    return LocalCameraOrientationSync(
      child: ColoredBox(
        color: context.colors.chatBackground,
        child: usePhoneVoiceOverlay
            ? _buildPhone()
            : _buildDesktopStage(context, showChatToggle: showChatToggle),
      ),
    );
  }

  Widget _buildPhone() {
    return VoiceCallMobilePageLayout(
      channelId: widget.channelId,
      child: RepaintBoundary(
        child: VoiceParticipantGrid(
          key: const ValueKey<String>('voice-participant-grid'),
          guildId: widget.guildId,
          channelId: widget.channelId,
        ),
      ),
    );
  }
}

class _DesktopChatCornerButton extends ConsumerWidget {
  const _DesktopChatCornerButton({
    required this.channelId,
    required this.isOpen,
    required this.onPressed,
    super.key,
  });

  final String channelId;
  final bool isOpen;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return VoiceDesktopCornerButton(
      icon: PhosphorIconsFill.chatTeardrop,
      tooltip: l10n.voiceControlChat,
      semanticLabel: voiceChatAccessibilityLabel(
        l10n: l10n,
        unread: ref.watch(channelUnreadOrLastKnownProvider(channelId)),
      ),
      toggled: isOpen,
      onPressed: onPressed,
      badge: VoiceChatUnreadBadge(channelId: channelId),
    );
  }
}

class _DesktopVoiceChatToggle extends ConsumerWidget {
  const _DesktopVoiceChatToggle({
    required this.channelId,
    required this.isOpen,
    required this.onTap,
    super.key,
  });

  final String channelId;
  final bool isOpen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Semantics(
      button: true,
      label: voiceChatAccessibilityLabel(
        l10n: l10n,
        unread: ref.watch(channelUnreadOrLastKnownProvider(channelId)),
      ),
      toggled: isOpen,
      onTap: onTap,
      excludeSemantics: true,
      child: Tooltip(
        message: l10n.voiceControlChat,
        excludeFromSemantics: true,
        child: Material(
          color: isOpen
              ? context.colors.brandPrimary
              : context.colors.backgroundFloating.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(
                    child: PhosphorIcon(
                      PhosphorIconsFill.chatTeardrop,
                      size: 20,
                      color: context.colors.textPrimary,
                    ),
                  ),
                ),
                VoiceChatUnreadBadge(channelId: channelId),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DesktopVoiceChatDock extends StatelessWidget {
  const _DesktopVoiceChatDock({
    required this.channelId,
    required this.channelName,
    required this.onClose,
    this.targetMessageId,
  });

  final String channelId;
  final String channelName;
  final String? targetMessageId;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _kDesktopChatPanelWidth,
      decoration: BoxDecoration(
        color: context.colors.chatBackground,
        border: BorderDirectional(
          start: BorderSide(color: context.colors.borderColor),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 8, 10),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    channelName.isNotEmpty
                        ? channelName
                        : FluxerLocalizations.of(context).voiceControlChat,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.channelName.copyWith(
                      color: context.colors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  onPressed: onClose,
                  icon: PhosphorIcon(
                    PhosphorIconsBold.x,
                    size: 18,
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: VoiceChannelChatSurface(
              channelId: channelId,
              targetMessageId: targetMessageId,
              applyWallpaper: false,
              onClose: onClose,
            ),
          ),
        ],
      ),
    );
  }
}
