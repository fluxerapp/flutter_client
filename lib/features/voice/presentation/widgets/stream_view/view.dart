import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/providers/screen_reader_active_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_mode.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_panel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_call_data.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_card_slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/chat_pane.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/control_layer.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/flight.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/header.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/pane.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/participants_pane.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/surface.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/switcher.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_tile_aspect_host.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/stream_view_provider.dart';
import 'package:fluxer_app/features/voice/services/stream_rotation.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_tile.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/layout.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/layout_resolver.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/stop_watching.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/watch_layout.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart';

class VoiceStreamView extends StatelessWidget {
  const VoiceStreamView({
    required this.size,
    required this.mode,
    required this.tile,
    required this.participants,
    required this.call,
    required this.cardBuilder,
    required this.mediaKey,
    required this.entryRect,
    required this.exitRect,
    required this.closing,
    required this.onSettled,
    required this.onClosed,
    super.key,
  });

  final Size size;
  final StreamViewMode mode;
  final VoiceGridTile tile;
  final List<VoiceGridTile> participants;
  final VoiceGridCallData call;
  final VoiceGridCardBuilder cardBuilder;
  final Key mediaKey;
  final Rect? entryRect;
  final Rect? Function() exitRect;
  final bool closing;
  final VoidCallback onSettled;
  final VoidCallback onClosed;

  static const double _kFallbackAspect = 16 / 9;

  @override
  Widget build(BuildContext context) {
    return VoiceTouchTileAspectHost(
      participant: call.participantOf(tile),
      enabled: true,
      useStreamAspectRatio: true,
      refreshStats: call.isWatching(tile),
      builder: (BuildContext _, double? aspect) => Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? _) =>
            _StreamViewBody(
              view: this,
              aspect: aspect ?? _kFallbackAspect,
              layout: watchStreamViewLayout(
                context,
                ref,
                size: size,
                mode: mode,
                aspect: aspect ?? _kFallbackAspect,
              ),
            ),
      ),
    );
  }
}

class _StreamViewBody extends ConsumerStatefulWidget {
  const _StreamViewBody({
    required this.view,
    required this.aspect,
    required this.layout,
  });

  final VoiceStreamView view;
  final double aspect;
  final StreamViewLayout layout;

  @override
  ConsumerState<_StreamViewBody> createState() => _StreamViewBodyState();
}

