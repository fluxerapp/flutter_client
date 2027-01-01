import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/app_media_audio_session.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/effects_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/listener_prefs_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/muted_provider.dart';
import 'package:fluxer_app/features/soundboard/utils/gain.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:path_provider/path_provider.dart';

const int _kCachedClips = 32;
const int _kMaxConcurrentSounds = 3;
const Duration _kEffectPadding = Duration(milliseconds: 80);
const Duration _kDownloadTimeout = Duration(seconds: 15);

abstract interface class SoundPlayback {
  Future<void> get ended;

  void setGain(double gain);

  void stop();
}

typedef SoundLoader = Future<SoundClip?> Function(String url);
typedef SoundOutput = SoundPlayback? Function(SoundClip clip, double gain);

final soundLoaderProvider = Provider<SoundLoader>((Ref ref) {
  final Dio dio = Dio(
    BaseOptions(
      connectTimeout: _kDownloadTimeout,
      receiveTimeout: _kDownloadTimeout,
    ),
  );
  ref.onDispose(dio.close);
  return (String url) async {
    final Response<Uint8List> response = await dio.get<Uint8List>(
      url,
      options: Options(responseType: ResponseType.bytes),
    );
    final Uint8List? bytes = response.data;
    return bytes == null ? null : await SoundClip.decode(bytes);
  };
});

final soundOutputProvider = Provider<SoundOutput>(
  (Ref ref) => (SoundClip clip, double gain) {
    final EngineSound? sound = ref
        .read(voiceSessionProvider)
        .engine
        ?.playSound(clip, gain: gain);
    return sound == null ? _DevicePlayback(clip, gain) : _EnginePlayback(sound);
  },
);

final soundboardPlaybackProvider = Provider<SoundboardPlayback>((Ref ref) {
  final SoundboardPlayback playback = SoundboardPlayback(ref.container);
  ref.onDispose(playback.dispose);
  return playback;
});

class SoundboardPlayback {
  SoundboardPlayback(this._container) {
    _subscriptions = <ProviderSubscription<Object?>>[
      _container.listen(soundboardCallProvider, (_, _) => _refresh()),
      _container.listen(soundboardListenerPrefsProvider, (_, _) => _refresh()),
      _container.listen(soundPreferencesProvider, (_, _) => _refresh()),
      _container.listen(streamerModeProvider, (_, _) => _refresh()),
      _container.listen(voiceSettingsProvider, (_, _) => _refresh()),
      _container.listen(activeSelfVoiceStateProvider, (_, _) => _refresh()),
    ];
  }

  final ProviderContainer _container;
  late final List<ProviderSubscription<Object?>> _subscriptions;
  final LinkedHashMap<String, SoundClip> _clips =
      LinkedHashMap<String, SoundClip>();
  final Map<String, Future<SoundClip?>> _downloads =
      <String, Future<SoundClip?>>{};
  final Map<String, _Effect> _effects = <String, _Effect>{};

  Future<SoundPlayback?> preview(String soundId, double volume) async {
    final SoundClip? clip = await _load(soundId);
    return clip == null ? null : previewClip(clip, volume);
  }

  SoundPlayback? previewClip(SoundClip clip, double volume) =>
      _container.read(soundOutputProvider)(clip, _gain(volume));

  Future<void> handleEffect(VoiceChannelEffectSendEvent event) async {
    final String? soundId = event.soundId;
    if (soundId == null || !_isAudible(event)) {
      return;
    }
    final SoundClip? clip = await _load(soundId);
    if (clip == null || !_isAudible(event)) {
      return;
    }
    _effects.remove(event.userId)?.stop();
    if (_effects.length >= _kMaxConcurrentSounds) {
      return;
    }
    final SoundPlayback? playback = previewClip(clip, event.soundVolume);
    if (playback == null) {
      return;
    }
    final SoundEffects effects = _container.read(soundEffectsProvider.notifier);
    final _Effect effect = _Effect(
      event: event,
      playback: playback,
      token: effects.show(event.userId, event.emoji),
    );
    _effects[event.userId] = effect;
    await Future.any(<Future<void>>[
      Future<void>.delayed(clip.duration + _kEffectPadding),
      effect.stopped.future,
    ]);
    if (identical(_effects[event.userId], effect)) {
      _effects.remove(event.userId);
    }
    effects.clear(event.userId, effect.token);
  }

  void _refresh() {
    for (final _Effect effect in _effects.values) {
      if (_isAudible(effect.event)) {
        effect.playback.setGain(_gain(effect.event.soundVolume));
      } else {
        effect.stop();
      }
    }
  }

