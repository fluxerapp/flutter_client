import 'package:fluxer_app/features/voice/domain/live_stream.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/services/viewer_stream_coordinator.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'live_streams_provider.g.dart';

@riverpod
List<LiveStream> liveStreams(Ref ref) {
  final SessionStreamSources? sources = ref.watch(sessionStreamSourcesProvider);
  if (sources == null) {
    return const <LiveStream>[];
  }
  return <LiveStream>[
    for (final VoiceState voice in sources.voiceStates)
      if (voice.selfStream && voice.connectionId != sources.connectionId)
        (
          tileId: voiceParticipantTileId(
            voice: voice,
            userId: voice.userId,
            source: VoiceParticipantTileSource.screenShare,
          ),
          voice: voice,
        ),
  ];
}
