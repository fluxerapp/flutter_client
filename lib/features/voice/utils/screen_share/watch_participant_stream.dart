import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/navigate_to_content.dart';
import 'package:fluxer_app/core/router/route_names.dart' show RoutePaths;
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/providers/voice_screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';

Future<bool> watchParticipantStream(
  BuildContext context,
  WidgetRef ref, {
  required VoiceState voice,
  required String? guildId,
  required String channelId,
}) async {
  if (!ref
      .read(voiceSessionProvider)
      .isInCall(channelId: channelId, guildId: guildId)) {
    final VoiceJoinResult result = await joinVoiceChannelWithConfirmation(
      ref: ref,
      guildId: guildId,
      channelId: channelId,
      context: context,
      skipConfirmation: true,
    );
    if (result != VoiceJoinResult.succeeded || !context.mounted) {
      return false;
    }
  }
  ref
      .read(voiceScreenShareWatchTileProvider.notifier)
      .watch(
        voiceParticipantTileId(
          voice: voice,
          userId: voice.userId,
          source: VoiceParticipantTileSource.screenShare,
        ),
      );
  if (!context.mounted) {
    return false;
  }
  navigateToContent(
    context,
    guildId == null || guildId.isEmpty
        ? RoutePaths.dmChannel(channelId)
        : RoutePaths.guildChannel(guildId, channelId),
  );
  return true;
}
