import 'dart:async';

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

class VoiceVideoStatusOverlay extends StatelessWidget {
  const VoiceVideoStatusOverlay({
    required this.participant,
    required this.isScreenShare,
    this.centersProgress = false,
    super.key,
  });

  final VoiceMediaParticipant participant;
  final bool isScreenShare;
  final bool centersProgress;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: participant,
    builder: (BuildContext context, _) => switch (isScreenShare
        ? participant.screenShareTrack
        : participant.cameraTrack) {
      EngineVoiceVideo(:final EngineVideo video) => ListenableBuilder(
        listenable: video,
        builder: (BuildContext context, _) => IgnorePointer(
          child: _VideoStatus(
            key: ObjectKey(video),
            status: video.status,
            isOpening: isScreenShare && !video.hasPicture,
            centersProgress: centersProgress,
          ),
        ),
      ),
      _ => const SizedBox.shrink(),
    },
  );
}

class _VideoStatus extends StatelessWidget {
  const _VideoStatus({
    required this.status,
    required this.isOpening,
    required this.centersProgress,
    super.key,
  });

  static const double _kInset = 8;
  static const double _kSpinnerPadding = 6;

  final EngineVideoStatus status;
  final bool isOpening;
  final bool centersProgress;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return switch (status) {
      EngineVideoStatus.paused => _Notice(
        icon: PhosphorIconsFill.pause,
        message: l10n.voiceVideoPaused,
      ),
      EngineVideoStatus.undecodable => _Notice(
        icon: PhosphorIconsFill.warning,
        message: l10n.voiceVideoUndecodable,
      ),
      EngineVideoStatus.frozen => Align(
        alignment: centersProgress
            ? Alignment.center
            : AlignmentDirectional.topEnd,
        child: Semantics(
          liveRegion: true,
          label: l10n.voiceVideoFrozen,
          child: Container(
            margin: const EdgeInsets.all(_kInset),
            padding: const EdgeInsets.all(_kSpinnerPadding),
            decoration: BoxDecoration(
              color: _Notice._kScrim,
              borderRadius: context.layout.radiusMd,
            ),
            child: const ExcludeSemantics(
              child: FluxerLoadingSpinner(
                size: FluxerLoadingSpinnerSize.small,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
      EngineVideoStatus.playing => _Opening(
        isOpening: isOpening,
        isCentered: centersProgress,
      ),
    };
  }
}

class _Notice extends StatelessWidget {
  const _Notice({required this.icon, required this.message});

  static const Color _kScrim = Color(0xC7000000);
  static const double _kIconFraction = 0.18;
  static const double _kIconMin = 28;
  static const double _kIconMax = 56;
  static const double _kTextFraction = 0.07;
  static const double _kTextMin = 13;
  static const double _kTextMax = 20;
  static const double _kGapFraction = 0.05;
  static const double _kGapMin = 6;
  static const double _kGapMax = 12;
  static const double _kInset = 8;

  final PhosphorIconData icon;
  final String message;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (BuildContext context, BoxConstraints constraints) {
      final double height = constraints.maxHeight;
      return Semantics(
        liveRegion: true,
        child: ColoredBox(
          color: _kScrim,
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(_kInset),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: (height * _kGapFraction).clamp(_kGapMin, _kGapMax),
                children: <Widget>[
                  PhosphorIcon(
                    icon,
                    size: (height * _kIconFraction).clamp(_kIconMin, _kIconMax),
                    color: Colors.white,
                  ),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: context.textStyles.bodyMedium.copyWith(
                      color: Colors.white,
                      fontSize: (height * _kTextFraction).clamp(
                        _kTextMin,
                        _kTextMax,
                      ),
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

class _Opening extends StatefulWidget {
  const _Opening({required this.isOpening, required this.isCentered});

  final bool isOpening;
  final bool isCentered;

  @override
  State<_Opening> createState() => _OpeningState();
}

class _OpeningState extends State<_Opening> {
  static const Duration _kDelay = Duration(milliseconds: 400);
  static const double _kSize = 28;
  static const double _kIconSize = 16;
  static const double _kInset = 12;

  Timer? _timer;
  bool _late = false;

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(_Opening oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isOpening != widget.isOpening) {
      _sync();
    }
  }

  void _sync() {
    _timer?.cancel();
    _late = false;
    if (widget.isOpening) {
      _timer = Timer(_kDelay, () => setState(() => _late = true));
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_late) {
      return const SizedBox.shrink();
    }
    return Align(
      alignment: widget.isCentered
          ? Alignment.center
          : AlignmentDirectional.bottomEnd,
      child: Semantics(
        liveRegion: true,
        label: FluxerLocalizations.of(context).voiceVideoOpening,
        child: Container(
          width: _kSize,
          height: _kSize,
          margin: const EdgeInsets.all(_kInset),
          decoration: const BoxDecoration(
            color: _Notice._kScrim,
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: PhosphorIcon(
              PhosphorIconsBold.hourglassSimple,
              size: _kIconSize,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
