import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' show Channel;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/guild_root_redirect.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/utils/channel_jump_link.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart'
    show ChannelType;
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/sheets/bottom_sheet.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/tab_group.dart';
import 'package:fluxer_app/features/shell/domain/tab_split.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/group_editor.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/shell/utils/tab_group_labels.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

void showTabLimitToast(ProviderContainer container) => container
    .read(toastProvider.notifier)
    .show(
      FluxerToast(
        message: container.read(appLocalizationsProvider).tabsLimitToast,
      ),
    );

void openRouteInBackgroundTab(ProviderContainer container, String route) {
  final OpenTabResult result = container
      .read(locationTabsProvider.notifier)
      .openInBackground(route);
  if (result == OpenTabResult.limitReached) {
    showTabLimitToast(container);
  }
}

Future<String> guildTabRoute(
  ProviderContainer container,
  String guildId,
) async {
  final String root = RoutePaths.guild(guildId);
  return await resolveGuildRootRedirect(
        guildId: guildId,
        fullPath: root,
        db: container.read(fluxerDatabaseProvider),
        currentUserId: container.read(currentUserIdProvider),
      ) ??
      root;
}

Future<void> openGuildInBackgroundTab(
  ProviderContainer container,
  String guildId,
) async => openRouteInBackgroundTab(
  container,
  await guildTabRoute(container, guildId),
);

String channelJumpRoute(ChannelJumpLink link) => switch (link) {
  MessageJumpLink(:final String messageId) when link.isDm =>
    RoutePaths.dmChannelMessage(link.channelId, messageId),
  MessageJumpLink(:final String messageId) => RoutePaths.guildChannelMessage(
    link.scope,
    link.channelId,
    messageId,
  ),
  _ when link.isDm => RoutePaths.dmChannel(link.channelId),
  _ => RoutePaths.guildChannel(link.scope, link.channelId),
};

Future<bool> openJumpLinkInBackgroundTab(
  ProviderContainer container,
  ChannelJumpLink link,
) async {
  if (!link.isDm) {
    final Channel? channel = await container
        .read(fluxerDatabaseProvider)
        .channelDao
        .getChannelById(link.channelId);
    if (channel == null ||
        ChannelType.fromWire(channel.type) == ChannelType.guildLink) {
      return false;
    }
  }
  openRouteInBackgroundTab(container, channelJumpRoute(link));
  return true;
}

Future<String> messageTabRoute(
  ProviderContainer container,
  Message message, {
  String? guildId,
}) async => channelJumpRoute(
  MessageJumpLink(
    scope:
        guildId ??
        (await container
                .read(fluxerDatabaseProvider)
                .channelDao
                .getChannelById(message.channelId))
            ?.guildId ??
        '@me',
    channelId: message.channelId,
    messageId: message.id,
  ),
);

Future<String> homeTabRoute(ProviderContainer container) async =>
    await resolveDmRootRedirect(
      uri: Uri(path: RoutePaths.me),
      db: container.read(fluxerDatabaseProvider),
    ) ??
    RoutePaths.me;

Future<void> openNewLocationTab(WidgetRef ref) async {
  final BuildContext? context = rootNavigatorKey.currentContext;
  if (context == null || !context.mounted) {
    return;
  }
  if (ref.read(quickSwitcherProvider).isOpen) {
    await QuickSwitcherBottomSheet.toggle(context, ref);
    return;
  }
  final LocationTabsState state = ref.read(locationTabsProvider);
  if (state.atLimit) {
    showTabLimitToast(ref.container);
    return;
  }
  final LocationTabs tabs = ref.read(locationTabsProvider.notifier);
  switch (state.newTabTarget) {
    case NewTabTarget.quickSwitcher:
      tabs.requestNewTab();
      await QuickSwitcherBottomSheet.show(context, ref);
    case NewTabTarget.home:
      tabs.openHome();
    case NewTabTarget.duplicate:
      tabs.duplicateActive();
  }
}

