import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/call_display_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stream_view_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_dart/gateway.dart';

typedef SessionStreamSources = ({
  String connectionId,
  VoiceMediaRoom? media,
  List<VoiceState> voiceStates,
  bool hidesOwnStream,
});

final sessionStreamSourcesProvider = Provider<SessionStreamSources?>((Ref ref) {
  final (
    :String? guildId,
    :String? channelId,
    :String? connectionId,
    :VoiceMediaRoom? media,
  ) = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) => (
        guildId: s.guildId,
        channelId: s.isInVoice ? s.channelId : null,
        connectionId: s.activeConnectionId,
        media: s.media,
      ),
    ),
  );
  if (channelId == null || connectionId == null) {
    return null;
  }
  final bool joined = ref.watch(
    activeSelfVoiceStateProvider.select(
      (VoiceState? self) => self?.channelId == channelId,
    ),
  );
  if (!joined) {
    return null;
  }
  return (
    connectionId: connectionId,
    media: media,
    voiceStates: guildId == null || guildId.isEmpty
        ? ref.watch(voiceStatesInPrivateChannelProvider(channelId))
        : ref.watch(voiceStatesInChannelProvider(guildId, channelId)),
    hidesOwnStream:
        ref.watch(stageSessionChannelProvider) == null &&
        !ref.watch(
          voiceCallDisplayPreferencesProvider.select(
            (VoiceCallDisplayPreferencesState s) => s.showOwnScreenShare,
          ),
        ),
  );
});

final viewerStreamCoordinatorProvider = Provider<ViewerStreamCoordinator>((
  Ref ref,
) {
  final ViewerStreamCoordinator coordinator = ViewerStreamCoordinator(ref);
  ref.onDispose(coordinator.dispose);
  return coordinator;
});

class ViewerStreamCoordinator {
  ViewerStreamCoordinator(this._ref) {
    final ProviderContainer container = _ref.container;
    _watched = container.listen<Set<String>>(
      voiceScreenShareWatchTileProvider,
      (_, _) => _sync(),
    );
    _sources = container.listen<SessionStreamSources?>(
      sessionStreamSourcesProvider,
      (_, _) => _sync(),
    );
    _sync();
  }

  final Ref _ref;
  late final ProviderSubscription<Set<String>> _watched;
  late final ProviderSubscription<SessionStreamSources?> _sources;
  Set<VoiceMediaParticipant> _observed = const <VoiceMediaParticipant>{};
  List<String> _sentKeys = const <String>[];
  Map<String, String> _streamers = const <String, String>{};
  String? _sentConnectionId;
  bool _syncScheduled = false;
  bool _pruneScheduled = false;
  bool _disposed = false;

  void _sync() {
    final SessionStreamSources? sources = _sources.read();
    if (sources?.connectionId != _sentConnectionId) {
      _sentConnectionId = sources?.connectionId;
      _sentKeys = const <String>[];
    }
    final Set<String> watched = _watched.read();
    if (sources == null || (watched.isEmpty && _sentKeys.isEmpty)) {
      _observe(const <VoiceMediaParticipant>{});
      return;
    }
    final Map<String, VoiceState> live = _liveStreams(sources, watched);
    _streamers = <String, String>{
      for (final String tileId in watched)
        tileId: ?live[tileId]?.userId ?? _streamers[tileId],
    };
    if (live.length < watched.length) {
      _schedulePrune();
    }
    final List<String> keys = voiceViewerStreamKeysForWatchedTiles(
      watchedTileIds: watched,
      streamKeyForTile: (String tileId) {
        final VoiceState? voice = live[tileId];
        return voice == null
            ? null
            : buildViewerStreamKey(voice: voice, isScreenShareTile: true);
      },
    );
    if (listEquals(keys, _sentKeys)) {
      return;
    }
    _sentKeys = keys;
    _ref.read(voiceSessionProvider.notifier).updateViewerStreamKeys(keys);
  }

  Map<String, VoiceState> _liveStreams(
    SessionStreamSources sources,
    Set<String> watched,
  ) {
    final Map<String, VoiceState> live = <String, VoiceState>{};
    final Set<VoiceMediaParticipant> trackOnly = <VoiceMediaParticipant>{};
    for (final VoiceState voice in sources.voiceStates) {
      final String tileId = voiceParticipantTileId(
        voice: voice,
        userId: voice.userId,
        source: VoiceParticipantTileSource.screenShare,
      );
      if (!watched.contains(tileId) ||
          (sources.hidesOwnStream &&
              voice.connectionId == sources.connectionId)) {
        continue;
      }
      if (voice.selfStream) {
        live[tileId] = voice;
        continue;
      }
      final VoiceMediaParticipant? participant = resolveVoiceParticipant(
        media: sources.media,
        voice: voice,
        userId: voice.userId,
        currentUserId: _ref.read(currentUserIdProvider),
        localConnectionId: sources.connectionId,
      );
      if (participant != null && participant.hasScreenShare) {
        live[tileId] = voice;
        trackOnly.add(participant);
      }
    }
    _observe(trackOnly);
    return live;
  }

  void _observe(Set<VoiceMediaParticipant> next) {
    for (final VoiceMediaParticipant participant in _observed.difference(
      next,
    )) {
      participant.removeListener(_scheduleSync);
    }
    for (final VoiceMediaParticipant participant in next.difference(
      _observed,
    )) {
      participant.addListener(_scheduleSync);
    }
    _observed = next;
  }

  void _scheduleSync() {
    if (_syncScheduled) {
      return;
    }
    _syncScheduled = true;
    scheduleMicrotask(() {
      _syncScheduled = false;
      if (!_disposed) {
        _sync();
      }
    });
  }

  void _schedulePrune() {
    if (_pruneScheduled) {
      return;
    }
    _pruneScheduled = true;
    scheduleMicrotask(() {
      _pruneScheduled = false;
      if (!_disposed) {
        _prune();
      }
    });
  }

  void _prune() {
    final SessionStreamSources? sources = _sources.read();
    if (sources == null) {
      return;
    }
    final Set<String> watched = _watched.read();
    final Set<String> live = _liveStreams(sources, watched).keys.toSet();
    if (watched
        .difference(live)
        .contains(_ref.read(voiceCallLayoutProvider).pinnedTileId)) {
      _ref.read(voiceCallLayoutProvider.notifier).clearStalePin();
    }
    if (watched.isNotEmpty && live.isEmpty) {
      final String tileId = watched.last;
      final String? userId = _streamers[tileId];
      if (userId != null) {
        _ref.read(streamViewProvider.notifier).streamEnded((
          tileId: tileId,
          userId: userId,
        ));
      }
    }
    _ref.read(voiceScreenShareWatchTileProvider.notifier).retainTileIds(live);
  }

  void dispose() {
    _disposed = true;
    _watched.close();
    _sources.close();
    _observe(const <VoiceMediaParticipant>{});
  }
}
