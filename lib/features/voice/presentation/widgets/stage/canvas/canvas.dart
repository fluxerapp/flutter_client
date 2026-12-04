import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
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
import 'package:fluxer_app/features/voice/domain/stage_section.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/audience_grid.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/compact_speaker_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/empty_row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/enter_fade.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/media_slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/section_heading.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/section_reveal.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/speaker_preview.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/speaker_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/start_row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/title_row.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_moderators_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_panel_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/layout.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageCanvas extends ConsumerStatefulWidget {
  const VoiceStageCanvas({
    required this.guildId,
    required this.channel,
    required this.mobile,
    this.media,
    this.mediaFilmstrip = false,
    super.key,
  });

  final String guildId;
  final Channel channel;
  final bool mobile;
  final Widget? media;
  final bool mediaFilmstrip;

  @override
  ConsumerState<VoiceStageCanvas> createState() => _VoiceStageCanvasState();
}

class _VoiceStageCanvasState extends ConsumerState<VoiceStageCanvas> {
  static const double _kNotLiveModeratorHeight = 112;

  final ScrollController _scroll = ScrollController();
  final GlobalKey _titleKey = GlobalKey();
  double? _titleHeight;
  Widget? _media;
  double _mediaHeight = 0;
  bool _mediaEntering = false;

  String get _channelId => widget.channel.id;

  @override
  void initState() {
    super.initState();
    _media = widget.media;
  }

