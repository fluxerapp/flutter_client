import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sfx_playback.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/services/viewer_stream_coordinator.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/stream_viewers.dart';
import 'package:fluxer_dart/gateway.dart';

final viewerSoundsProvider = Provider<ViewerSounds>((Ref ref) {
  final ViewerSounds sounds = ViewerSounds(ref);
  ref.onDispose(sounds.dispose);
  return sounds;
});

class ViewerSounds {
  ViewerSounds(this._ref) {
    final ProviderContainer container = _ref.container;
    _watched = container.listen<Set<String>>(
      voiceScreenShareWatchTileProvider,
      _onWatched,
    );
    _sources = container.listen<SessionStreamSources?>(
      sessionStreamSourcesProvider,
      _onSources,
    );
  }

  static const Duration _kDelay = Duration(milliseconds: 180);
  static const Duration _kCooldown = Duration(milliseconds: 900);

  final Ref _ref;
  late final ProviderSubscription<Set<String>> _watched;
  late final ProviderSubscription<SessionStreamSources?> _sources;
  FluxerSfxClip? _pending;
  Timer? _timer;
  DateTime? _playedAt;

  void _onWatched(Set<String>? previous, Set<String> next) {
    final SessionStreamSources? sources = _sources.read();
    if (sources == null || previous == null) {
      return;
    }
    if (next.any((String tile) => !previous.contains(tile))) {
      _schedule(FluxerSfxClip.viewerJoin);
      return;
    }
    final bool stopped = sources.voiceStates.any((VoiceState voice) {
      final String tile = voiceParticipantTileId(
        voice: voice,
        userId: voice.userId,
        source: VoiceParticipantTileSource.screenShare,
      );
      return voice.selfStream &&
          previous.contains(tile) &&
          !next.contains(tile);
    });
    if (stopped) {
      _schedule(FluxerSfxClip.viewerLeave);
    }
  }

  void _onSources(SessionStreamSources? previous, SessionStreamSources? next) {
    if (previous == null ||
        next == null ||
        previous.connectionId != next.connectionId) {
      return;
    }
    final FluxerSfxClip? clip = viewerSound(
      previous: previous.voiceStates,
      next: next.voiceStates,
      localConnectionId: next.connectionId,
      localUserId: _ref.read(currentUserIdProvider),
    );
    if (clip != null) {
      _schedule(clip);
    }
  }

  void _schedule(FluxerSfxClip clip) {
    _pending = clip;
    if (_timer != null) {
      return;
    }
    final DateTime? playedAt = _playedAt;
    final Duration cooling = playedAt == null
        ? Duration.zero
        : _kCooldown - clock.now().difference(playedAt);
    _timer = Timer(cooling > _kDelay ? cooling : _kDelay, _play);
  }

  void _play() {
    _timer = null;
    final FluxerSfxClip? clip = _pending;
    _pending = null;
    final SessionStreamSources? sources = _sources.read();
    if (clip == null || sources == null || _isDeafened(sources)) {
      return;
    }
    _playedAt = clock.now();
    unawaited(
      playFluxerSoundEffect(
        prefs: _ref.read(soundPreferencesProvider),
        sfx: _ref.read(fluxerSfxProvider),
        clip: clip,
      ),
    );
  }

  bool _isDeafened(SessionStreamSources sources) => sources.voiceStates.any(
    (VoiceState voice) =>
        voice.connectionId == sources.connectionId &&
        (voice.selfDeaf || voice.deaf),
  );

  void dispose() {
    _timer?.cancel();
    _watched.close();
    _sources.close();
  }
}
