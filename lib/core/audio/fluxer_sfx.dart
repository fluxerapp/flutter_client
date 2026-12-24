import 'dart:async';

import 'package:audio_session/audio_session.dart' as audio_session;
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/audio/app_audio_session_restore.dart';
import 'package:fluxer_app/core/audio/app_media_audio_session.dart';
import 'package:fluxer_app/core/audio/chat_attachment/audio_session.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/notifications/system_notification_sound_policy.dart';

const double _kDefaultSfxVolume = 0.4;

final AudioContext kNotificationSfxContext = AudioContext(
  android: const AudioContextAndroid(
    contentType: AndroidContentType.sonification,
    usageType: AndroidUsageType.notification,
    audioFocus: AndroidAudioFocus.none,
  ),
  iOS: AudioContextIOS(category: AVAudioSessionCategory.ambient),
);

final AudioContext kSessionFeedbackSfxContext = AudioContext(
  android: const AudioContextAndroid(
    contentType: AndroidContentType.sonification,
    usageType: AndroidUsageType.assistanceSonification,
    audioFocus: AndroidAudioFocus.none,
  ),
  iOS: AudioContextIOS(
    options: const <AVAudioSessionOptions>{AVAudioSessionOptions.mixWithOthers},
  ),
);

final AudioContext kIncomingRingLoopContext = AudioContext(
  android: const AudioContextAndroid(
    contentType: AndroidContentType.sonification,
    usageType: AndroidUsageType.notificationRingtone,
    audioFocus: AndroidAudioFocus.gainTransient,
  ),
  iOS: AudioContextIOS(category: AVAudioSessionCategory.ambient),
);

AudioContext audioContextForSfxClip(
  FluxerSfxClip clip, {
  required bool ignoreRingerPolicy,
  required bool isIncomingRingLoop,
}) {
  if (isIncomingRingLoop) {
    return kIncomingRingLoopContext;
  }
  if (ignoreRingerPolicy || !clip.respectsRinger) {
    return kSessionFeedbackSfxContext;
  }
  return kNotificationSfxContext;
}

bool usesRingerRespectingAudioContext(AudioContext context) {
  return context == kNotificationSfxContext ||
      context == kIncomingRingLoopContext;
}

bool get _isIOS => defaultTargetPlatform == TargetPlatform.iOS;

Future<void> prepareRingerRespectingAudioSession() async {
  if (!_isIOS) {
    return;
  }
  if (voiceCallOwnsAudioSession()) {
    return;
  }
  try {
    final audio_session.AudioSession session =
        await audio_session.AudioSession.instance;
    await session.configure(kRingerRespectingSfxAudioSessionConfig);
    await session.setActive(true);
  } on Object {
    return;
  }
}

class FluxerSFX {
  FluxerSFX({
    AudioPlayer? loopPlayer,
    AudioPlayer? oneShotPlayer,
    Future<void> Function()? restoreAfterNotification,
    void Function()? onSfxCategoryApplied,
  }) : _loopPlayer = loopPlayer ?? AudioPlayer(),
       _oneShotPlayer = oneShotPlayer ?? AudioPlayer(),
       _restoreAfterNotification =
           restoreAfterNotification ??
           AppMediaAudioSession.instance.restoreAfterSfx,
       _onSfxCategoryApplied =
           onSfxCategoryApplied ??
           AppMediaAudioSession.instance.markSfxCategoryApplied {
    _loopPlayer.positionUpdater = null;
    _oneShotPlayer.positionUpdater = null;
  }

  final AudioPlayer _loopPlayer;
  final AudioPlayer _oneShotPlayer;
  final Future<void> Function() _restoreAfterNotification;
  final void Function() _onSfxCategoryApplied;
  FluxerSfxClip? _activeLoopClip;
  bool _loopPlaybackActive = false;
  AudioContext? _lastOneShotContext;
  AudioContext? _lastLoopContext;
  FluxerSfxClip? _loadedOneShotClip;
  double? _oneShotVolume;
  int _oneShotGeneration = 0;
  int _loopGeneration = 0;

  Future<void> playOneShot(
    FluxerSfxClip clip, {
    double volume = _kDefaultSfxVolume,
    bool ignoreRingerPolicy = false,
  }) async {
    try {
      final AudioContext context = audioContextForSfxClip(
        clip,
        ignoreRingerPolicy: ignoreRingerPolicy,
        isIncomingRingLoop: false,
      );
      final int generation = ++_oneShotGeneration;
      final bool restoreAfter = await _applyOneShotAudioContext(context);
      await _loadOneShot(clip);
      final double clampedVolume = _clampVolume(volume);
      if (_oneShotVolume != clampedVolume) {
        await _oneShotPlayer.setVolume(clampedVolume);
        _oneShotVolume = clampedVolume;
      }
      await _oneShotPlayer.resume();
      if (restoreAfter) {
        unawaited(_restoreAfterNotificationCompletes(generation));
      }
    } on Object {
      return;
    }
  }

