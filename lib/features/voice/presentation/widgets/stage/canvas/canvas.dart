import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/ui/scroller/fluxer_smooth_scrollbar.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_layout.dart';
import 'package:fluxer_app/features/voice/domain/stage_layout_metrics.dart';
import 'package:fluxer_app/features/voice/domain/stage_layout_row.dart';
import 'package:fluxer_app/features/voice/domain/stage_layout_row_kind.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_counts.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_section.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/domain/stage_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_stage.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/audience_grid.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/compact_speaker_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/empty_row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/filmstrip.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/media_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/section_heading.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/speaker_preview.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/speaker_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/start_prompt.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/title_row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/invite_strip.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pip_slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/surface/surface.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_moderators_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_panel_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_display_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/stage/layout.dart';
import 'package:fluxer_app/features/voice/utils/stage/tiles.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class VoiceStageCanvas extends ConsumerStatefulWidget {
  const VoiceStageCanvas({
    required this.guildId,
    required this.channel,
    required this.mobile,
    super.key,
  });

  final String guildId;
  final Channel channel;
  final bool mobile;

  @override
  ConsumerState<VoiceStageCanvas> createState() => _VoiceStageCanvasState();
}

class _VoiceStageCanvasState extends ConsumerState<VoiceStageCanvas> {
  static const double _kNoticeHeight = 56;
  static const double _kMobileNoticeHeight = 96;
  static const double _kNoticeGap = 8;
  static const double _kMediaAspect = 16 / 9;
  static const double _kStartPromptBottom = 12;
  static const double _kEdgeFadeHeight =
      VoiceDesktopStage.kEdgeGradientExtension;
  static const Duration _kEdgeFade = Duration(milliseconds: 120);

  final ScrollController _scroll = ScrollController();
  final GlobalKey _titleKey = GlobalKey();
  final GlobalKey _noticeKey = GlobalKey();
  double? _titleHeight;
  double? _noticeHeight;
  bool _fadeTop = false;
  bool _fadeBottom = false;

  String get _channelId => widget.channel.id;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  double? _measure(GlobalKey key) {
    final RenderBox? box = key.currentContext?.findRenderObject() as RenderBox?;
    if (!mounted || box == null || !box.hasSize) {
      return null;
    }
    final double height = box.size.height.ceilToDouble();
    return height > 0 ? height : null;
  }

  void _measureMobileRows() {
    final double? title = _measure(_titleKey);
    final double? notice = _measure(_noticeKey);
    final bool titleChanged = title != null && title != _titleHeight;
    final bool noticeChanged = notice != null && notice != _noticeHeight;
    if (titleChanged || noticeChanged) {
      setState(() {
        _titleHeight = title ?? _titleHeight;
        _noticeHeight = notice ?? _noticeHeight;
      });
    }
  }

