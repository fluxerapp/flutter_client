import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/audio_level_meter.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/visualizer_level.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:livekit_client/livekit_client.dart';

const double _kMeterHeight = 24;

AudioTrack? _localMicrophoneTrack(Room? room) {
  final Track? track = room?.localParticipant
      ?.getTrackPublicationBySource(TrackSource.microphone)
      ?.track;
  return track is AudioTrack ? track : null;
}

class VoiceInputLevelMeter extends ConsumerStatefulWidget {
  const VoiceInputLevelMeter({super.key});

  @override
  ConsumerState<VoiceInputLevelMeter> createState() =>
      _VoiceInputLevelMeterState();
}

class _VoiceInputLevelMeterState extends ConsumerState<VoiceInputLevelMeter> {
  final ValueNotifier<double> _level = ValueNotifier<double>(0);
  AudioTrack? _track;
  AudioVisualizer? _visualizer;
  EventsListener<AudioVisualizerEvent>? _listener;
  int _generation = 0;
  Room? _room;
  ValueListenable<double>? _engineLevel;

  @override
  void initState() {
    super.initState();
    ref.listenManual<Room?>(
      voiceSessionProvider.select((VoiceSessionState s) => s.liveKitRoom),
      (Room? _, Room? room) => _bindRoom(room),
      fireImmediately: true,
    );
    ref.listenManual<ValueListenable<double>?>(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.engine?.call.inputLevel,
      ),
      (_, ValueListenable<double>? level) => _bindEngineLevel(level),
      fireImmediately: true,
    );
  }

  void _bindEngineLevel(ValueListenable<double>? level) {
    _engineLevel?.removeListener(_showEngineLevel);
    _engineLevel = level?..addListener(_showEngineLevel);
    _level.value = level?.value ?? 0;
  }

  void _showEngineLevel() => _level.value = _engineLevel?.value ?? 0;

  void _bindRoom(Room? room) {
    if (!identical(room, _room)) {
      _room?.removeListener(_handleRoomChanged);
      _room = room;
      room?.addListener(_handleRoomChanged);
    }
    _handleRoomChanged();
  }

  void _handleRoomChanged() {
    unawaited(_attach(_localMicrophoneTrack(_room)));
  }

  @override
  void dispose() {
    _engineLevel?.removeListener(_showEngineLevel);
    _room?.removeListener(_handleRoomChanged);
    _room = null;
    _generation++;
    unawaited(_teardown());
    _level.dispose();
    super.dispose();
  }

  Future<void> _teardown() async {
    final EventsListener<AudioVisualizerEvent>? listener = _listener;
    final AudioVisualizer? visualizer = _visualizer;
    _listener = null;
    _visualizer = null;
    await listener?.dispose();
    await visualizer?.stop();
    await visualizer?.dispose();
  }

  Future<void> _attach(AudioTrack? track) async {
    if (identical(track, _track)) {
      return;
    }
    _track = track;
    final int generation = ++_generation;
    await _teardown();
    if (!mounted) {
      return;
    }
    _level.value = 0;
    if (track == null) {
      return;
    }
    try {
      final AudioVisualizer visualizer = createVisualizer(
        track,
        options: const AudioVisualizerOptions(barCount: 8),
      );
      if (generation != _generation) {
        await visualizer.dispose();
        return;
      }
      _visualizer = visualizer;
      _listener = visualizer.createListener()
        ..on<AudioVisualizerEvent>((AudioVisualizerEvent event) {
          if (generation != _generation) {
            return;
          }
          _level.value = audioVisualizerPeak(event);
        });
      await visualizer.start();
    } on Object {
      if (generation == _generation) {
        _level.value = 0;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final String label = FluxerLocalizations.of(context).voiceMenuInputLevel;
    final bool inMenu = FluxerDesktopSurfaceScope.isMenu(context);
    return Semantics(
      container: true,
      child: Padding(
        padding: inMenu
            ? const EdgeInsets.symmetric(horizontal: 8, vertical: 6)
            : EdgeInsets.symmetric(
                horizontal: context.layout.groupRowInset,
                vertical: 12,
              ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            ExcludeSemantics(
              child: Text(
                label,
                style: inMenu
                    ? fluxerDesktopMenuLabelStyle(context).copyWith(
                        color: colors.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      )
                    : context.textStyles.username.copyWith(
                        color: colors.textPrimary,
                      ),
              ),
            ),
            const SizedBox(height: 4),
            ValueListenableBuilder<double>(
              valueListenable: _level,
              builder: (BuildContext context, double level, Widget? _) =>
                  AudioLevelMeter(
                    semanticLabel: label,
                    level: level,
                    height: _kMeterHeight,
                    inactiveColor: colors.backgroundModifierAccent,
                    inactiveBorderColor: colors.textPrimary.withValues(
                      alpha: 0.1,
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