  Future<bool> startLoop(
    FluxerSfxClip clip, {
    double volume = _kDefaultSfxVolume,
  }) async {
    if (_activeLoopClip == clip && _loopPlaybackActive) {
      try {
        await _loopPlayer.setVolume(_clampVolume(volume));
      } on Object {
        return false;
      }
      return true;
    }
    final int generation = ++_loopGeneration;
    _activeLoopClip = clip;
    try {
      final bool suppressed = await shouldSuppressRingerRespectingSfx(clip);
      if (generation != _loopGeneration) {
        return false;
      }
      if (suppressed) {
        _activeLoopClip = null;
        return false;
      }
      final AudioContext context = audioContextForSfxClip(
        clip,
        ignoreRingerPolicy: false,
        isIncomingRingLoop: clip == FluxerSfxClip.incomingRing,
      );
      await _applyLoopAudioContext(context);
      await _loopPlayer.setReleaseMode(ReleaseMode.loop);
      await _loopPlayer.stop();
      await _loopPlayer.setVolume(_clampVolume(volume));
      if (await _loopSuperseded(generation)) {
        return false;
      }
      await _loopPlayer.play(AssetSource(_relativeAssetPath(clip.assetKey)));
      if (await _loopSuperseded(generation)) {
        return false;
      }
      _loopPlaybackActive = true;
      return true;
    } on Object {
      if (generation == _loopGeneration) {
        _activeLoopClip = null;
        _loopPlaybackActive = false;
      }
      return false;
    }
  }

  Future<void> stopLoop() async {
    _loopGeneration++;
    _activeLoopClip = null;
    _loopPlaybackActive = false;
    await _silenceLoop();
  }

  Future<bool> _loopSuperseded(int generation) async {
    if (generation == _loopGeneration) {
      return false;
    }
    if (_activeLoopClip == null) {
      await _silenceLoop();
    }
    return true;
  }

  Future<void> _silenceLoop() async {
    try {
      await _loopPlayer.stop();
      _lastLoopContext = null;
      await _restoreAppMediaAudio();
    } on Object {
      return;
    }
  }

  Future<void> dispose() async {
    _lastOneShotContext = null;
    _lastLoopContext = null;
    _loadedOneShotClip = null;
    await _loopPlayer.dispose();
    await _oneShotPlayer.dispose();
  }

  Future<void> _loadOneShot(FluxerSfxClip clip) async {
    if (_loadedOneShotClip == clip) {
      await _oneShotPlayer.stop();
      return;
    }
    _loadedOneShotClip = null;
    await _oneShotPlayer.setReleaseMode(ReleaseMode.stop);
    await _oneShotPlayer.setSource(
      AssetSource(_relativeAssetPath(clip.assetKey)),
    );
    _loadedOneShotClip = clip;
  }

  Future<bool> _applyOneShotAudioContext(AudioContext context) async {
    if (_isIOS && usesRingerRespectingAudioContext(context)) {
      if (ChatAttachmentAudioSession.instance.isPlaying) {
        return false;
      }
      if (!await applyAudioPlayerContext(_oneShotPlayer, context)) {
        return false;
      }
      _lastOneShotContext = context;
      _onSfxCategoryApplied();
      return true;
    }
    if (_lastOneShotContext == context) {
      return false;
    }
    if (await applyAudioPlayerContext(_oneShotPlayer, context)) {
      _lastOneShotContext = context;
    }
    return false;
  }

  Future<void> _applyLoopAudioContext(AudioContext context) async {
    final bool mustReapply =
        usesRingerRespectingAudioContext(context) ||
        _lastLoopContext != context;
    if (!mustReapply) {
      return;
    }
    if (usesRingerRespectingAudioContext(context)) {
      await prepareRingerRespectingAudioSession();
    }
    if (await applyAudioPlayerContext(_loopPlayer, context)) {
      _lastLoopContext = context;
    }
  }

  Future<void> _restoreAfterNotificationCompletes(int generation) async {
    try {
      await _oneShotPlayer.onPlayerComplete.first;
    } on Object {
      return;
    }
    if (generation != _oneShotGeneration || _loopPlaybackActive) {
      return;
    }
    _lastOneShotContext = null;
    await _restoreAfterNotification();
  }

  Future<void> _restoreAppMediaAudio() async {
    await restorePreferredAppAudioSession();
    _lastOneShotContext = null;
    await applyAudioPlayerContext(_oneShotPlayer, kAppMediaAudioContext);
    await applyAudioPlayerContext(_loopPlayer, kAppMediaAudioContext);
  }

  static double _clampVolume(double volume) {
    if (volume < 0) {
      return 0;
    }
    if (volume > 1) {
      return 1;
    }
    return volume;
  }

  static String _relativeAssetPath(String assetKey) {
    const String prefix = 'assets/';
    if (assetKey.startsWith(prefix)) {
      return assetKey.substring(prefix.length);
    }
    return assetKey;
  }
}
