import 'package:fluxer_app/features/ui/voice/fluxer_live_badge.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_app/features/voice/utils/media/stream_info.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:livekit_client/livekit_client.dart';

typedef _ObservedShare = ({
  VoiceVideo? track,
  VideoDimensions? dimensions,
  bool isLive,
});

class VoiceStreamStatusBadge extends StatefulWidget {
  const VoiceStreamStatusBadge({
    required this.participant,
    required this.collectQuality,
    this.pollStats = true,
    super.key,
  });

  final VoiceMediaParticipant? participant;
  final bool collectQuality;
  final bool pollStats;

  @override
  State<VoiceStreamStatusBadge> createState() => _VoiceStreamStatusBadgeState();
}

class _VoiceStreamStatusBadgeState extends State<VoiceStreamStatusBadge> {
  static const double _kPadding = 6;
  static const double _kGap = 4;
  static const double _kMinWidth = 92;
  static const TextStyle _kTextStyle = TextStyle(
    color: Colors.white,
    fontSize: 10,
    fontWeight: FontWeight.w600,
    height: 1.2,
    fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
  );

  VoiceStreamQuality _quality = kEmptyVoiceStreamQuality;
  late final VoiceStreamStatsSubscription _stats = VoiceStreamStatsSubscription(
    _refresh,
  );
  _ObservedShare? _observed;

  @override
  void initState() {
    super.initState();
    _observed = _screenShare;
    widget.participant?.addListener(_onParticipantChanged);
    _syncStatsListener();
    _refresh();
  }

  @override
  void didUpdateWidget(VoiceStreamStatusBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    final bool participantChanged = oldWidget.participant != widget.participant;
    if (participantChanged) {
      oldWidget.participant?.removeListener(_onParticipantChanged);
      widget.participant?.addListener(_onParticipantChanged);
      _observed = _screenShare;
    }
    final bool collectChanged =
        oldWidget.collectQuality != widget.collectQuality;
    final bool pollChanged = oldWidget.pollStats != widget.pollStats;
    if (participantChanged || collectChanged || pollChanged) {
      _syncStatsListener();
    }
    if (participantChanged ||
        collectChanged ||
        (pollChanged && widget.pollStats)) {
      _refresh();
    }
  }

  @override
  void dispose() {
    _stats.dispose();
    widget.participant?.removeListener(_onParticipantChanged);
    super.dispose();
  }

  _ObservedShare get _screenShare => (
    track: widget.participant?.screenShareTrack,
    dimensions: widget.participant?.screenShareDimensions,
    isLive: widget.participant?.hasScreenShare ?? false,
  );

  void _syncStatsListener() {
    _stats.sync(
      widget.collectQuality && widget.pollStats
          ? widget.participant?.screenShareTrack?.webRtcTrack
          : null,
    );
  }

  void _onParticipantChanged() {
    final _ObservedShare screenShare = _screenShare;
    if (screenShare == _observed) {
      return;
    }
    _observed = screenShare;
    _syncStatsListener();
    _refresh();
  }

  void _refresh() {
    if (!mounted) {
      return;
    }
    final VoiceStreamQuality quality = widget.collectQuality
        ? voiceStreamQuality(widget.participant)
        : kEmptyVoiceStreamQuality;
    if (quality != _quality) {
      setState(() => _quality = quality);
    }
  }

  @override
  Widget build(BuildContext context) {
    const Widget liveBadge = FluxerLiveBadge(
      tone: FluxerLiveBadgeTone.voiceTile,
    );
    if (_quality.height <= 0) {
      return liveBadge;
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: _kGap,
      children: <Widget>[
        DecoratedBox(
          decoration: voiceTileHudChipDecoration(color: Colors.black),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: _kMinWidth,
              minHeight: kVoiceTileHudChipHeight,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: _kPadding),
              child: Center(
                heightFactor: 1,
                child: Text(
                  voiceStreamQualityLabel(
                    height: _quality.height,
                    fps: _quality.fps,
                  ),
                  style: _kTextStyle,
                ),
              ),
            ),
          ),
        ),
        liveBadge,
      ],
    );
  }
}
