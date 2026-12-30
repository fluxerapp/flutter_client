import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/stream_viewers.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stream_viewers_provider.g.dart';

@immutable
class StreamViewers {
  const StreamViewers(this.people);

  static const StreamViewers none = StreamViewers(
    <VoiceChannelParticipantData>[],
  );

  final List<VoiceChannelParticipantData> people;

  int get count => people.length;

  bool get isEmpty => people.isEmpty;

  @override
  bool operator ==(Object other) =>
      other is StreamViewers &&
      other.count == count &&
      Iterable<int>.generate(count).every((int index) {
        final VoiceChannelParticipantData a = people[index];
        final VoiceChannelParticipantData b = other.people[index];
        return a.voice == b.voice && a.user == b.user;
      });

  @override
  int get hashCode => Object.hashAll(
    people.map((VoiceChannelParticipantData person) => person.voice),
  );
}

@riverpod
StreamViewers streamViewers(Ref ref, String connectionId) {
  final VoiceState? stream = ref.watch(
    voiceStateForConnectionProvider(connectionId),
  );
  final String? channelId = stream?.channelId;
  if (stream == null || channelId == null) {
    return StreamViewers.none;
  }
  final String? guildId = stream.guildId;
  final String? localConnectionId = ref.watch(
    voiceSessionProvider.select((VoiceSessionState s) => s.activeConnectionId),
  );
  final List<VoiceChannelParticipantData> participants = ref.watch(
    voiceChannelParticipantsProvider(
      guildId == null || guildId.isEmpty
          ? voiceDmChannelParticipantsFamilyKey(channelId)
          : voiceChannelParticipantsFamilyKey(guildId, channelId),
    ),
  );
  return StreamViewers(
    List<VoiceChannelParticipantData>.unmodifiable(
      participants.where(
        (VoiceChannelParticipantData person) => isViewerOf(
          person.voice,
          stream,
          localConnectionId: localConnectionId,
        ),
      ),
    ),
  );
}
