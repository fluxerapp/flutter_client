import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int kSoundboardVolumeDefault = 100;
const String kSoundboardVolumeKey = 'soundboard_volume';
const String kSoundboardMutesKey = 'soundboard_mutes';
const String kPlayOthersEntranceSoundsKey = 'soundboard_play_others_entrance';

@immutable
class SoundboardListenerPrefs {
  const SoundboardListenerPrefs({
    this.volume = kSoundboardVolumeDefault,
    this.mutes = const <String, bool>{},
    this.playOthersEntranceSounds = true,
  });

  final int volume;
  final Map<String, bool> mutes;
  final bool playOthersEntranceSounds;

  SoundboardListenerPrefs copyWith({
    int? volume,
    Map<String, bool>? mutes,
    bool? playOthersEntranceSounds,
  }) => SoundboardListenerPrefs(
    volume: volume ?? this.volume,
    mutes: mutes ?? this.mutes,
    playOthersEntranceSounds:
        playOthersEntranceSounds ?? this.playOthersEntranceSounds,
  );

  @override
  bool operator ==(Object other) =>
      other is SoundboardListenerPrefs &&
      other.volume == volume &&
      mapEquals(other.mutes, mutes) &&
      other.playOthersEntranceSounds == playOthersEntranceSounds;

  @override
  int get hashCode => Object.hash(
    volume,
    Object.hashAllUnordered(mutes.keys),
    playOthersEntranceSounds,
  );
}

final soundboardListenerPrefsProvider =
    NotifierProvider<SoundboardListener, SoundboardListenerPrefs>(
      SoundboardListener.new,
    );

class SoundboardListener extends Notifier<SoundboardListenerPrefs> {
  final Set<String> _changed = <String>{};

  @override
  SoundboardListenerPrefs build() {
    unawaited(_load());
    return const SoundboardListenerPrefs();
  }

  Future<void> setVolume(int volume) {
    final int next = volume.clamp(0, kSoundboardVolumeDefault);
    state = state.copyWith(volume: next);
    return _save(
      kSoundboardVolumeKey,
      (SharedPreferences store) => store.setInt(kSoundboardVolumeKey, next),
    );
  }

  Future<void> setMuted(String userId, {required bool muted}) {
    final Map<String, bool> next = <String, bool>{
      ...state.mutes,
      userId: muted,
    };
    state = state.copyWith(mutes: next);
    return _save(
      kSoundboardMutesKey,
      (SharedPreferences store) =>
          store.setString(kSoundboardMutesKey, jsonEncode(next)),
    );
  }

  Future<void> setPlayOthersEntranceSounds({required bool play}) {
    state = state.copyWith(playOthersEntranceSounds: play);
    return _save(
      kPlayOthersEntranceSoundsKey,
      (SharedPreferences store) =>
          store.setBool(kPlayOthersEntranceSoundsKey, play),
    );
  }

  Future<void> _load() async {
    try {
      final SharedPreferences store = await SharedPreferences.getInstance();
      if (!ref.mounted) {
        return;
      }
      T? read<T>(String key, T? Function(String key) from) =>
          _changed.contains(key) ? null : from(key);
      state = state.copyWith(
        volume: read(kSoundboardVolumeKey, store.getInt),
        mutes: switch (read(kSoundboardMutesKey, store.getString)) {
          final String saved =>
            (jsonDecode(saved) as Map<String, dynamic>).cast<String, bool>(),
          null => null,
        },
        playOthersEntranceSounds: read(
          kPlayOthersEntranceSoundsKey,
          store.getBool,
        ),
      );
    } on Object catch (error, stackTrace) {
      talker.error('[Soundboard] Could not load settings', error, stackTrace);
    }
  }

  Future<void> _save(
    String key,
    Future<bool> Function(SharedPreferences store) write,
  ) async {
    _changed.add(key);
    try {
      await write(await SharedPreferences.getInstance());
    } on Object catch (error, stackTrace) {
      talker.error('[Soundboard] Could not save $key', error, stackTrace);
    }
  }
}
