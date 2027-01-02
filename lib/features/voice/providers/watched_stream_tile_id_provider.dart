import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'watched_stream_tile_id_provider.g.dart';

@riverpod
String? watchedStreamTileId(Ref ref) =>
    ref.watch(voiceScreenShareWatchTileProvider).lastOrNull;
