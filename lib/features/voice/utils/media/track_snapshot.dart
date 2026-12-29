import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:livekit_client/livekit_client.dart';

Future<VideoSnapshot?> snapshotTrack(
  LocalTrack? track, {
  required int maxLongEdge,
}) async {
  final String? id = track?.mediaStreamTrack.id;
  return id == null
      ? null
      : await snapshotLocalTrack(id, maxLongEdge: maxLongEdge);
}
