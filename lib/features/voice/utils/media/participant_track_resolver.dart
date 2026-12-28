import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_app/features/voice/utils/audio/participant_volume_utils.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';

VoiceMediaParticipant? resolveVoiceParticipant({
  required VoiceMediaRoom? media,
  required VoiceState voice,
  required String userId,
  required String? currentUserId,
  required String? localConnectionId,
}) {
  return media?.participantFor(
    voice: voice,
    userId: userId,
    currentUserId: currentUserId,
    localConnectionId: localConnectionId,
  );
}

final Expando<VoiceLiveKitMediaRoom> _liveKitRooms =
    Expando<VoiceLiveKitMediaRoom>();
final Expando<VoiceLiveKitParticipant> _liveKitParticipants =
    Expando<VoiceLiveKitParticipant>();

class VoiceLiveKitMediaRoom implements VoiceMediaRoom {
  VoiceLiveKitMediaRoom._(this.room);

  factory VoiceLiveKitMediaRoom.of(Room room) {
    return _liveKitRooms[room] ??= VoiceLiveKitMediaRoom._(room);
  }

  final Room room;

  @override
  Iterable<VoiceMediaParticipant> get participants {
    return <Participant>[
      ?room.localParticipant,
      ...room.remoteParticipants.values,
    ].map(VoiceLiveKitParticipant.of);
  }

  @override
  VoiceMediaParticipant? participantFor({
    required VoiceState voice,
    required String userId,
    required String? currentUserId,
    required String? localConnectionId,
  }) {
    final Participant? participant = _resolveParticipant(
      voice: voice,
      userId: userId,
      currentUserId: currentUserId,
      localConnectionId: localConnectionId,
    );
    return participant == null ? null : VoiceLiveKitParticipant.of(participant);
  }

  Participant? _resolveParticipant({
    required VoiceState voice,
    required String userId,
    required String? currentUserId,
    required String? localConnectionId,
  }) {
    final String? connectionId = voice.connectionId;
    if (currentUserId != null &&
        userId == currentUserId &&
        localConnectionId != null &&
        connectionId != null &&
        connectionId == localConnectionId) {
      return room.localParticipant;
    }
    final Map<String, RemoteParticipant> remoteParticipants =
        room.remoteParticipants;
    final bool hasConnectionId =
        connectionId != null && connectionId.isNotEmpty;
    if (hasConnectionId) {
      final RemoteParticipant? byConnectionId =
          remoteParticipants[connectionId];
      if (byConnectionId != null) {
        return byConnectionId;
      }
    }
    final String? sessionId = voice.sessionId;
    final bool hasSessionId = sessionId != null && sessionId.isNotEmpty;
    if (hasSessionId) {
      final RemoteParticipant? bySessionId = remoteParticipants[sessionId];
      if (bySessionId != null) {
        return bySessionId;
      }
    }
    if (userId.isNotEmpty) {
      final RemoteParticipant? byUserId = remoteParticipants[userId];
      if (byUserId != null) {
        return byUserId;
      }
    }
    _ensureIdentityIndex(remoteParticipants);
    int? first = _userKeyIndex[userId];
    if (hasConnectionId) {
      first = _earlier(first, _suffixKeyIndex[connectionId]);
    }
    if (hasSessionId) {
      first = _earlier(first, _suffixKeyIndex[sessionId]);
    }
    return first == null ? null : _indexed[first].participant;
  }

  List<({RemoteParticipant participant, String identity, String sid})>
  _indexed = const [];
  final Map<String, int> _suffixKeyIndex = <String, int>{};
  final Map<String, int> _userKeyIndex = <String, int>{};

  void _ensureIdentityIndex(Map<String, RemoteParticipant> remoteParticipants) {
    if (_identityIndexIsCurrent(remoteParticipants)) {
      return;
    }
    _indexed = [
      for (final RemoteParticipant participant in remoteParticipants.values)
        (
          participant: participant,
          identity: participant.identity,
          sid: participant.sid,
        ),
    ];
    _suffixKeyIndex.clear();
    _userKeyIndex.clear();
    for (int i = 0; i < _indexed.length; i++) {
      final String identity = _indexed[i].identity;
      final String sid = _indexed[i].sid;
      _suffixKeyIndex
        ..putIfAbsent(identity, () => i)
        ..putIfAbsent(sid, () => i);
      _userKeyIndex
        ..putIfAbsent(identity, () => i)
        ..putIfAbsent(sid, () => i);
      if (identity.startsWith(_mirrorPrefix)) {
        final List<String> parts = identity
            .substring(_mirrorPrefix.length)
            .split(':');
        _userKeyIndex.putIfAbsent(parts.first, () => i);
        if (parts.length > 1 && parts[1].isNotEmpty) {
          _suffixKeyIndex.putIfAbsent(parts[1], () => i);
        }
        continue;
      }
      final bool hasUserPrefix = identity.startsWith('user_');
      for (int j = 0; j < identity.length; j++) {
        if (identity.codeUnitAt(j) != _underscore) {
          continue;
        }
        _suffixKeyIndex.putIfAbsent(identity.substring(j + 1), () => i);
        if (hasUserPrefix && j >= _userPrefixLength) {
          _userKeyIndex.putIfAbsent(
            identity.substring(_userPrefixLength, j),
            () => i,
          );
        }
      }
    }
  }

  bool _identityIndexIsCurrent(
    Map<String, RemoteParticipant> remoteParticipants,
  ) {
    if (remoteParticipants.length != _indexed.length) {
      return false;
    }
    int i = 0;
    for (final RemoteParticipant participant in remoteParticipants.values) {
      final entry = _indexed[i++];
      if (!identical(participant, entry.participant) ||
          participant.identity != entry.identity ||
          participant.sid != entry.sid) {
        return false;
      }
    }
    return true;
  }
}

