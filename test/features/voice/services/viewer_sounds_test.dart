import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/services/viewer_sounds.dart';
import 'package:fluxer_app/features/voice/services/viewer_stream_coordinator.dart';
import 'package:fluxer_dart/gateway.dart';

class _Sfx extends Fake implements FluxerSFX {
  final List<FluxerSfxClip> played = <FluxerSfxClip>[];

  @override
  Future<void> playOneShot(
    FluxerSfxClip clip, {
    double volume = 0,
    bool ignoreRingerPolicy = false,
  }) async => played.add(clip);
}

class _Preferences extends SoundPreferences {
  @override
  SoundPreferencesState build() => const SoundPreferencesState();
}

final class _Voices extends Notifier<List<VoiceState>> {
  @override
  List<VoiceState> build() => <VoiceState>[_mine(), _sharer, _guest()];

  void show(List<VoiceState> voices) {
    state = <VoiceState>[...voices];
  }
}

final NotifierProvider<_Voices, List<VoiceState>> _voices =
    NotifierProvider<_Voices, List<VoiceState>>(_Voices.new);

VoiceState _voice(
  String id, {
  bool streams = false,
  bool deaf = false,
  List<String> watches = const <String>[],
}) => VoiceState(
  userId: 'user-$id',
  guildId: 'g',
  channelId: 'c',
  connectionId: id,
  selfStream: streams,
  selfDeaf: deaf,
  viewerStreamKeys: watches,
);

VoiceState _mine({bool deaf = false}) =>
    _voice('mine', deaf: deaf, watches: <String>['g:c:sharer']);

final VoiceState _sharer = _voice('sharer', streams: true);

VoiceState _guest({bool watches = false}) =>
    _voice('guest', watches: <String>[if (watches) 'g:c:sharer']);

void main() {
  void run(
    void Function(FakeAsync async, ProviderContainer container, _Sfx sfx) body,
  ) => fakeAsync((FakeAsync async) {
    final _Sfx sfx = _Sfx();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerSfxProvider.overrideWithValue(sfx),
        soundPreferencesProvider.overrideWith(_Preferences.new),
        sessionStreamSourcesProvider.overrideWith(
          (Ref ref) => (
            connectionId: 'mine',
            media: null,
            voiceStates: ref.watch(_voices),
            hidesOwnStream: false,
          ),
        ),
      ],
    )..read(viewerSoundsProvider);
    body(async, container, sfx);
    container.dispose();
  });

  void show(ProviderContainer container, List<VoiceState> voices) =>
      container.read(_voices.notifier).show(voices);

  test('someone who starts and stops watching is heard', () {
    run((FakeAsync async, ProviderContainer container, _Sfx sfx) {
      show(container, <VoiceState>[_mine(), _sharer, _guest(watches: true)]);
      async.elapse(const Duration(seconds: 2));
      expect(sfx.played, <FluxerSfxClip>[FluxerSfxClip.viewerJoin]);
      show(container, <VoiceState>[_mine(), _sharer, _guest()]);
      async.elapse(const Duration(seconds: 2));
      expect(sfx.played.last, FluxerSfxClip.viewerLeave);
      expect(sfx.played, hasLength(2));
    });
  });

  test('quick changes make one sound', () {
    run((FakeAsync async, ProviderContainer container, _Sfx sfx) {
      for (int round = 0; round < 4; round++) {
        show(container, <VoiceState>[
          _mine(),
          _sharer,
          _guest(watches: round.isEven),
        ]);
        async.elapse(const Duration(milliseconds: 30));
      }
      async.elapse(const Duration(seconds: 2));
      expect(sfx.played, <FluxerSfxClip>[FluxerSfxClip.viewerLeave]);
    });
  });

  test('watching here is heard, a stream that ends is not', () {
    run((FakeAsync async, ProviderContainer container, _Sfx sfx) {
      final VoiceScreenShareWatchTile tiles = container.read(
        voiceScreenShareWatchTileProvider.notifier,
      )..watch('sharer|screen');
      async.elapse(const Duration(seconds: 2));
      expect(sfx.played, <FluxerSfxClip>[FluxerSfxClip.viewerJoin]);
      show(container, <VoiceState>[_mine(), _voice('sharer'), _guest()]);
      tiles.retainTileIds(const <String>{});
      async.elapse(const Duration(seconds: 2));
      expect(sfx.played, hasLength(1));
      show(container, <VoiceState>[_mine(), _sharer, _guest()]);
      tiles
        ..watch('sharer|screen')
        ..unwatch('sharer|screen');
      async.elapse(const Duration(seconds: 2));
      expect(sfx.played.last, FluxerSfxClip.viewerLeave);
    });
  });

  test('a deafened listener hears nothing', () {
    run((FakeAsync async, ProviderContainer container, _Sfx sfx) {
      show(container, <VoiceState>[
        _mine(deaf: true),
        _sharer,
        _guest(watches: true),
      ]);
      async.elapse(const Duration(seconds: 2));
      expect(sfx.played, isEmpty);
    });
  });
}
