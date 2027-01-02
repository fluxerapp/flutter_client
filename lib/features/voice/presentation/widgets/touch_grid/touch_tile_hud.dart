import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/ui/voice/voice_tile_metrics.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_visibility.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_tile_actions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/hud_stream_status_badge.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/participant_card_data.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/stream_status_badge.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_viewers/viewers_pill.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_tile_aspect_host.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_tile_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_tile_controls.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_tile_devices_chip.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_tile_nameplate.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceTouchTileHud extends StatelessWidget {
  const VoiceTouchTileHud({
    required this.data,
    required this.actions,
    super.key,
  });

  final VoiceParticipantCardData data;
  final VoiceGridTileActions actions;

  static const double _kInset = 8;
  static const double _kCompactWidth = 240;
  static const double _kControlsWidthMin = 132;
  static const double _kGap = 4;

  @override
  Widget build(BuildContext context) {
    return VoiceTouchTileAspectHost(
      participant: data.participant,
      enabled:
          data.slot.fillContainer &&
          (data.embedded
              ? data.isScreenShare
              : data.isScreenShare
              ? data.isFullscreen
              : data.voice.selfVideo),
      useStreamAspectRatio:
          data.isScreenShare && (data.isFullscreen || data.embedded),
      refreshStats: data.isWatching,
      builder: (BuildContext _, double? aspectRatio) => LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final Size size = constraints.biggest;
          final Rect frame = aspectRatio != null && aspectRatio > 0
              ? voiceTileContainContentRect(
                  containerSize: size,
                  contentAspectRatio: aspectRatio,
                )
              : Offset.zero & size;
          return Stack(
            children: <Widget>[
              Positioned.fromRect(
                rect: frame,
                child: _buildHud(
                  context,
                  inset: frame.width >= _kControlsWidthMin
                      ? _kInset
                      : voiceTileMetricsForSize(frame.size).inset,
                  showsControls:
                      !data.opensStreamView &&
                      frame.width >= _kControlsWidthMin,
                  compact:
                      data.embedded &&
                      !data.isFullscreen &&
                      frame.width < _kCompactWidth,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBadges(Widget status) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.end,
    spacing: _kGap,
    children: <Widget>[
      status,
      VoiceStreamViewersPill(stream: data.voice, dense: true),
    ],
  );

  Widget _buildHud(
    BuildContext context, {
    required double inset,
    required bool compact,
    required bool showsControls,
  }) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        if (data.isScreenShare)
          PositionedDirectional(
            top: inset,
            end: inset,
            child: data.isFullscreen
                ? VoiceHudVisibility(
                    child: _buildBadges(
                      VoiceHudStreamStatusBadge(
                        participant: data.participant,
                        collectQuality: data.isWatching,
                      ),
                    ),
                  )
                : _buildBadges(
                    VoiceStreamStatusBadge(
                      participant: data.participant,
                      collectQuality: data.isWatching,
                    ),
                  ),
          ),
        Positioned.fill(
          child: _HudLabels(
            staysVisible: data.slot.isFilmstrip && !data.slot.size.isEmpty,
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                if (data.canStopWatching && !data.opensStreamView)
                  PositionedDirectional(
                    top: inset,
                    start: inset,
                    child: VoiceTouchTileButton(
                      tooltip: l10n.voiceStopWatchingCurrentStreamTooltip,
                      icon: PhosphorIconsFill.eyeSlash,
                      label: compact ? null : l10n.voiceStopWatching,
                      onPressed: () => actions.stopWatching(data.tile),
                    ),
                  ),
                if (data.tile.extraDeviceCount > 0)
                  PositionedDirectional(
                    top: inset,
                    start: inset,
                    child: FluxerGestureDetector(
                      onTap: () => actions.toggleDevices(data.tile),
                      child: VoiceTouchTileDevicesChip(
                        count: data.tile.extraDeviceCount,
                      ),
                    ),
                  ),
                if (!compact)
                  PositionedDirectional(
                    start: _kInset,
                    end:
                        _kInset +
                        (showsControls
                            ? VoiceTouchTileControls.widthFor(data) + _kGap
                            : 0),
                    bottom: _kInset,
                    child: VoiceTouchTileNameplate(
                      voice: data.voice,
                      display: data.display,
                    ),
                  ),
                if (!data.slot.isFilmstrip && showsControls)
                  PositionedDirectional(
                    end: inset,
                    bottom: inset,
                    child: VoiceTouchTileControls(data: data, actions: actions),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HudLabels extends StatelessWidget {
  const _HudLabels({required this.staysVisible, required this.child});

  final bool staysVisible;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      staysVisible ? child : VoiceHudVisibility(child: child);
}
