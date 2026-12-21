import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/dm/providers/unread_dm_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/location_tab_description.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';

const Map<String, LocationTabPage> _kPages = <String, LocationTabPage>{
  RoutePaths.me: LocationTabPage.friends,
  RoutePaths.favoritesBase: LocationTabPage.favorites,
  RoutePaths.discover: LocationTabPage.explore,
  RoutePaths.legacyDiscover: LocationTabPage.explore,
  RoutePaths.bookmarksPath: LocationTabPage.bookmarks,
  RoutePaths.mentionsPath: LocationTabPage.mentions,
  RoutePaths.notificationsPath: LocationTabPage.notifications,
  RoutePaths.youPath: LocationTabPage.you,
};

String? locationTabChannelId(String route) =>
    extractChannelId(Uri.parse(route).path);

final ProviderFamily<LocationTabDescription, String>
locationTabDescriptionProvider = Provider.autoDispose
    .family<LocationTabDescription, String>((Ref ref, String route) {
      final String path = Uri.parse(route).path;
      final LocationTabPage? page = _kPages[path];
      if (page != null) {
        return LocationTabPageDescription(page);
      }
      final String? channelId = extractChannelId(path);
      if (channelId != null) {
        final DmConversation? dm = ref.watch(
          dmViewModelProvider.select(
            (DmViewState state) => state.conversations
                .where((DmConversation dm) => dm.id == channelId)
                .firstOrNull,
          ),
        );
        if (dm != null) {
          return LocationTabDmDescription(dm);
        }
        final Channel? channel = ref
            .watch(channelByIdProvider(channelId))
            .value;
        if (channel != null) {
          return LocationTabChannelDescription(
            name: channel.name,
            type: channel.type,
          );
        }
      }
      final String? guildId = extractGuildId(path);
      if (guildId == null) {
        return const LocationTabPageDescription(LocationTabPage.unknown);
      }
      final Guild? guild = ref.watch(
        guildListViewModelProvider.select(
          (state) => state.guilds
              .where((Guild guild) => guild.id == guildId)
              .firstOrNull,
        ),
      );
      return guild == null
          ? const LocationTabPageDescription(LocationTabPage.unknown)
          : LocationTabGuildDescription(guild);
    });

typedef LocationTabActivity = ({int mentions, bool unread});

const LocationTabActivity kNoTabActivity = (mentions: 0, unread: false);

final ProviderFamily<LocationTabActivity, String> locationTabUnreadProvider =
    Provider.autoDispose.family<LocationTabActivity, String>((
      Ref ref,
      String route,
    ) {
      final String? channelId = locationTabChannelId(route);
      if (channelId == null) {
        return kNoTabActivity;
      }
      final UnreadDmState dms = ref.watch(unreadDmChannelsProvider);
      if (dms.hasUnread(channelId)) {
        return (mentions: dms.mentionCountFor(channelId), unread: true);
      }
      final state = ref.watch(channelUnreadOrLastKnownProvider(channelId));
      return (
        mentions: state?.mentionCount ?? 0,
        unread: state?.hasUnread ?? false,
      );
    });

final ProviderFamily<LocationTabActivity, String> tabGroupActivityProvider =
    Provider.autoDispose.family<LocationTabActivity, String>((
      Ref ref,
      String groupId,
    ) {
      final LocationTabsState state = ref.watch(locationTabsProvider);
      if (!(state.groupWithId(groupId)?.collapsed ?? false)) {
        return kNoTabActivity;
      }
      int mentions = 0;
      bool unread = false;
      for (final LocationTab tab in state.tabsInGroup(groupId)) {
        if (tab.id != state.activeId && tab.id != state.shownSplit?.rightId) {
          final LocationTabActivity activity = ref.watch(
            locationTabUnreadProvider(tab.route),
          );
          mentions += activity.mentions;
          unread = unread || activity.unread;
        }
      }
      return (mentions: mentions, unread: unread && mentions == 0);
    });
