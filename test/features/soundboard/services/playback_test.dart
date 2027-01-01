import 'dart:async';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/effects_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/listener_prefs_provider.dart';
import 'package:fluxer_app/features/soundboard/services/playback.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Sounds extends SoundPreferences {
  _Sounds({this.disabled = false});

  final bool disabled;

  @override
  SoundPreferencesState build() =>
      SoundPreferencesState(allSoundsDisabled: disabled);
}

class _Streamer extends StreamerMode {
  _Streamer({this.on = false});

  final bool on;

  @override
  StreamerModeState build() => StreamerModeState(manualEnabled: on);
}

class _Voice extends VoiceSettings {
  @override
  VoiceSettingsState build() => const VoiceSettingsState(
    entranceSoundMutes: <String, bool>{'muted-before': true},
  );
}

class _Call extends Notifier<String?> {
  @override
  String? build() => 'c1';

  void leave() => state = null;
}

final _callProvider = NotifierProvider<_Call, String?>(_Call.new);

class _Playback implements SoundPlayback {
  _Playback(this.gain);

  double gain;
  bool stopped = false;

  @override
  Future<void> get ended => Completer<void>().future;

  @override
  void setGain(double gain) => this.gain = gain;

  @override
  void stop() => stopped = true;
}

VoiceChannelEffectSendEvent _effect({
  String userId = 'alice',
  String? soundId = '7',
  double volume = 1,
  int? animationType,
}) => VoiceChannelEffectSendEvent(
  channelId: 'c1',
  userId: userId,
  soundId: soundId,
  soundVolume: volume,
  animationType: animationType,
);

