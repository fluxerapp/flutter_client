import 'package:fluxer_voice_native/src/host_api.g.dart';

export 'package:fluxer_voice_native/src/host_api.g.dart' show VideoSnapshot;

const Duration _kSnapshotTimeout = Duration(seconds: 2);

Future<VideoSnapshot?> snapshotLocalTrack(
  String trackId, {
  required int maxLongEdge,
}) => EngineHostApi()
    .snapshotTrack(trackId, maxLongEdge)
    .timeout(_kSnapshotTimeout, onTimeout: () => null);