class _StreamViewBodyState extends ConsumerState<_StreamViewBody>
    with SingleTickerProviderStateMixin {
  static final StreamRotation _rotation = StreamRotation();

  late final AnimationController _controller = AnimationController(
    vsync: this,
    value: 1,
  );
  late final StreamFlight _flight;
  late final CurvedAnimation _parts;
  late final VoiceCallOverlay _overlay;
  final FocusNode _titleFocus = FocusNode(debugLabel: 'stream-title');
  bool _entered = false;
  bool _switcherOpen = false;
  int _flightId = 0;

  StreamViewLayout get _layout => widget.layout;

  @override
  void initState() {
    super.initState();
    _overlay = ref.read(voiceCallOverlayProvider.notifier);
    final Rect? entry = widget.view.entryRect;
    _flight = StreamFlight(
      _controller,
      rect: entry == null ? _layout.video : _fitted(entry),
      presence: entry == null ? 1 : 0,
    );
    _parts = CurvedAnimation(
      parent: _flight.presenceAnimation,
      curve: const Interval(0.4, 1),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_entered) {
      _entered = true;
      _flyTo(_layout.video);
    }
  }

  @override
  void didUpdateWidget(_StreamViewBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.view.mode == StreamViewMode.full &&
        widget.view.mode != StreamViewMode.full) {
      _rotation.turnBack();
    }
    final bool closing = widget.view.closing;
    if (closing) {
      if (!oldWidget.view.closing) {
        _unpinSwitcher();
        _rotation.turnBack();
        _leave();
      }
      return;
    }
    if (oldWidget.view.closing) {
      _flyTo(_layout.video);
      return;
    }
    if (_flight.target == _layout.video) {
      return;
    }
    if (oldWidget.view.size != widget.view.size && !_controller.isAnimating) {
      _flightId++;
      _flight.jumpTo(_layout.video);
      _settle(_flightId);
      return;
    }
    _flyTo(_layout.video);
  }

  @override
  void dispose() {
    _rotation.turnBack();
    _unpinSwitcher();
    _parts.dispose();
    _controller.dispose();
    _titleFocus.dispose();
    super.dispose();
  }

  static Widget _onlyCurrent(Widget? current, List<Widget> _) =>
      current ?? const SizedBox.expand();

  Rect _fitted(Rect tile) {
    final double width = math.min(tile.width, tile.height * widget.aspect);
    return Rect.fromCenter(
      center: tile.center,
      width: width,
      height: width / widget.aspect,
    );
  }

  void _flyTo(Rect rect) {
    final int id = ++_flightId;
    _flight
        .flyTo(
          rect,
          duration: context.motion.slow,
          curve: context.motion.pushCurve,
        )
        .whenCompleteOrCancel(() => _settle(id));
  }

  void _settle(int id) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || id != _flightId || widget.view.closing) {
        return;
      }
      widget.view.onSettled();
      if (ref.read(screenReaderActiveProvider)) {
        _titleFocus.requestFocus();
      }
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _leave() {
    final int id = ++_flightId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || id != _flightId) {
        return;
      }
      final Rect? tile = widget.view.exitRect();
      _flight
          .flyTo(
            tile == null ? _flight.rect : _fitted(tile),
            duration: context.motion.slow,
            curve: context.motion.pushCurve,
            presence: 0,
          )
          .whenCompleteOrCancel(() {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted && id == _flightId) {
                widget.view.onClosed();
              }
            });
          });
    });
  }

  void _unpinSwitcher() {
    if (!_switcherOpen) {
      return;
    }
    _switcherOpen = false;
    final VoiceCallOverlay overlay = _overlay;
    scheduleMicrotask(() => overlay.setMenuPinned(value: false));
  }

  void _toggleSwitcher() {
    _overlay.setMenuPinned(value: !_switcherOpen);
    setState(() => _switcherOpen = !_switcherOpen);
  }

  void _closeSwitcher() {
    if (_switcherOpen) {
      _toggleSwitcher();
    }
  }

  void _toggleFullscreen() {
    if (widget.view.mode == StreamViewMode.full) {
      _exitFullscreen();
      return;
    }
    ref.read(streamViewProvider.notifier).hideParticipants();
    ref
        .read(voiceScreenShareFullscreenProvider.notifier)
        .expandTile(widget.view.tile.tileId);
    if (isPhoneVoiceOverlay(context) &&
        !isSidewaysPhone(context) &&
        !streamIsTall(widget.aspect)) {
      _rotation.turnSideways();
    }
  }

  void _exitFullscreen() {
    ref.read(streamViewProvider.notifier).open();
    ref
        .read(voiceScreenShareFullscreenProvider.notifier)
        .toggle(currentlyExpanded: true);
  }

  void _back() {
    _closeSwitcher();
    if (widget.view.mode == StreamViewMode.full) {
      _exitFullscreen();
      return;
    }
    ref.read(voiceScreenShareFullscreenProvider.notifier).leave();
    ref.read(streamViewProvider.notifier).close();
    _overlay.reveal();
  }

  void _stop(String name) {
    _closeSwitcher();
    stopWatchingStream(
      ref,
      FluxerLocalizations.of(context),
      tileId: widget.view.tile.tileId,
      name: name,
    );
    _overlay.reveal();
  }

  void _pick(String tileId) {
    _closeSwitcher();
    ref
        .read(voiceScreenShareWatchTileProvider.notifier)
        .setActiveTileId(tileId);
    _titleFocus.requestFocus();
  }

  void _tapStage() {
    if (_switcherOpen) {
      _closeSwitcher();
      return;
    }
    _overlay.toggle();
  }

  @override
  Widget build(BuildContext context) {
    final VoiceStreamView view = widget.view;
    final StreamViewLayout layout = _layout;
    final VoiceGridTile tile = view.tile;
    final VoiceState stream = tile.data.voice;
    final bool full = view.mode == StreamViewMode.full;
    final GuildUserDisplay? streamer = watchGuildScopedUserDisplay(
      ref: ref,
      userId: tile.data.userId,
      guildId: view.call.guildId,
      currentUserId: ref.watch(currentUserIdProvider),
    );
    final Rect? participants = layout.participants;
    final Rect? chat = layout.chat;
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        IgnorePointer(
          child: FadeTransition(
            opacity: _flight.presenceAnimation,
            child: AnimatedContainer(
              duration: context.motion.slow,
              color: full ? Colors.black : context.colors.chatBackground,
            ),
          ),
        ),
        FadeTransition(
          opacity: _parts,
          child: VoiceStreamPane(
            rect: participants,
            fromSide: layout.participantsInColumn,
            child: participants == null
                ? null
                : VoiceStreamParticipantsPane(
                    area: participants.size,
                    tiles: view.participants,
                    cardBuilder: view.cardBuilder,
                    inColumn: layout.participantsInColumn,
                  ),
          ),
        ),
        FadeTransition(
          opacity: _parts,
          child: VoiceStreamPane(
            rect: chat,
            fromSide: !layout.chatHidesCallBar,
            child: chat == null
                ? null
                : VoiceStreamChatPane(
                    channelId: view.call.channelId,
                    beside: !layout.chatHidesCallBar,
                    onClose: () => ref
                        .read(streamViewProvider.notifier)
                        .togglePanel(StreamViewPanel.chat),
                  ),
          ),
        ),
        VoiceStreamSurface(
          flight: _flight,
          stage: layout.stage,
          video: layout.video,
          child: FluxerGestureDetector(
            behavior: HitTestBehavior.opaque,
            excludeFromSemantics: true,
            onTap: _tapStage,
            child: AnimatedSwitcher(
              duration: context.motion.panel,
              layoutBuilder: _onlyCurrent,
              child: SizedBox.expand(
                key: ValueKey<String>(tile.tileId),
                child: view.cardBuilder(
                  tile,
                  VoiceGridCardSlot.stream(
                    size: layout.video.size,
                    mediaKey: view.mediaKey,
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            ignoring: view.closing,
            child: FadeTransition(
              opacity: _parts,
              child: VoiceStreamControlLayer(
                layout: layout,
                mode: view.mode,
                size: view.size,
                channelId: view.call.channelId,
                streamKey: _streamKey(view),
                header: VoiceStreamHeader(
                  stream: stream,
                  streamer: streamer,
                  filled: layout.headerOverVideo,
                  switcherOpen: _switcherOpen,
                  titleFocusNode: _titleFocus,
                  rect: layout.header,
                  space: view.size,
                  backLabel: full
                      ? FluxerLocalizations.of(
                          context,
                        ).voiceScreenShareExitFullscreenTooltip
                      : FluxerLocalizations.of(
                          context,
                        ).voicePipReturnToCallLabel,
                  onBack: _back,
                  onToggleSwitcher: _toggleSwitcher,
                  onStop: () =>
                      _stop(streamer?.displayName ?? tile.data.userId),
                ),
                onToggleFullscreen: layout.canFullscreen
                    ? _toggleFullscreen
                    : null,
              ),
            ),
          ),
        ),
        VoiceStreamSwitcherLayer(
          isOpen: _switcherOpen,
          header: layout.header,
          size: view.size,
          watchedTileId: tile.tileId,
          stream: stream,
          onPick: _pick,
          onClose: _closeSwitcher,
        ),
      ],
    );
  }

  String? _streamKey(VoiceStreamView view) {
    final VoiceMediaParticipant? participant = view.call.participantOf(
      view.tile,
    );
    return participant != null && participant.hasScreenShareAudio
        ? buildViewerStreamKey(
            voice: view.tile.data.voice,
            isScreenShareTile: true,
          )
        : null;
  }
}