Offset stripMenuPosition(BuildContext context) {
  final RenderObject? box = context.findRenderObject();
  return box is RenderBox && box.hasSize
      ? box.localToGlobal(Offset(0, box.size.height + 4))
      : Offset.zero;
}

Future<void> _addToNewGroup(
  BuildContext host,
  WidgetRef ref,
  String tabId,
) async {
  final String? groupId = ref
      .read(locationTabsProvider.notifier)
      .createGroup(tabId);
  if (groupId != null && host.mounted) {
    await TabGroupEditor.show(host, ref, groupId);
  }
}

Future<void> showTabGroupMenu(
  WidgetRef ref,
  String groupId, {
  required Offset position,
}) async {
  final BuildContext? host = rootNavigatorKey.currentContext;
  final LocationTabsState state = ref.read(locationTabsProvider);
  final TabGroup? group = state.groupWithId(groupId);
  if (host == null || !host.mounted || group == null) {
    return;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(host);
  final LocationTabs tabs = ref.read(locationTabsProvider.notifier);
  await FluxerActionMenu.show(
    host,
    position: position,
    builder: (BuildContext context, VoidCallback close) {
      VoidCallback run(VoidCallback action) => () {
        close();
        action();
      };
      return <Widget>[
        FluxerMenuItem(
          label: l10n.tabsGroupEdit,
          icon: PhosphorIconsFill.pencilSimple,
          onPressed: run(
            () => unawaited(TabGroupEditor.show(host, ref, groupId)),
          ),
        ),
        FluxerMenuItem(
          label: group.collapsed
              ? l10n.tabsGroupExpand
              : l10n.tabsGroupCollapse,
          icon: group.collapsed
              ? PhosphorIconsBold.caretDown
              : PhosphorIconsBold.caretUp,
          onPressed: run(() => tabs.toggleGroupCollapsed(groupId)),
        ),
        const FluxerMenuDivider(),
        FluxerMenuItem(
          label: l10n.tabsGroupUngroup,
          onPressed: run(() => tabs.ungroup(groupId)),
        ),
        FluxerMenuItem(
          label: l10n.tabsGroupClose,
          icon: PhosphorIconsBold.x,
          enabled: state.canCloseGroup(groupId),
          onPressed: run(() => tabs.closeGroup(groupId)),
        ),
      ];
    },
  );
}

List<Widget> splitViewMenuItems(
  WidgetRef ref,
  FluxerLocalizations l10n, {
  required String tabId,
  required bool withClose,
  required VoidCallback close,
}) {
  final LocationTabs tabs = ref.read(locationTabsProvider.notifier);
  final LocationTabsState state = ref.read(locationTabsProvider);
  VoidCallback run(VoidCallback action) => () {
    close();
    action();
  };
  return <Widget>[
    if (tabs.canReverseSplit)
      FluxerMenuItem(
        label: l10n.tabsSplitReverse,
        icon: PhosphorIconsBold.arrowsLeftRight,
        onPressed: run(tabs.reverseSplit),
      ),
    FluxerMenuItem(
      label: l10n.tabsSplitExit,
      icon: PhosphorIconsFill.squareSplitHorizontal,
      onPressed: run(tabs.exitSplit),
    ),
    if (withClose)
      FluxerMenuItem(
        label: l10n.tabsClose,
        icon: PhosphorIconsBold.x,
        enabled: state.canClose(tabId, evenIfPinned: true),
        onPressed: run(() => tabs.close(tabId, evenIfPinned: true)),
      ),
  ];
}

Future<void> showSplitViewMenu(
  WidgetRef ref,
  String tabId, {
  required Offset position,
}) async {
  final BuildContext? host = rootNavigatorKey.currentContext;
  if (host == null || !host.mounted) {
    return;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(host);
  await FluxerActionMenu.show(
    host,
    position: position,
    builder: (BuildContext context, VoidCallback close) => splitViewMenuItems(
      ref,
      l10n,
      tabId: tabId,
      withClose: true,
      close: close,
    ),
  );
}

Future<void> showLocationTabMenu(
  WidgetRef ref,
  LocationTab tab, {
  required Offset position,
}) async {
  final BuildContext? host = rootNavigatorKey.currentContext;
  if (host == null || !host.mounted) {
    return;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(host);
  final LocationTabsState state = ref.read(locationTabsProvider);
  final LocationTabs tabs = ref.read(locationTabsProvider.notifier);
  final int index = state.tabs.indexWhere((LocationTab t) => t.id == tab.id);
  final bool hasOthers = state.tabs.any(
    (LocationTab other) => other.id != tab.id && !other.pinned,
  );
  final List<TabGroup> otherGroups = state.groups
      .where((TabGroup group) => group.id != tab.groupId)
      .toList();
  final bool hasRight = state.tabs
      .skip(index + 1)
      .any((LocationTab other) => !other.pinned);
  await FluxerActionMenu.show(
    host,
    position: position,
    builder: (BuildContext context, VoidCallback close) {
      VoidCallback run(VoidCallback action) => () {
        close();
        action();
      };
      final String? activeId = state.activeId;
      final TabSplit? split = state.pairedSplit;
      final bool canOpenInSplit =
          activeId != null &&
          state.shownSplit?.rightId != tab.id &&
          tabs.canPair(activeId, tab.id);
      return <Widget>[
        if (canOpenInSplit) ...<Widget>[
          FluxerMenuItem(
            label: l10n.tabsSplitOpen,
            icon: PhosphorIconsFill.squareSplitHorizontal,
            onPressed: run(() => tabs.openSplit(activeId, tab.id)),
          ),
          const FluxerMenuDivider(),
        ],
        if (split != null && split.contains(tab.id)) ...<Widget>[
          ...splitViewMenuItems(
            ref,
            l10n,
            tabId: tab.id,
            withClose: false,
            close: close,
          ),
          const FluxerMenuDivider(),
        ],
        FluxerMenuItem(
          label: l10n.tabsGroupAddNew,
          icon: PhosphorIconsFill.folderSimplePlus,
          onPressed: run(() => unawaited(_addToNewGroup(host, ref, tab.id))),
        ),
        if (otherGroups.isNotEmpty)
          fluxerAdaptiveSubmenuItem(
            hostContext: host,
            label: l10n.tabsGroupAdd,
            close: close,
            builder: (_, VoidCallback close) => <Widget>[
              for (final TabGroup group in otherGroups)
                FluxerMenuItem(
                  label: tabGroupName(group, l10n),
                  icon: PhosphorIconsFill.circle,
                  iconColor: group.color.color,
                  onPressed: () {
                    close();
                    tabs.addToGroup(tab.id, group.id);
                  },
                ),
            ],
          ),
        if (tab.groupId != null)
          FluxerMenuItem(
            label: l10n.tabsGroupRemove,
            icon: PhosphorIconsFill.folderSimpleMinus,
            onPressed: run(() => tabs.removeFromGroup(tab.id)),
          ),
        const FluxerMenuDivider(),
        FluxerMenuItem(
          label: tab.pinned ? l10n.tabsUnpin : l10n.tabsPin,
          icon: tab.pinned
              ? PhosphorIconsFill.pushPinSlash
              : PhosphorIconsFill.pushPin,
          onPressed: run(() => tabs.togglePin(tab.id)),
        ),
        FluxerMenuItem(
          label: l10n.tabsClose,
          icon: PhosphorIconsBold.x,
          enabled: state.canClose(tab.id, evenIfPinned: true),
          onPressed: run(() => tabs.close(tab.id, evenIfPinned: true)),
        ),
        FluxerMenuItem(
          label: l10n.tabsCloseOthers,
          enabled: hasOthers,
          onPressed: run(() => tabs.closeOthers(tab.id)),
        ),
        FluxerMenuItem(
          label: l10n.tabsCloseRight,
          enabled: hasRight,
          onPressed: run(() => tabs.closeToRight(tab.id)),
        ),
      ];
    },
  );
}