void main() {
  final SoundClip second = SoundClip(samples: Int16List(48000), channels: 1);
  late List<_Playback> played;
  late List<String> loaded;

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    played = <_Playback>[];
    loaded = <String>[];
  });

  ProviderContainer open({
    bool deafened = false,
    bool streaming = false,
    bool soundsDisabled = false,
  }) {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        currentUserIdProvider.overrideWithValue('me'),
        instanceMediaBaseUrlProvider.overrideWithValue('https://media.test'),
        soundPreferencesProvider.overrideWith(
          () => _Sounds(disabled: soundsDisabled),
        ),
        streamerModeProvider.overrideWith(() => _Streamer(on: streaming)),
        voiceSettingsProvider.overrideWith(_Voice.new),
        activeSelfVoiceStateProvider.overrideWithValue(
          VoiceState(userId: 'me', selfDeaf: deafened),
        ),
        soundboardCallProvider.overrideWith(
          (Ref ref) => ref.watch(_callProvider),
        ),
        soundLoaderProvider.overrideWithValue((String url) async {
          loaded.add(url);
          return second;
        }),
        soundOutputProvider.overrideWithValue((SoundClip clip, double gain) {
          played.add(_Playback(gain));
          return played.last;
        }),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  void within(
    ProviderContainer Function() open,
    void Function(FakeAsync async, ProviderContainer container) body,
  ) => fakeAsync((FakeAsync async) {
    final ProviderContainer container = open();
    body(async, container);
    async.elapse(const Duration(seconds: 5));
  });

  void receive(ProviderContainer container, VoiceChannelEffectSendEvent event) {
    unawaited(container.read(soundboardPlaybackProvider).handleEffect(event));
  }

  test('plays a sound and shows it for as long as it lasts', () {
    within(open, (FakeAsync async, ProviderContainer container) {
      receive(container, _effect(volume: 0.5));
      async.elapse(Duration.zero);
      expect(loaded.single, 'https://media.test/soundboard-sounds/7');
      expect(played.single.gain, 0.5);
      expect(container.read(soundEffectsProvider), contains('alice'));
      async.elapse(const Duration(milliseconds: 1000));
      expect(container.read(soundEffectsProvider), contains('alice'));
      async.elapse(const Duration(milliseconds: 100));
      expect(container.read(soundEffectsProvider), isEmpty);

      receive(container, _effect());
      async.elapse(Duration.zero);
      expect(loaded, hasLength(1));
      expect(played, hasLength(2));
    });
  });

  test('downloads a new sound once for everyone who plays it', () {
    within(open, (FakeAsync async, ProviderContainer container) {
      receive(container, _effect());
      receive(container, _effect(userId: 'bob'));
      async.elapse(Duration.zero);
      expect(loaded, hasLength(1));
      expect(played, hasLength(2));
    });
  });

  test('stays silent when the listener should not hear it', () {
    void silent(
      ProviderContainer Function() open,
      VoiceChannelEffectSendEvent event,
    ) => within(open, (FakeAsync async, ProviderContainer container) {
      receive(container, event);
      async.elapse(Duration.zero);
      expect(played, isEmpty);
    });
    silent(() => open(deafened: true), _effect());
    silent(() => open(streaming: true), _effect());
    silent(open, _effect(soundId: null));
    silent(open, _effect(userId: 'muted-before'));
    silent(() => open(soundsDisabled: true), _effect(animationType: 1));
  });

  test("other people's entrance sounds can be turned off", () {
    within(open, (FakeAsync async, ProviderContainer container) {
      unawaited(
        container
            .read(soundboardListenerPrefsProvider.notifier)
            .setPlayOthersEntranceSounds(play: false),
      );
      receive(container, _effect(animationType: 1));
      async.elapse(Duration.zero);
      expect(played, isEmpty);
      receive(container, _effect());
      receive(container, _effect(userId: 'me', animationType: 1));
      async.elapse(Duration.zero);
      expect(played, hasLength(2));
    });
  });

  test('a playing sound follows the volume and mutes', () {
    within(open, (FakeAsync async, ProviderContainer container) {
      final SoundboardListener prefs = container.read(
        soundboardListenerPrefsProvider.notifier,
      );
      receive(container, _effect());
      async.elapse(Duration.zero);
      unawaited(prefs.setVolume(40));
      async.elapse(Duration.zero);
      expect(played.single.gain, closeTo(0.4, 0.001));
      unawaited(prefs.setMuted('alice', muted: true));
      async.elapse(Duration.zero);
      expect(played.single.stopped, isTrue);
      expect(container.read(soundEffectsProvider), isEmpty);
    });
  });

  test("a person's new sound replaces the one they are playing", () {
    within(open, (FakeAsync async, ProviderContainer container) {
      receive(container, _effect());
      async.elapse(const Duration(milliseconds: 500));
      receive(container, _effect());
      async.elapse(Duration.zero);
      expect(played.map((_Playback playback) => playback.stopped), <bool>[
        true,
        false,
      ]);
      async.elapse(const Duration(milliseconds: 1000));
      expect(container.read(soundEffectsProvider), contains('alice'));
      async.elapse(const Duration(milliseconds: 100));
      expect(container.read(soundEffectsProvider), isEmpty);
    });
  });

  test('plays at most three sounds at once', () {
    within(open, (FakeAsync async, ProviderContainer container) {
      for (final String userId in <String>['alice', 'bob', 'carol', 'dave']) {
        receive(container, _effect(userId: userId));
        async.elapse(Duration.zero);
      }
      expect(played, hasLength(3));
      expect(container.read(soundEffectsProvider).keys, <String>[
        'alice',
        'bob',
        'carol',
      ]);
      receive(container, _effect(userId: 'bob'));
      async.elapse(Duration.zero);
      expect(played, hasLength(4));

      async.elapse(const Duration(seconds: 2));
      receive(container, _effect(userId: 'dave'));
      async.elapse(Duration.zero);
      expect(played, hasLength(5));
    });
  });

  test('leaving the call stops the sound', () {
    within(open, (FakeAsync async, ProviderContainer container) {
      receive(container, _effect());
      async.elapse(Duration.zero);
      container.read(_callProvider.notifier).leave();
      async.elapse(Duration.zero);
      expect(played.single.stopped, isTrue);
    });
  });
}
