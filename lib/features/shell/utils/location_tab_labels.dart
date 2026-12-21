import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/shell/domain/location_tab_description.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String locationTabLabel(
  LocationTabDescription description,
  FluxerLocalizations l10n, {
  required String productName,
}) => switch (description) {
  LocationTabChannelDescription(:final String name) => name,
  LocationTabDmDescription(:final DmConversation conversation) =>
    dmConversationDisplayName(l10n, conversation),
  LocationTabGuildDescription(:final guild) => guild.name,
  LocationTabPageDescription(:final LocationTabPage page) => switch (page) {
    LocationTabPage.friends => l10n.profileTabMenuFriends,
    LocationTabPage.favorites => l10n.favoritesChannelsTitle,
    LocationTabPage.explore => l10n.discoveryExplore,
    LocationTabPage.bookmarks => l10n.quickSwitcherBookmarksLabel,
    LocationTabPage.mentions => l10n.quickSwitcherMentionsLabel,
    LocationTabPage.notifications => l10n.navNotifications,
    LocationTabPage.you => l10n.navYou,
    LocationTabPage.unknown => productName,
  },
};

String locationTabSemanticLabel(
  String label,
  FluxerLocalizations l10n, {
  required int mentions,
  required bool unread,
  required bool inCall,
}) {
  final String state = mentions > 0
      ? l10n.tabsWithMentions(label, mentions)
      : unread
      ? l10n.tabsWithUnread(label)
      : label;
  return inCall ? l10n.tabsInCall(state) : state;
}