  bool _isAudible(VoiceChannelEffectSendEvent event) {
    final VoiceState? self = _container.read(activeSelfVoiceStateProvider);
    final SoundboardListenerPrefs prefs = _container.read(
      soundboardListenerPrefsProvider,
    );
    final bool own = event.userId == _container.read(currentUserIdProvider);
    final bool entranceAllowed =
        event.animationType == null ||
        !_container.read(soundPreferencesProvider).allSoundsDisabled &&
            (own || prefs.playOthersEntranceSounds);
    return _container.read(soundboardCallProvider) == event.channelId &&
        !_container.read(soundboardMutedProvider(event.userId)) &&
        !(self?.selfDeaf ?? false) &&
        !(self?.deaf ?? false) &&
        !_container.read(streamerModeProvider).shouldDisableSounds &&
        entranceAllowed;
  }

  double _gain(double soundVolume) => soundGain(
    soundVolume: soundVolume,
    soundboardVolume: _container.read(soundboardListenerPrefsProvider).volume,
    outputVolume: _container.read(voiceSettingsProvider).outputVolume,
    masterVolume: _container.read(soundPreferencesProvider).masterVolume,
  );

  Future<SoundClip?> _load(String soundId) async {
    final SoundClip? cached = _clips.remove(soundId);
    return cached == null
        ? await (_downloads[soundId] ??= _download(soundId))
        : _clips[soundId] = cached;
  }

  Future<SoundClip?> _download(String soundId) async {
    try {
      final String media = _container.read(instanceMediaBaseUrlProvider);
      final SoundClip? clip = await _container.read(soundLoaderProvider)(
        '$media/soundboard-sounds/$soundId',
      );
      if (clip != null) {
        _clips[soundId] = clip;
        if (_clips.length > _kCachedClips) {
          _clips.remove(_clips.keys.first);
        }
      }
      return clip;
    } on Object catch (error) {
      talker.warning('[Soundboard] Could not load sound $soundId: $error');
      return null;
    } finally {
      unawaited(_downloads.remove(soundId));
    }
  }

  void dispose() {
    for (final ProviderSubscription<Object?> subscription in _subscriptions) {
      subscription.close();
    }
    for (final _Effect effect in _effects.values) {
      effect.stop();
    }
  }
}

class _Effect {
  _Effect({required this.event, required this.playback, required this.token});

  final VoiceChannelEffectSendEvent event;
  final SoundPlayback playback;
  final int token;
  final Completer<void> stopped = Completer<void>();

  void stop() {
    if (!stopped.isCompleted) {
      playback.stop();
      stopped.complete();
    }
  }
}

class _EnginePlayback implements SoundPlayback {
  _EnginePlayback(this._sound);

  final EngineSound _sound;

  @override
  Future<void> get ended => _sound.ended;

  @override
  void setGain(double gain) => _sound.setGain(gain);

  @override
  void stop() => _sound.stop();
}

class _DevicePlayback implements SoundPlayback {
  _DevicePlayback(SoundClip clip, double gain) {
    unawaited(_play(clip, gain));
  }

  final AudioPlayer _player = AudioPlayer();
  final Completer<void> _ended = Completer<void>();

  @override
  Future<void> get ended => _ended.future;

  Future<void> _play(SoundClip clip, double gain) async {
    Directory? folder;
    bool restores = false;
    final StreamSubscription<void> completion = _player.onPlayerComplete.listen(
      (_) => _finish(),
    );
    try {
      folder = await (await getTemporaryDirectory()).createTemp('sound');
      final File file = File('${folder.path}/sound.wav');
      await file.writeAsBytes(clip.toWav());
      restores = await applyAudioPlayerContext(
        _player,
        kSessionFeedbackSfxContext,
      );
      await _player.setVolume(gain.clamp(0, 1).toDouble());
      if (!_ended.isCompleted) {
        await _player.play(DeviceFileSource(file.path));
        await ended;
      }
    } on Object catch (error) {
      talker.debug('[Soundboard] Could not play a sound: $error');
    }
    _finish();
    await completion.cancel();
    await _player.dispose();
    if (restores) {
      await AppMediaAudioSession.instance.restoreAfterSfx();
    }
    await folder?.delete(recursive: true);
  }

  void _finish() {
    if (!_ended.isCompleted) {
      _ended.complete();
    }
  }

  @override
  void setGain(double gain) =>
      unawaited(_player.setVolume(gain.clamp(0, 1).toDouble()));

  @override
  void stop() => _finish();
}
