import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/utils/channel_jump_link.dart';
import 'package:fluxer_app/features/chat/domain/channel_details_jump_request.dart';
import 'package:fluxer_app/features/chat/utils/channel_jump_navigator.dart';
import 'package:fluxer_app/features/search/utils/result_navigator.dart';

Future<void> executeChannelDetailsJumpRequest({
  required ProviderContainer container,
  required ChannelDetailsJumpRequest request,
}) async {
  if (request.isSearchResult) {
    await openSearchResultMessage(
      container: container,
      message: request.message,
      guildId: request.guildId,
      dm: request.searchDm,
    );
    return;
  }
  final db.FluxerDatabase database = container.read(fluxerDatabaseProvider);
  await database.messageDao.upsertMessage(request.message.toCompanion());
  final String? resolvedGuildId =
      request.guildId ??
      (await database.channelDao.getChannelById(
        request.message.channelId,
      ))?.guildId;
  await navigateToChannelJumpLink(
    container: container,
    link: MessageJumpLink(
      scope: resolvedGuildId ?? '@me',
      channelId: request.message.channelId,
      messageId: request.message.id,
    ),
  );
}
