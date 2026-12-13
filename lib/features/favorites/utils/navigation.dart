import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as drift_db;
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/navigate_to_content.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/help_anchor.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> openFavoritesSettings(BuildContext context) =>
    UserSettingsModal.show(
      context,
      initialSection: UserSettingsSection.favorites,
    );

Future<void> openFavoriteSourceMessage(
  ProviderContainer container,
  FavoriteItem item,
) async {
  final ({String channelId, String messageId})? origin = item.sourceMessageLink;
  if (origin == null) {
    return;
  }
  final drift_db.Channel? channel = await container
      .read(fluxerDatabaseProvider)
      .channelDao
      .getChannelById(origin.channelId);
  final String path = channel == null
      ? RoutePaths.dmChannelMessage(origin.channelId, origin.messageId)
      : RoutePaths.guildChannelMessage(
          channel.guildId,
          origin.channelId,
          origin.messageId,
        );
  navigateToContentViaContainer(container, path);
}

String favoritesHelpUrl([FavoritesHelpAnchor? anchor]) {
  const String base = '${InstanceConstants.helpCenterUrl}/favorites';
  return switch (anchor) {
    null => base,
    FavoritesHelpAnchor.copies => '$base#copies',
    FavoritesHelpAnchor.fileMissing => '$base#file-missing',
    FavoritesHelpAnchor.export => '$base#export',
  };
}
