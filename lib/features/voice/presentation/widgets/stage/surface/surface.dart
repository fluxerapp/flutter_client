import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/ui/background/starfield_dark_theme.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_panel_kind.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_control_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_corner_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_stage.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/stage_hud_item.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/canvas.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/waiting.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/chat_panel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/strip.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/header/header.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pip_slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/prejoin/prejoin.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/panel.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_panel_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/hud.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class VoiceStageSurface extends ConsumerStatefulWidget {
  static const Color kCanvas = Color(0xFF000000);

  const VoiceStageSurface({
    required this.guildId,
    required this.channel,
    required this.connected,
    required this.mobile,
    this.onBack,
    this.onOpenChat,
    this.chatTargetMessageId,
    this.showControlStrip = true,
    this.cornerControls = const <Widget>[],
    super.key,
  });

  final String guildId;
  final Channel channel;
  final bool connected;
  final bool mobile;
  final VoidCallback? onBack;
  final VoidCallback? onOpenChat;
  final String? chatTargetMessageId;
  final bool showControlStrip;
  final List<Widget> cornerControls;

  @override
  ConsumerState<VoiceStageSurface> createState() => _VoiceStageSurfaceState();
}

class _VoiceStageSurfaceState extends ConsumerState<VoiceStageSurface> {
  static const double _kRequestsWidth = 340;
  static const double _kChatMinWidth = 360;
  static const double _kChatMaxWidth = 900;
  static const double _kChatDefaultWidth = 450;
  static const double _kChatFloorWidth = 280;
  static const double _kChatMainReserve = 320;
  static const double _kChatViewportShare = 0.6;
  static const double _kHandleWidth = 8;
  static const double _kCornerBottom = 12;
  static const double _kCornerLiftedBottom = 88;
  static const double _kCornerInsetShare = 0.02;

  double? _chatWidth;
  double _dragStartWidth = 0;
  double _dragDelta = 0;

  String get _channelId => widget.channel.id;

  double _storedChatWidth() {
    final double? cached = _chatWidth;
    if (cached != null) {
      return cached;
    }
    final double? stored = ref
        .read(localSettingsStoreProvider)
        .readAccount(
          LocalSettingKeys.stageChatPanelWidth,
          userId: readAccountUserId(ref),
        );
    return _clampChatWidth(stored ?? _kChatDefaultWidth);
  }

  double _clampChatWidth(double width) =>
      width.clamp(_kChatMinWidth, _kChatMaxWidth).roundToDouble();

  double _chatMaxWidth(double available) => math.min(
    MediaQuery.sizeOf(context).width * _kChatViewportShare,
    math.max(_kChatFloorWidth, available - _kChatMainReserve),
  );

  void _onDragStart(double rendered) {
    _dragStartWidth = math.min(_storedChatWidth(), rendered);
    _dragDelta = 0;
  }

  void _onDragUpdate(DragUpdateDetails details) {
    final double sign = Directionality.of(context) == TextDirection.rtl
        ? 1
        : -1;
    _dragDelta += details.delta.dx * sign;
    setState(() => _chatWidth = _clampChatWidth(_dragStartWidth + _dragDelta));
  }

  void _onDragEnd() {
    final double? width = _chatWidth;
    if (width == null) {
      return;
    }
    ref
        .read(localSettingsStoreProvider)
        .writeAccount(
          LocalSettingKeys.stageChatPanelWidth,
          width,
          userId: readAccountUserId(ref),
        );
  }

  void _notePointer(PointerDeviceKind kind) => ref
      .read(voiceCallOverlayProvider.notifier)
      .notePointerActivity(kind: kind);

