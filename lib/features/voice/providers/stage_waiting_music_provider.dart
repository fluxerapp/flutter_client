import 'dart:async';
import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/domain/stage_music_block.dart';
import 'package:fluxer_app/features/voice/domain/stage_waiting_music.dart';
import 'package:fluxer_app/features/voice/utils/stage/music_gain.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_waiting_music_provider.g.dart';

@Riverpod(keepAlive: true)
class StageWaitingMusicState extends _$StageWaitingMusicState {
  static const String _kAsset = 'sounds/stage-waiting.ogg';
  static const double _kSilentGain = kStageMusicSilentGain;
  static const Duration _kFadeIn = Duration(milliseconds: 1200);
  static const Duration _kFadeOut = Duration(milliseconds: 600);
  static const Duration _kVolumeGlide = Duration(milliseconds: 400);
  static const Duration _kRampStep = Duration(milliseconds: 16);
  static const int _kGlideTimeConstants = 5;

  AudioPlayer? _player;
  Timer? _ramp;
  bool _wanted = false;
  bool _playing = false;
  double _volume = 0;
  double _gain = _kSilentGain;
  int _generation = 0;

  @override
  StageWaitingMusic build() {
    ref.onDispose(_dispose);
    return const StageWaitingMusic();
  }

  void toggle() {
    if (state.blocked != null) {
      return;
    }
    state = StageWaitingMusic(
      autoOn: state.autoOn,
      choice: !state.on,
      connection: state.connection,
      blocked: state.blocked,
    );
  }

  void setConnection(
    String? connection, {
    required bool autoOn,
    required StageMusicBlock? blocked,
  }) {
    final bool changed = connection != state.connection;
    state = StageWaitingMusic(
      autoOn: autoOn,
      choice: changed ? null : state.choice,
      connection: connection,
      blocked: blocked,
    );
  }

  void sync({required bool wanted, required int outputVolumePercent}) {
    final double volume = stageMusicVolume(outputVolumePercent);
    if (volume != _volume) {
      _volume = volume;
      if (_playing && _wanted) {
        _glideTo(max(_kSilentGain, volume));
      }
    }
    if (wanted == _wanted) {
      return;
    }
    _wanted = wanted;
    _generation++;
    if (wanted) {
      unawaited(_start(_generation));
    } else {
      _stop(_generation);
    }
  }

  Future<void> _start(int generation) async {
    try {
      final AudioPlayer player = _player ??= AudioPlayer()
        ..positionUpdater = null;
      _ramp?.cancel();
      if (!_playing) {
        _gain = _kSilentGain;
        await player.setAudioContext(kSessionFeedbackSfxContext);
        await player.setReleaseMode(ReleaseMode.loop);
        await player.setVolume(_kSilentGain);
        if (generation != _generation) {
          return;
        }
        await player.play(AssetSource(_kAsset), volume: _kSilentGain);
        _playing = true;
      }
      if (generation != _generation) {
        return;
      }
      _rampTo(max(_kSilentGain, _volume), _kFadeIn);
    } on Object catch (error) {
      talker.debug('[Stage] waiting music failed to start: $error');
    }
  }

  void _stop(int generation) {
    if (!_playing) {
      return;
    }
    _rampTo(
      _kSilentGain,
      _kFadeOut,
      onDone: () {
        if (generation != _generation || !_playing) {
          return;
        }
        _playing = false;
        unawaited(_player?.stop());
      },
    );
  }

  void _rampTo(double target, Duration duration, {void Function()? onDone}) {
    final double from = _gain;
    _animate(
      (Duration elapsed) => (
        gain: stageMusicRampGain(
          from: from,
          target: target,
          elapsed: elapsed,
          duration: duration,
        ),
        done: elapsed >= duration,
      ),
      onDone: onDone,
    );
  }

  void _glideTo(double target) {
    final double from = _gain;
    _animate((Duration elapsed) {
      final bool done = elapsed >= _kVolumeGlide * _kGlideTimeConstants;
      return (
        gain: done
            ? target
            : stageMusicGlideGain(
                from: from,
                target: target,
                elapsed: elapsed,
                timeConstant: _kVolumeGlide,
              ),
        done: done,
      );
    });
  }

  void _animate(
    ({double gain, bool done}) Function(Duration elapsed) curve, {
    void Function()? onDone,
  }) {
    _ramp?.cancel();
    final Stopwatch clock = Stopwatch()..start();
    _ramp = Timer.periodic(_kRampStep, (Timer timer) {
      final ({double gain, bool done}) next = curve(clock.elapsed);
      _gain = next.gain;
      unawaited(_player?.setVolume(_gain.clamp(0.0, 1.0)));
      if (next.done) {
        timer.cancel();
        _ramp = null;
        onDone?.call();
      }
    });
  }

  void _dispose() {
    _ramp?.cancel();
    _ramp = null;
    final AudioPlayer? player = _player;
    _player = null;
    _playing = false;
    unawaited(player?.dispose());
  }
}
