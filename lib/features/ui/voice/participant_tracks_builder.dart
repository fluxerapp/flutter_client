import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:livekit_client/livekit_client.dart';

class VoiceParticipantTracksBuilder extends StatefulWidget {
  const VoiceParticipantTracksBuilder({
    required this.participant,
    required this.isScreenShare,
    required this.builder,
    super.key,
  });

  final VoiceMediaParticipant participant;
  final bool isScreenShare;
  final Widget Function(
    BuildContext context,
    VoiceVideo? track,
    AudioTrack? audioTrack,
  )
  builder;

  @override
  State<VoiceParticipantTracksBuilder> createState() =>
      _VoiceParticipantTracksBuilderState();
}

class _VoiceParticipantTracksBuilderState
    extends State<VoiceParticipantTracksBuilder> {
  VoiceVideo? _track;
  AudioTrack? _audioTrack;
  bool _hasScreenShare = false;

  @override
  void initState() {
    super.initState();
    _readTracks();
    widget.participant.addListener(_onParticipantChanged);
  }

  @override
  void didUpdateWidget(covariant VoiceParticipantTracksBuilder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.participant, widget.participant)) {
      oldWidget.participant.removeListener(_onParticipantChanged);
      widget.participant.addListener(_onParticipantChanged);
    }
    _readTracks();
  }

  @override
  void dispose() {
    widget.participant.removeListener(_onParticipantChanged);
    super.dispose();
  }

  void _readTracks() {
    _track = _currentTrack();
    _audioTrack = _currentAudioTrack();
    _hasScreenShare = _currentHasScreenShare();
  }

  VoiceVideo? _currentTrack() {
    return widget.isScreenShare
        ? widget.participant.screenShareTrack
        : widget.participant.cameraTrack;
  }

  bool _currentHasScreenShare() =>
      widget.isScreenShare && widget.participant.hasScreenShare;

  AudioTrack? _currentAudioTrack() {
    return widget.isScreenShare
        ? widget.participant.screenShareAudioTrack
        : null;
  }

  void _onParticipantChanged() {
    if (_currentTrack() == _track &&
        _currentHasScreenShare() == _hasScreenShare &&
        identical(_currentAudioTrack(), _audioTrack)) {
      return;
    }
    setState(_readTracks);
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, _track, _audioTrack);
  }
}