const int _underscore = 0x5F;
const String _mirrorPrefix = 'm:';
const int _userPrefixLength = 5;

int? _earlier(int? a, int? b) {
  if (a == null) {
    return b;
  }
  if (b == null) {
    return a;
  }
  return a < b ? a : b;
}

class VoiceLiveKitParticipant implements VoiceMediaParticipant {
  VoiceLiveKitParticipant._(this.participant);

  factory VoiceLiveKitParticipant.of(Participant participant) {
    return _liveKitParticipants[participant] ??= VoiceLiveKitParticipant._(
      participant,
    );
  }

  final Participant participant;

  @override
  void addListener(VoidCallback listener) {
    participant.addListener(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    participant.removeListener(listener);
  }

  @override
  String get identity => participant.identity;

  @override
  String? get userId => parseUserIdFromParticipantIdentity(identity);

  @override
  bool get hasCamera => _cameraPublication(participant) != null;

  @override
  VoiceVideo? get cameraTrack {
    final Track? track = _cameraPublication(participant)?.track;
    return track is VideoTrack ? WebRtcVoiceVideo(track) : null;
  }

  @override
  bool get hasScreenShare {
    for (final Object publication in participant.videoTrackPublications) {
      if (publication is TrackPublication<VideoTrack> &&
          publication.isScreenShare &&
          !publication.muted) {
        return true;
      }
    }
    return false;
  }

  @override
  VoiceVideo? get screenShareTrack {
    final Track? track = _sourcePublication(
      participant,
      TrackSource.screenShareVideo,
    )?.track;
    return track is VideoTrack ? WebRtcVoiceVideo(track) : null;
  }

  @override
  bool get hasSeparateScreenShareAudio => false;

  @override
  bool get hasScreenShareAudio =>
      _sourcePublication(participant, TrackSource.screenShareAudio) != null;

  @override
  AudioTrack? get screenShareAudioTrack {
    final Track? track = _sourcePublication(
      participant,
      TrackSource.screenShareAudio,
    )?.track;
    return track is AudioTrack ? track : null;
  }

  @override
  VideoDimensions? get screenShareDimensions =>
      _sourcePublication(participant, TrackSource.screenShareVideo)?.dimensions;

  @override
  Iterable<AudioTrack> get voiceAudioTracks sync* {
    for (final TrackPublication<Track> publication
        in participant.audioTrackPublications) {
      final Track? track = publication.track;
      if (publication.source == TrackSource.microphone &&
          track is RemoteAudioTrack) {
        yield track;
      }
    }
  }

  @override
  bool get directConnectionFailed => false;

  @override
  Future<void> setVideoWanted(
    TrackSource source, {
    required bool wanted,
    VideoQuality? quality,
  }) async {
    final TrackPublication? publication = source == TrackSource.camera
        ? _cameraPublication(participant)
        : _sourcePublication(participant, source);
    if (publication is! RemoteTrackPublication) {
      return;
    }
    if (!wanted) {
      if (publication.subscribed) {
        await publication.unsubscribe();
      }
      return;
    }
    if (!publication.subscribed) {
      await publication.subscribe();
      return;
    }
    if (quality != null && publication.videoQuality != quality) {
      await publication.setVideoQuality(quality);
    }
  }

  @override
  Future<void> setScreenShareAudioWanted({required bool wanted}) async {
    final TrackPublication? publication = _sourcePublication(
      participant,
      TrackSource.screenShareAudio,
    );
    if (publication is! RemoteTrackPublication) {
      return;
    }
    if (wanted && !publication.subscribed) {
      await publication.subscribe();
    } else if (!wanted && publication.subscribed) {
      await publication.unsubscribe();
    }
  }
}

String? buildViewerStreamKey({
  required VoiceState voice,
  required bool isScreenShareTile,
}) {
  if (!isScreenShareTile) {
    return null;
  }
  final String? connectionId = voice.connectionId;
  if (connectionId == null || connectionId.isEmpty) {
    return null;
  }
  final String? channelId = voice.channelId;
  if (channelId == null || channelId.isEmpty) {
    return 'stream:$connectionId';
  }
  return viewerStreamKey(
    guildId: voice.guildId,
    channelId: channelId,
    connectionId: connectionId,
  );
}

String viewerStreamKey({
  required String? guildId,
  required String channelId,
  required String connectionId,
}) => guildId == null || guildId.isEmpty
    ? 'dm:$channelId:$connectionId'
    : '$guildId:$channelId:$connectionId';

String viewerStreamConnectionId(String viewerStreamKey) =>
    viewerStreamKey.split(':').last;

String? buildViewerStreamPreviewUrl({
  required String? baseUrl,
  required VoiceState voice,
  required bool isScreenShareTile,
}) {
  if (baseUrl == null || baseUrl.isEmpty) {
    return null;
  }
  final String? streamKey = buildViewerStreamKey(
    voice: voice,
    isScreenShareTile: isScreenShareTile,
  );
  if (streamKey == null) {
    return null;
  }
  return '$baseUrl/streams/$streamKey/preview';
}

TrackPublication? _cameraPublication(Participant participant) {
  for (final Object publication in participant.videoTrackPublications) {
    if (publication is! TrackPublication) {
      continue;
    }
    if (publication.isScreenShare || publication.muted) {
      continue;
    }
    return publication;
  }
  return null;
}

TrackPublication? _sourcePublication(
  Participant participant,
  TrackSource source,
) {
  final TrackPublication? publication = participant.getTrackPublicationBySource(
    source,
  );
  if (publication == null || publication.muted) {
    return null;
  }
  return publication;
}