  @override
  void didUpdateWidget(covariant VoiceStageCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    final Widget? media = widget.media;
    if (media == null) {
      if (_mediaEntering) {
        _mediaEntering = false;
        _media = null;
      }
      return;
    }
    if (_media == null) {
      _mediaEntering = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _mediaEntering) {
          setState(() => _mediaEntering = false);
        }
      });
    }
    _media = media;
  }

  void _onMediaSettled() {
    if (mounted && widget.media == null && _media != null) {
      setState(() => _media = null);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _measureTitle() {
    final RenderBox? box =
        _titleKey.currentContext?.findRenderObject() as RenderBox?;
    if (!mounted || box == null || !box.hasSize) {
      return;
    }
    final double height = box.size.height.ceilToDouble();
    if (height > 0 && height != _titleHeight) {
      setState(() => _titleHeight = height);
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String guildId = widget.guildId;
    final bool mobile = widget.mobile;
    final List<StageSpeaker> speakers = ref.watch(
      stageSpeakersProvider(guildId, _channelId),
    );
    final bool panelOpen =
        ref.watch(stageOpenPanelProvider(_channelId)) != null;
    final StageInstance? instance = ref.watch(
      stageInstanceProvider(_channelId),
    );
    final bool ended = ref.watch(stageHasEndedProvider(_channelId));
    final bool moderator = ref.watch(
      stagePermissionsProvider(_channelId).select((p) => p.canModerate),
    );
    final StageLiveCounts counts = ref.watch(
      stageLiveCountsProvider(guildId, _channelId),
    );
    final ({bool loaded, int count}) audience = ref.watch(
      stageAudienceListProvider(_channelId).select(
        (StageAudienceList? list) =>
            (loaded: list?.loaded ?? false, count: list?.count ?? 0),
      ),
    );
    final Set<String> speakerIds = <String>{
      for (final StageSpeaker s in speakers) s.userId,
    };
    final Map<String, bool> moderatorFlags =
        ref
            .watch(
              stageModeratorsProvider(
                guildId,
                _channelId,
                voiceParticipantUserIdsKey(speakerIds),
              ),
            )
            .value ??
        const <String, bool>{};
    bool isModerator(String userId) => moderatorFlags[userId] ?? false;
    final String? selfId = ref.watch(currentUserIdProvider);
    final bool speakersOpen = !ref.watch(
      stageSectionCollapsedProvider(_channelId, StageSection.speakers),
    );
    final bool audienceOpen = !ref.watch(
      stageSectionCollapsedProvider(_channelId, StageSection.audience),
    );
    final bool notLiveModerator = instance == null && moderator;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final StageLayoutMetrics metrics = resolveStageLayoutMetrics(
          containerWidth: constraints.maxWidth,
          mobile: mobile,
          speakerCount: speakers.length,
          panelOpen: panelOpen,
          titleHeight: _titleHeight,
          textScale: MediaQuery.textScalerOf(context).scale(14) / 14,
        );
        final int slots = audience.loaded
            ? audience.count
            : math.max(
                counts.listeners,
                math.max(audience.count, metrics.audienceColumns),
              );
        final bool mediaShown = widget.media != null;
        if (mediaShown) {
          _mediaHeight = stageMediaHeight(
            metrics: metrics,
            viewportHeight: constraints.maxHeight,
            filmstrip: widget.mediaFilmstrip,
          );
        }
        final double mediaHeight = mediaShown ? _mediaHeight : 0;
        final StageLayout layout = buildStageRows(
          metrics: metrics,
          mediaHeight: mediaHeight,
          speakerCount: notLiveModerator ? 0 : speakers.length,
          audienceSlots: slots,
          speakersOpen: speakersOpen || notLiveModerator,
          audienceOpen: audienceOpen,
          emptySpeakerHeight: notLiveModerator
              ? _kNotLiveModeratorHeight
              : metrics.speakerHeight,
        );
        final double speakerTop = layout.rows
            .firstWhere(
              (StageLayoutRow row) =>
                  row.kind == StageLayoutRowKind.speakerRow ||
                  row.kind == StageLayoutRowKind.speakerEmpty,
              orElse: () => layout.rows.first,
            )
            .top;
        WidgetsBinding.instance.addPostFrameCallback((_) => _measureTitle());
        final Duration move = context.motion.normal;
        final Curve curve = context.motion.emphasizedCurve;
        final List<Widget> children = <Widget>[];
        final Widget? media = _media;
        if (media != null) {
          final bool open = mediaShown && !_mediaEntering;
          children.add(
            AnimatedPositioned(
              key: const ValueKey<String>('media'),
              duration: move,
              curve: curve,
              top: stageMediaTop(metrics),
              left: metrics.padding,
              right: metrics.padding,
              height: open ? mediaHeight : 0,
              onEnd: _onMediaSettled,
              child: VoiceStageMediaSlot(
                height: _mediaHeight,
                visible: open,
                child: media,
              ),
            ),
          );
        }
        for (final StageLayoutRow row in layout.rows) {
          final Widget? child = switch (row.kind) {
            StageLayoutRowKind.title => KeyedSubtree(
              key: _titleKey,
              child: VoiceStageTitleRow(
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
                icon: PhosphorIconsFill.microphone,
                label: l10n.stageSpeakersHeading,
                count: counts.speakers,
                reserved: notLiveModerator,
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
                icon: PhosphorIconsFill.users,
                label: l10n.stageAudienceHeading,
                count: counts.listeners,
              ),
            ),
            StageLayoutRowKind.speakerEmpty when notLiveModerator =>
              VoiceStageStartRow(
                channel: widget.channel,
                speakerNames: <String>[
                  for (final StageSpeaker s in speakers) s.displayName,
                ],
              ),
            StageLayoutRowKind.speakerEmpty => VoiceStageEmptyRow(
              text: instance != null
                  ? l10n.stageNobodySpeaking
                  : ended
                  ? l10n.stageEndedEmpty
                  : l10n.stageWaitingToStart,
            ),
            StageLayoutRowKind.audienceEmpty => VoiceStageSectionReveal(
              visible: !row.collapsed,
              height: row.height,
              child: VoiceStageEmptyRow(text: l10n.stageNobodyListening),
            ),
            StageLayoutRowKind.audienceGrid => VoiceStageSectionReveal(
              visible: !row.collapsed,
              height: row.height,
              child: VoiceStageAudienceGrid(
                guildId: guildId,
                channelId: _channelId,
                scroll: _scroll,
                metrics: metrics,
                top: row.top,
                slots: slots,
                viewportHeight: constraints.maxHeight,
                speakerIds: speakerIds,
                selfId: selfId,
              ),
            ),
            StageLayoutRowKind.speakerRow => null,
          };
          if (child == null) {
            continue;
          }
          children.add(
            AnimatedPositioned(
              key: ValueKey<String>(row.key),
              duration: move,
              curve: curve,
              top: row.top,
              left: 0,
              right: 0,
              height: row.kind == StageLayoutRowKind.title
                  ? null
                  : row.collapsed
                  ? 0
                  : row.height,
              child: child,
            ),
          );
        }
        if (!notLiveModerator && speakersOpen) {
          for (int index = 0; index < speakers.length; index++) {
            final StageSpeaker speaker = speakers[index];
            final Rect rect = placeStageSpeaker(
              metrics: metrics,
              firstRowTop: speakerTop,
              index: index,
              count: speakers.length,
            );
            children.add(
              AnimatedPositioned.fromRect(
                key: ValueKey<String>('speaker-${speaker.identity}'),
                duration: move,
                curve: curve,
                rect: rect,
                child: VoiceStageEnterFade(
                  child: metrics.mobile
                      ? VoiceStageCompactSpeakerTile(
                          guildId: guildId,
                          channelId: _channelId,
                          speaker: speaker,
                          moderator: isModerator(speaker.userId),
                          isSelf: speaker.userId == selfId,
                        )
                      : VoiceStageSpeakerTile(
                          guildId: guildId,
                          channelId: _channelId,
                          speaker: speaker,
                          height: rect.height,
                          moderator: isModerator(speaker.userId),
                          isSelf: speaker.userId == selfId,
                        ),
                ),
              ),
            );
          }
        }
        return ColoredBox(
          color: context.colors.backgroundPrimary,
          child: FluxerSmoothScrollbar(
            controller: _scroll,
            child: SingleChildScrollView(
              controller: _scroll,
              child: SizedBox(
                height: layout.height + MediaQuery.paddingOf(context).bottom,
                width: constraints.maxWidth,
                child: Stack(clipBehavior: Clip.none, children: children),
              ),
            ),
          ),
        );
      },
    );
  }
}
