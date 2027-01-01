import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/stream_viewers.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'channel_shares_provider.g.dart';

typedef ChannelShare = ({VoiceSidebarParticipant person, VoiceState voice});

List<ChannelShare> orderShares(
  List<ChannelShare> shares, {
  required List<VoiceState> voices,
  required List<ChannelShare> shown,
}) {
  final List<({ChannelShare share, int viewers, int position})> ranked =
      <({ChannelShare share, int viewers, int position})>[
        for (final (int position, ChannelShare share) in shares.indexed)
          (
            share: share,
            viewers: viewerCount(share.voice, voices),
            position: position,
          ),
      ]..sort((a, b) {
        final int byViewers = b.viewers.compareTo(a.viewers);
        return byViewers != 0 ? byViewers : a.position.compareTo(b.position);
      });
  final Map<String, ChannelShare> remaining = <String, ChannelShare>{
    for (final entry in ranked)
      voiceParticipantIdentity(entry.share.voice): entry.share,
  };
  return <ChannelShare>[
    for (final ChannelShare share in shown)
      ?remaining.remove(voiceParticipantIdentity(share.voice)),
    ...remaining.values,
  ];
}

@riverpod
class ChannelShares extends _$ChannelShares {
  @override
  List<ChannelShare> build(String guildId, String channelId) {
    final List<VoiceState> voices = ref.watch(
      voiceStatesInChannelProvider(guildId, channelId),
    );
    final List<VoiceSidebarParticipant> people = ref.watch(
      voiceChannelSidebarParticipantsProvider(
        voiceChannelParticipantsFamilyKey(guildId, channelId),
      ),
    );
    final Set<String> blocked = ref.watch(blockedUserIdsProvider);
    return orderShares(
      <ChannelShare>[
        for (final VoiceSidebarParticipant person in people)
          if (!blocked.contains(person.userId))
            for (final VoiceState voice in voices)
              if (voice.selfStream && voice.userId == person.userId)
                (person: person, voice: voice),
      ],
      voices: voices,
      shown: stateOrNull ?? const <ChannelShare>[],
    );
  }
}