  bool _onScrollMetrics(ScrollMetrics metrics) {
    final bool top = metrics.pixels > 0;
    final bool bottom = metrics.pixels < metrics.maxScrollExtent - 1;
    if (top != _fadeTop || bottom != _fadeBottom) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _fadeTop = top;
            _fadeBottom = bottom;
          });
        }
      });
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String guildId = widget.guildId;
    final bool mobile = widget.mobile;
    final List<StageSpeaker> speakers = ref.watch(
      stageSpeakersProvider(guildId, _channelId),
    );
    final String? selfId = ref.watch(currentUserIdProvider);
    final bool showOwnCamera = ref.watch(
      voiceCallDisplayPreferencesProvider.select(
        (VoiceCallDisplayPreferencesState s) => s.showOwnCamera,
      ),
    );
    final List<StageTile> tiles = buildStageTiles(
      speakers,
      hiddenCameraUserId: showOwnCamera ? null : selfId,
    );
    final String? pinnedTileId = ref.watch(
      voiceCallLayoutProvider.select(
        (VoiceCallLayoutState s) => s.pinnedTileId,
      ),
    );
    StageTile? focusedTile;
    for (final StageTile tile in tiles) {
      if (isFocusedStageTile(tile, pinnedTileId)) {
        focusedTile = tile;
        break;
      }
    }
    final bool pinned = focusedTile != null;
    final List<StageTile> mediaTiles = <StageTile>[
      for (final StageTile tile in tiles)
        if (tile.tileId != null) tile,
    ];
    final bool docked = !usesDesktopPointerUi(context) && mediaTiles.length > 1;
    if (docked) {
      focusedTile ??= autoStageFocusTile(
        tiles,
        watchedTileIds: ref.watch(voiceScreenShareWatchTileProvider),
        currentUserId: selfId,
      );
    }
    final List<StageTile> stripTiles = <StageTile>[
      if (docked)
        for (final StageTile tile in mediaTiles)
          if (tile.key != focusedTile?.key) tile,
    ];
    final Set<String> stripKeys = <String>{
      for (final StageTile tile in stripTiles) tile.key,
    };
    final List<StageTile> gridTiles = <StageTile>[
      for (final StageTile tile in tiles)
        if (tile.key != focusedTile?.key && !stripKeys.contains(tile.key)) tile,
    ];
    final bool focused = focusedTile != null;
    final bool compact = mobile && !stageTilesHaveMedia(tiles);
    final bool panelOpen =
        ref.watch(stageOpenPanelProvider(_channelId)) != null;
    final StageInstance? instance = ref.watch(
      stageShownInstanceProvider(_channelId),
    );
    final bool ended = ref.watch(stageHasEndedProvider(_channelId));
    final bool moderator = ref.watch(
      stagePermissionsProvider(_channelId).select((p) => p.canModerate),
    );
    final bool connected = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.isInVoice && s.channelId == _channelId,
      ),
    );
    final StageLiveCounts counts = ref.watch(
      stageLiveCountsProvider(guildId, _channelId),
    );
    final ({bool loaded, int count}) audience = ref.watch(
      stageAudienceViewProvider(_channelId).select(
        (StageAudienceList? list) =>
            (loaded: list?.loaded ?? false, count: list?.count ?? 0),
      ),
    );
    final Map<String, bool> moderatorFlags =
        ref
            .watch(
              stageModeratorsProvider(
                guildId,
                _channelId,
                voiceParticipantUserIdsKey(<String>{
                  for (final StageSpeaker s in speakers) s.userId,
                }),
              ),
            )
            .value ??
        const <String, bool>{};
    bool isModerator(String userId) => moderatorFlags[userId] ?? false;
    final bool invited =
        ref.watch(stageSelfRoleProvider(guildId, _channelId)) ==
        StageRole.invited;
    final TextScaler textScaler = MediaQuery.textScalerOf(context);
    final double noticeHeight = invited
        ? (mobile
              ? (_noticeHeight ??
                        textScaler.scale(_kMobileNoticeHeight - _kNoticeGap)) +
                    _kNoticeGap
              : _kNoticeHeight)
        : 0;
    final bool startPrompt = instance == null && moderator && connected;
    final bool speakersOpen = !ref.watch(
      stageSectionCollapsedProvider(_channelId, StageSection.speakers),
    );
    final bool audienceOpen = !ref.watch(
      stageSectionCollapsedProvider(_channelId, StageSection.audience),
    );
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double viewportHeight = constraints.maxHeight;
        final StageLayoutMetrics metrics = resolveStageLayoutMetrics(
          containerWidth: constraints.maxWidth,
          mobile: mobile,
          speakerCount: gridTiles.length,
          panelOpen: panelOpen,
          titleHeight: _titleHeight,
          compact: compact,
          focused: focused,
          viewportHeight: viewportHeight,
          textScale: textScaler.scale(14) / 14,
        );
        final int slots = audience.loaded
            ? audience.count
            : math.max(
                counts.listeners,
                math.max(audience.count, metrics.audienceColumns),
              );
        final double focusHeight = focused
            ? stageFocusHeightFor(
                metrics: metrics,
                viewportHeight: viewportHeight,
                noticeHeight: noticeHeight,
                filmstrip: docked,
              )
            : 0;
        final StageLayout layout = buildStageRows(
          metrics: metrics,
          focusHeight: focusHeight,
          speakerCount: gridTiles.length,
          audienceSlots: slots,
          speakersOpen: speakersOpen,
          audienceOpen: audienceOpen,
          noticeHeight: noticeHeight,
          bottomReserve: startPrompt
              ? VoiceStageStartPrompt.reserveFor(textScaler)
              : 0,
        );
        double speakerTop = 0;
        for (final StageLayoutRow row in layout.rows) {
          if (row.kind == StageLayoutRowKind.speakerRow ||
              row.kind == StageLayoutRowKind.speakerEmpty) {
            speakerTop = row.top;
            break;
          }
        }
        if (mobile) {
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => _measureMobileRows(),
          );
        }
        final List<Widget> children = <Widget>[];
        Rect? pipTarget;
        void notePipTarget(Rect rect) =>
            pipTarget = pipTarget?.expandToInclude(rect) ?? rect;
        for (final StageLayoutRow row in layout.rows) {
          if (row.collapsed) {
            continue;
          }
          final Widget child = switch (row.kind) {
            StageLayoutRowKind.title => KeyedSubtree(
              key: _titleKey,
              child: VoiceStageTitleRow(
                guildId: guildId,
                channelId: _channelId,
              ),
            ),
            StageLayoutRowKind.notice => KeyedSubtree(
              key: _noticeKey,
              child: VoiceStageInviteStrip(
                guildId: guildId,
                channelId: _channelId,
                mobile: mobile,
              ),
            ),
            StageLayoutRowKind.speakersHeading => Padding(
              padding: EdgeInsets.symmetric(horizontal: metrics.padding),
              child: VoiceStageSectionHeading(
                channelId: _channelId,
                section: StageSection.speakers,
                label: l10n.stageSpeakersHeading,
                count: counts.speakers,
                preview: VoiceStageSpeakerPreview(
                  avatars: <Widget>[
                    for (final StageSpeaker s in speakers)
                      FluxerAvatar.user(
                        userId: s.userId,
                        imageUrl: s.avatarUrl,
                        fallbackText: s.displayName,
                        avatarColor: s.avatarColor,
                        size: 24,
                        showStatus: false,
                      ),
                  ],
                ),
              ),
            ),
            StageLayoutRowKind.audienceHeading => Padding(
              padding: EdgeInsets.symmetric(horizontal: metrics.padding),
              child: VoiceStageSectionHeading(
                channelId: _channelId,
                section: StageSection.audience,
                label: l10n.stageAudienceHeading,
                count: counts.listeners,
              ),
            ),
            StageLayoutRowKind.speakerEmpty => VoiceStageEmptyRow(
              text: instance != null
                  ? l10n.stageNobodySpeaking
                  : ended
                  ? l10n.stageEndedEmpty
                  : l10n.stageWaitingToStart,
            ),
            StageLayoutRowKind.audienceEmpty => VoiceStageEmptyRow(
              text: l10n.stageNobodyListening,
              start: true,
            ),
            StageLayoutRowKind.audienceGrid => VoiceStageAudienceGrid(
              guildId: guildId,
              channelId: _channelId,
              scroll: _scroll,
              metrics: metrics,
              top: row.top,
              slots: slots,
              viewportHeight: viewportHeight,
              selfId: selfId,
            ),
            StageLayoutRowKind.speakerRow => const SizedBox.shrink(),
          };
          if (row.kind == StageLayoutRowKind.speakerRow) {
            continue;
          }
          if (row.kind == StageLayoutRowKind.speakerEmpty) {
            notePipTarget(
              Rect.fromLTWH(0, row.top, constraints.maxWidth, row.height),
            );
          }
          children.add(
            Positioned(
              key: ValueKey<String>(row.key),
              top: row.top,
              left: 0,
              right: 0,
              height:
                  row.kind == StageLayoutRowKind.title ||
                      (mobile && row.kind == StageLayoutRowKind.notice)
                  ? null
                  : row.height,
              child: child,
            ),
          );
        }
        final StageTile? focusTile = focusedTile;
        if (focusTile != null) {
          final Rect rect = placeStageFocus(
            metrics: metrics,
            focusHeight: focusHeight,
            noticeHeight: noticeHeight,
            aspect: _kMediaAspect,
            filmstrip: docked,
          );
          notePipTarget(rect);
          children.add(
            Positioned.fromRect(
              key: ValueKey<String>('tile-${focusTile.key}'),
              rect: rect,
              child: _tile(
                focusTile,
                rect: rect,
                metrics: metrics,
                focused: true,
                unfocusable: pinned,
                moderator: isModerator(focusTile.speaker.userId),
                selfId: selfId,
              ),
            ),
          );
        }
        if (stripTiles.isNotEmpty) {
          final Rect rect = placeStageFilmstrip(
            metrics: metrics,
            focusHeight: focusHeight,
            noticeHeight: noticeHeight,
          );
          notePipTarget(rect);
          children.add(
            Positioned.fromRect(
              key: const ValueKey<String>('filmstrip'),
              rect: rect,
              child: VoiceStageFilmstrip(
                guildId: guildId,
                channelId: _channelId,
                tiles: stripTiles,
                height: rect.height,
                edgePadding: metrics.padding,
                isModerator: isModerator,
              ),
            ),
          );
        }
        if (speakersOpen) {
          for (int index = 0; index < gridTiles.length; index++) {
            final StageTile tile = gridTiles[index];
            final Rect rect = placeStageSpeaker(
              metrics: metrics,
              firstRowTop: speakerTop,
              index: index,
              count: gridTiles.length,
            );
            notePipTarget(rect);
            children.add(
              Positioned.fromRect(
                key: ValueKey<String>('tile-${tile.key}'),
                rect: rect,
                child: _tile(
                  tile,
                  rect: rect,
                  metrics: metrics,
                  focused: false,
                  moderator: isModerator(tile.speaker.userId),
                  selfId: selfId,
                ),
              ),
            );
          }
        }
        children.insert(
          0,
          Positioned.fromRect(
            key: const ValueKey<String>('pip-target'),
            rect:
                pipTarget ??
                Rect.fromLTWH(0, 0, constraints.maxWidth, viewportHeight),
            child: const IgnorePointer(
              child: VoiceStagePipSlot(child: SizedBox.expand()),
            ),
          ),
        );
        return ColoredBox(
          color: VoiceStageSurface.kCanvas,
          child: Stack(
            children: <Widget>[
              Positioned.fill(
                child: NotificationListener<ScrollMetricsNotification>(
                  onNotification: (ScrollMetricsNotification n) =>
                      _onScrollMetrics(n.metrics),
                  child: NotificationListener<ScrollUpdateNotification>(
                    onNotification: (ScrollUpdateNotification n) =>
                        _onScrollMetrics(n.metrics),
                    child: FluxerSmoothScrollbar(
                      controller: _scroll,
                      child: SingleChildScrollView(
                        controller: _scroll,
                        child: SizedBox(
                          height:
                              layout.height +
                              MediaQuery.paddingOf(context).bottom,
                          width: constraints.maxWidth,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: children,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              _edgeFade(top: true, visible: _fadeTop),
              _edgeFade(top: false, visible: _fadeBottom),
              if (startPrompt)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom:
                      _kStartPromptBottom +
                      MediaQuery.paddingOf(context).bottom,
                  child: VoiceStageStartPrompt(channel: widget.channel),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _edgeFade({required bool top, required bool visible}) {
    return Positioned(
      left: 0,
      right: 0,
      top: top ? 0 : null,
      bottom: top ? null : 0,
      height: _kEdgeFadeHeight,
      child: IgnorePointer(
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : _kEdgeFade,
          curve: Curves.easeOut,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: top
                  ? VoiceDesktopStage.kHeaderGradient
                  : VoiceDesktopStage.kFooterGradient,
            ),
          ),
        ),
      ),
    );
  }

  Widget _tile(
    StageTile tile, {
    required Rect rect,
    required StageLayoutMetrics metrics,
    required bool focused,
    required bool moderator,
    required String? selfId,
    bool unfocusable = true,
  }) {
    if (tile.tileId != null) {
      return VoiceStageMediaTile(
        guildId: widget.guildId,
        channelId: _channelId,
        tile: tile,
        size: rect.size,
        focused: focused,
        unfocusable: unfocusable,
        moderator: moderator,
      );
    }
    if (metrics.compact) {
      return VoiceStageCompactSpeakerTile(
        guildId: widget.guildId,
        channelId: _channelId,
        speaker: tile.speaker,
        moderator: moderator,
        isSelf: tile.speaker.userId == selfId,
      );
    }
    return VoiceStageSpeakerTile(
      guildId: widget.guildId,
      channelId: _channelId,
      speaker: tile.speaker,
      height: rect.height,
      moderator: moderator,
      isSelf: tile.speaker.userId == selfId,
    );
  }
}