  @override
  Widget build(BuildContext context) {
    final bool mobile = widget.mobile;
    final StagePanelKind? panel = mobile
        ? null
        : ref.watch(stageOpenPanelProvider(_channelId));
    final bool hidesStage = ref.watch(stageHidesStageProvider(_channelId));
    final StageInstance? shown = ref.watch(
      stageShownInstanceProvider(_channelId),
    );
    final StageRole role = ref.watch(
      stageSelfRoleProvider(widget.guildId, _channelId),
    );
    final bool moderator = ref.watch(
      stagePermissionsProvider(_channelId).select((p) => p.canModerate),
    );
    final bool stage = widget.connected && !hidesStage;
    final bool waiting =
        stage && shown == null && role != StageRole.speaker && !moderator;
    final bool desktopPointer = usesDesktopPointerUi(context);
    final bool hudPinned =
        !desktopPointer ||
        isStageHudPinned(mobile: mobile, shownInstance: shown, role: role);
    final bool tracksPointer = stage && desktopPointer;
    final Widget body = !stage
        ? VoiceStagePrejoin(
            guildId: widget.guildId,
            channel: widget.channel,
            mobile: mobile,
          )
        : waiting
        ? VoiceStagePipSlot(
            child: VoiceStageWaiting(
              guildId: widget.guildId,
              channel: widget.channel,
            ),
          )
        : VoiceStageCanvas(
            guildId: widget.guildId,
            channel: widget.channel,
            mobile: mobile,
          );
    final bool corners =
        stage && widget.showControlStrip && widget.cornerControls.isNotEmpty;
    final Widget column = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        VoiceStageHeader(
          channel: widget.channel,
          mobile: mobile,
          onBack: widget.onBack,
          onOpenChat: widget.onOpenChat,
          hudPinned: hudPinned,
        ),
        Expanded(child: body),
        if (stage && widget.showControlStrip)
          VoiceStageControlStrip(hudPinned: hudPinned),
      ],
    );
    Widget main = StarfieldDarkTheme(
      child: ColoredBox(
        color: VoiceStageSurface.kCanvas,
        child: corners
            ? LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) =>
                    Stack(
                      children: <Widget>[
                        Positioned.fill(child: column),
                        PositionedDirectional(
                          end: (constraints.maxWidth * _kCornerInsetShare)
                              .clamp(
                                VoiceDesktopStage.kCornerMinInset,
                                VoiceDesktopStage.kCornerMaxInset,
                              ),
                          bottom:
                              _cornerBottom(constraints.maxWidth) +
                              MediaQuery.paddingOf(context).bottom,
                          child: VoiceDesktopStageHudItem(
                            pinned: hudPinned,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              spacing: context.layout.s2,
                              children: widget.cornerControls,
                            ),
                          ),
                        ),
                      ],
                    ),
              )
            : column,
      ),
    );
    if (tracksPointer) {
      main = MouseRegion(
        onEnter: (PointerEnterEvent event) => _notePointer(event.kind),
        onHover: (PointerHoverEvent event) => _notePointer(event.kind),
        onExit: (PointerExitEvent event) => ref
            .read(voiceCallOverlayProvider.notifier)
            .notePointerExit(kind: event.kind),
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (PointerDownEvent event) => _notePointer(event.kind),
          child: main,
        ),
      );
    }
    if (panel == null) {
      return main;
    }
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool chat = panel == StagePanelKind.chat;
        final double width = chat
            ? math.min(_storedChatWidth(), _chatMaxWidth(constraints.maxWidth))
            : _kRequestsWidth;
        return Stack(
          children: <Widget>[
            Positioned.fill(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Expanded(child: main),
                  _panel(context, panel: panel, width: width),
                ],
              ),
            ),
            if (chat)
              PositionedDirectional(
                end: width - _kHandleWidth / 2,
                top: 0,
                bottom: 0,
                width: _kHandleWidth,
                child: MouseRegion(
                  cursor: SystemMouseCursors.resizeColumn,
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    excludeFromSemantics: true,
                    onHorizontalDragStart: (_) => _onDragStart(width),
                    onHorizontalDragUpdate: _onDragUpdate,
                    onHorizontalDragEnd: (_) => _onDragEnd(),
                    onHorizontalDragCancel: _onDragEnd,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  double _cornerBottom(double width) {
    final int count = widget.cornerControls.length;
    final double cornerWidth =
        count * VoiceDesktopCornerButton.kSize +
        (count - 1) * VoiceDesktopStage.kCornerGap;
    final double end = (width * _kCornerInsetShare).clamp(
      VoiceDesktopStage.kCornerMinInset,
      VoiceDesktopStage.kCornerMaxInset,
    );
    final double free =
        (width - VoiceDesktopControlBar.stageMaxWidthOf(context)) / 2;
    return free < cornerWidth + end + VoiceDesktopStage.kCornerGap
        ? _kCornerLiftedBottom
        : _kCornerBottom;
  }

  Widget _panel(
    BuildContext context, {
    required StagePanelKind panel,
    required double width,
  }) {
    final bool light = Theme.of(context).brightness == Brightness.light;
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: light
            ? context.colors.backgroundPrimary
            : context.colors.backgroundSecondary,
        border: BorderDirectional(
          start: BorderSide(color: context.colors.backgroundModifierAccent),
        ),
      ),
      child: switch (panel) {
        StagePanelKind.requests => VoiceStageRequestsPanel(
          channel: widget.channel,
        ),
        StagePanelKind.chat => VoiceStageChatPanel(
          channel: widget.channel,
          targetMessageId: widget.chatTargetMessageId,
        ),
      },
    );
  }
}
