import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/location_tab_description.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tab_info_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';

const Set<ChannelType> kSplitConversationTypes = <ChannelType>{
  ChannelType.guildText,
  ChannelType.guildAnnouncement,
  ChannelType.dm,
  ChannelType.groupDm,
  ChannelType.dmPersonalNotes,
  ChannelType.announcementThread,
  ChannelType.publicThread,
  ChannelType.privateThread,
};

final ProviderFamily<bool, String> isSplitConversationProvider = Provider
    .autoDispose
    .family<bool, String>((Ref ref, String route) {
      final String path = Uri.parse(route).path;
      if (locationTabChannelId(route) == null ||
          classifyRoute(path) == RouteKind.dmCall) {
        return false;
      }
      return switch (ref.watch(locationTabDescriptionProvider(route))) {
        LocationTabDmDescription() => true,
        LocationTabChannelDescription(:final ChannelType type) =>
          kSplitConversationTypes.contains(type),
        _ => false,
      };
    });

final Provider<Set<String>> splitCandidateTabIdsProvider =
    Provider<Set<String>>((Ref ref) {
      final List<LocationTab> tabs = ref.watch(
        locationTabsProvider.select((LocationTabsState state) => state.tabs),
      );
      return <String>{
        for (final LocationTab tab in tabs)
          if (ref.watch(isSplitConversationProvider(tab.route))) tab.id,
      };
    });
