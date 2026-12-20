import 'dart:async';
import 'dart:math';

import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Channel;
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/permissions/channel_effective_permissions.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/session_recovery_provider.dart';
import 'package:fluxer_app/core/providers/guild_last_channel_memory_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_motion_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/sheets/create_category_sheet.dart';
import 'package:fluxer_app/features/channels/presentation/sheets/create_channel_sheet.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/hover_preload.dart';
import 'package:fluxer_app/features/chat/utils/messages/delete_my_messages_in_channel_action.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/dm_navbar_context_menu.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/dm_navbar_item.dart';
import 'package:fluxer_app/features/dm/providers/dm_mute_provider.dart';
import 'package:fluxer_app/features/dm/providers/dm_providers.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/dm/providers/folder_view_model.dart';
import 'package:fluxer_app/features/dm/providers/pinned_provider.dart';
import 'package:fluxer_app/features/dm/providers/unread_dm_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/favorites/providers/unread_provider.dart';
import 'package:fluxer_app/features/favorites/utils/channel_labels.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/guilds/data/guild_user_settings_repository.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/domain/invite_people_recipient.dart';
import 'package:fluxer_app/features/guilds/presentation/invite_people_flow.dart';
import 'package:fluxer_app/features/guilds/presentation/modals/add_guild_modal.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/drag_wrapper.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/folder_context_menu.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/folder_menu_data.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/folder_settings_modal.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/guild_bottom_sheet.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/guild_context_menu.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/guild_menu_data.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/icon_peek_menu.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/navbar_dm_transition.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/navbar_scroll_targets.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/navbar_tooltip_stage_line.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/rail_drag_auto_scroll.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/rail_item_semantics.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/rail_menus/add_community.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/rail_menus/favorites.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/rail_menus/help.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/rail_menus/home.dart';
import 'package:fluxer_app/features/guilds/presentation/'
    'widgets/scroll_indicator.dart';
import 'package:fluxer_app/features/guilds/providers/add_guild_enabled_provider.dart';
import 'package:fluxer_app/features/guilds/providers/channel_member_count_cache_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_drag_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/guilds/providers/guild_mute_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_sync_provider.dart';
import 'package:fluxer_app/features/guilds/providers/navbar_scroll_store_provider.dart';
import 'package:fluxer_app/features/guilds/providers/organized_guild_list_provider.dart';
import 'package:fluxer_app/features/guilds/providers/permissions_provider.dart';
import 'package:fluxer_app/features/guilds/providers/read_state_provider.dart';
import 'package:fluxer_app/features/guilds/providers/read_state_ready_provider.dart';
import 'package:fluxer_app/features/guilds/providers/visible_unavailable_guild_count_provider.dart';
import 'package:fluxer_app/features/guilds/providers/voice_provider.dart';
import 'package:fluxer_app/features/guilds/utils/folder_icon.dart';
import 'package:fluxer_app/features/guilds/utils/folder_menu_actions.dart';
import 'package:fluxer_app/features/guilds/utils/guild_features.dart';
import 'package:fluxer_app/features/guilds/utils/guild_settings_actions.dart';
import 'package:fluxer_app/features/guilds/utils/invites/invite_people_actions.dart';
import 'package:fluxer_app/features/guilds/utils/invites/invite_people_recipients.dart';
import 'package:fluxer_app/features/guilds/utils/leave_guild_action.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo_format.dart';
import 'package:fluxer_app/features/input/providers/keyboard_mode_provider.dart';
import 'package:fluxer_app/features/moderation/domain/iar_context.dart';
import 'package:fluxer_app/features/moderation/presentation/report_flow/open_report_flow.dart';
import 'package:fluxer_app/features/settings/domain/guild/settings_tab.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/synced_extras_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/shell/navigation/drawer_navigation_coordinator.dart';
import 'package:fluxer_app/features/shell/navigation/root_overlay_navigation.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/new_tab_click_area.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/shell_strip.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_actions.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_guild_acronym.dart';
import 'package:fluxer_app/features/ui/keybind_hint/fluxer_keybind_hint.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip_keybind_hint.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_guild_line.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/external_links/external_link_handler.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';
import 'package:fluxer_app/shared/utils/display_name.dart';
import 'package:fluxer_app/shared/utils/navigation_item_semantics.dart';
import 'package:fluxer_app/shared/utils/user_date_formatting.dart';
import 'package:fluxer_app/shared/widgets/debug_bottom_sheet.dart';
import 'package:fluxer_app/shared/widgets/window_hover_controls.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_dart/gateway.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show NumberFormat;

part 'navbar_dashed_icon.dart';
part 'navbar_folder.dart';
part 'navbar_home_buttons.dart';
part 'navbar_indicators.dart';
part 'navbar_list_item.dart';
part 'navbar_list_item_state.dart';
part 'navbar_tooltip.dart';

enum _NavbarListEntryKind {
  directMessages,
  favorites,
  allowlistedDm,
  regularDm,
  divider,
  unavailableGuilds,
  organizedGuild,
  organizedFolder,
  exploreCommunities,
  addCommunity,
  help,
}

class _NavbarListEntry {
  const _NavbarListEntry({
    required this.kind,
    this.dm,
    this.organizedItem,
    this.unavailableCount,
  });

  final _NavbarListEntryKind kind;
  final DmChannel? dm;
  final GuildNavbarItem? organizedItem;
  final int? unavailableCount;
}

class GuildNavbar extends ConsumerStatefulWidget {
  const GuildNavbar({this.showEndBorder = true, super.key});

  final bool showEndBorder;

  @override
  ConsumerState<GuildNavbar> createState() => _GuildNavbarState();
}

class _GuildNavbarState extends ConsumerState<GuildNavbar> {
  late final ScrollController _scrollController;
  final Map<String, GlobalKey> _itemKeys = <String, GlobalKey>{};
  List<_NavbarListEntry> _indicatorEntries = const <_NavbarListEntry>[];
  Map<String, List<Guild>> _indicatorFolderGuilds =
      const <String, List<Guild>>{};
  late final GuildScrollIndicatorController _scrollIndicator;
  bool _restoring = false;
  bool _needsScrollClamp = false;
  GuildNavbarScrollStore? _scrollStore;
  List<DmChannel> _railDms = const <DmChannel>[];
  Set<String> _permissionGuildIds = const <String>{};
  final Set<String> _enteringDmIds = <String>{};
  final Set<String> _exitingDmIds = <String>{};
  bool _railDmsSeeded = false;

  @override
  void initState() {
    super.initState();
    _scrollStore = ref.read(guildNavbarScrollStoreProvider);
    final double savedOffset = _scrollStore?.offset ?? 0;
    _needsScrollClamp = savedOffset > 0;
    _scrollController = ScrollController(initialScrollOffset: savedOffset)
      ..addListener(_persistScroll);
    _scrollIndicator = GuildScrollIndicatorController(
      scrollController: _scrollController,
      itemKeys: _itemKeys,
      resolveSeverity: _resolveGuildScrollSeverity,
      isMounted: () => mounted,
      hideTopWhen: (double scrollOffset) => scrollOffset < 80,
      orderedIds: _indicatorOrder,
    )..attach();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _prefetchGuildPermissions(
        _guildIdsOf(ref.read(organizedGuildListProvider)),
      );
      unawaited(ref.read(guildLastChannelMemoryProvider).seedMemory());
      _clampScrollOffset();
      _scrollIndicator.scheduleUpdate();
    });
  }

  List<String> _indicatorOrder() {
    return guildNavbarScrollIndicatorOrder(
      items: _indicatorItems(),
      expandedFolderIds: ref.read(folderExpandedStateProvider),
    );
  }

  Iterable<GuildNavbarItem> _indicatorItems() sync* {
    for (final _NavbarListEntry entry in _indicatorEntries) {
      if (entry.organizedItem case final GuildNavbarItem item) {
        yield item;
      }
    }
  }

  void _persistScroll() {
    if (_restoring) {
      return;
    }
    if (_scrollStore != null && _scrollController.hasClients) {
      _scrollStore!.offset = _scrollController.offset;
    }
  }

  void _clampScrollOffset() {
    if (!_needsScrollClamp || !_scrollController.hasClients) {
      return;
    }
    final double maxExtent = _scrollController.position.maxScrollExtent;
    if (maxExtent <= 0) {
      return;
    }
    final double saved = _scrollStore?.offset ?? 0;
    final double target = saved.clamp(0, maxExtent);
    if ((_scrollController.offset - target).abs() > 0.5) {
      _restoring = true;
      _scrollController.jumpTo(target);
      _restoring = false;
    }
    _needsScrollClamp = false;
    _scrollIndicator.scheduleUpdate();
  }

  void _scheduleScrollClamp() {
    if (!_needsScrollClamp) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _clampScrollOffset();
    });
  }

  static Set<String> _guildIdsOf(List<GuildNavbarItem> items) => <String>{
    for (final Guild guild in flattenOrganizedGuildList(items)) guild.id,
  };

  void _prefetchGuildPermissions(Set<String> guildIds) {
    _permissionGuildIds = guildIds;
    unawaited(
      ref
          .read(guildPermissionsProvider(readAccountUserId(ref)).notifier)
          .prefetch(guildIds),
    );
  }

  List<_NavbarListEntry> _buildNavbarEntries({
    required bool showFavorites,
    required List<DmChannel> allowlistedDms,
    required List<DmChannel> regularDms,
    required bool dmItemsVisible,
    required int pendingUnavailableCount,
    required List<GuildNavbarItem> organizedItems,
    required bool showAddCommunity,
    required bool showExplore,
    required bool hideDirectMessages,
    bool showHelp = true,
  }) {
    final List<_NavbarListEntry> entries = <_NavbarListEntry>[];
    if (!hideDirectMessages) {
      entries.add(
        const _NavbarListEntry(kind: _NavbarListEntryKind.directMessages),
      );
    }
    if (showFavorites) {
      entries.add(const _NavbarListEntry(kind: _NavbarListEntryKind.favorites));
    }
    if (!hideDirectMessages) {
      for (final DmChannel dm in allowlistedDms) {
        entries.add(
          _NavbarListEntry(kind: _NavbarListEntryKind.allowlistedDm, dm: dm),
        );
      }
      if (dmItemsVisible) {
        for (final DmChannel dm in regularDms) {
          entries.add(
            _NavbarListEntry(kind: _NavbarListEntryKind.regularDm, dm: dm),
          );
        }
      }
    }
    entries.add(const _NavbarListEntry(kind: _NavbarListEntryKind.divider));
    if (pendingUnavailableCount > 0) {
      entries.add(
        _NavbarListEntry(
          kind: _NavbarListEntryKind.unavailableGuilds,
          unavailableCount: pendingUnavailableCount,
        ),
      );
    }
    for (final GuildNavbarItem item in organizedItems) {
      switch (item) {
        case GuildNavbarGuild():
          entries.add(
            _NavbarListEntry(
              kind: _NavbarListEntryKind.organizedGuild,
              organizedItem: item,
            ),
          );
        case GuildNavbarFolder():
          entries.add(
            _NavbarListEntry(
              kind: _NavbarListEntryKind.organizedFolder,
              organizedItem: item,
            ),
          );
      }
    }
    if (showExplore) {
      entries.add(
        const _NavbarListEntry(kind: _NavbarListEntryKind.exploreCommunities),
      );
    }
    if (showAddCommunity) {
      entries.add(
        const _NavbarListEntry(kind: _NavbarListEntryKind.addCommunity),
      );
    }
    if (showHelp) {
      entries.add(const _NavbarListEntry(kind: _NavbarListEntryKind.help));
    }
    return entries;
  }

  List<DmChannel> _reconcileRailDms(
    List<DmChannel> next, {
    required bool animate,
  }) {
    final Set<String> nextIds = <String>{
      for (final DmChannel dm in next) dm.id,
    };
    final Set<String> previousIds = <String>{
      for (final DmChannel dm in _railDms) dm.id,
    };
    if (_railDmsSeeded && animate) {
      _enteringDmIds.addAll(nextIds.difference(previousIds));
    }
    _railDmsSeeded = true;
    _exitingDmIds.removeAll(nextIds);
    final List<DmChannel> result = <DmChannel>[...next];
    if (animate) {
      for (var i = 0; i < _railDms.length; i++) {
        final DmChannel dm = _railDms[i];
        if (nextIds.contains(dm.id)) {
          continue;
        }
        _exitingDmIds.add(dm.id);
        result.insert(min(i, result.length), dm);
      }
    } else {
      _exitingDmIds.clear();
    }
    _railDms = result;
    return result;
  }

  Key? _entryKey(_NavbarListEntry entry) {
    if (entry.dm case final DmChannel dm) {
      return ValueKey<String>('dm-${dm.id}');
    }
    if (entry.organizedItem case final GuildNavbarFolder folder) {
      return _itemKeys.putIfAbsent(
        guildFolderScrollIndicatorId(folder.id),
        GlobalKey.new,
      );
    }
    return null;
  }

  void _handleRailDmExited(String channelId) {
    if (!mounted || !_exitingDmIds.remove(channelId)) {
      return;
    }
    setState(() {
      _railDms = _railDms.where((DmChannel dm) => dm.id != channelId).toList();
    });
  }

  @override
  void dispose() {
    _persistScroll();
    _scrollController
      ..removeListener(_persistScroll)
      ..dispose();
    _scrollIndicator.detach();
    super.dispose();
  }

  GuildScrollIndicatorSeverity? _resolveGuildScrollSeverity(String id) {
    return guildNavbarScrollIndicatorSeverity(
      id: id,
      folderGuilds: _indicatorFolderGuilds,
      readStates: ref.read(guildReadStateProvider),
    );
  }

  @override
  Widget build(BuildContext context) {
    _scrollStore = ref.read(guildNavbarScrollStoreProvider);
    final organizedItems = ref.watch(organizedGuildListProvider);
    final pendingUnavailableCount = ref.watch(
      visibleUnavailableGuildCountProvider,
    );

    final dmFolderState = ref.watch(dmFolderProvider);
    final collapseDMs = ref.watch(
      appearancePreferencesProvider.select((s) => s.collapseDMs),
    );
    ref.watch(unreadDmChannelsProvider.select(dmNavbarMembershipToken));
    final List<DmChannel> unreadDms = _reconcileRailDms(
      ref.read(unreadDmChannelsProvider).channels,
      animate: context.motion.panel != Duration.zero,
    );
    final showFavorites = ref.watch(
      appearancePreferencesProvider.select((s) => s.showFavorites),
    );

    final List<DmChannel> allowlistedDms;
    final List<DmChannel> regularDms;

    if (collapseDMs && !dmFolderState.expanded) {
      allowlistedDms = unreadDms
          .where((dm) => dmFolderState.allowlistedIds.contains(dm.id))
          .toList();
      regularDms = unreadDms
          .where((dm) => !dmFolderState.allowlistedIds.contains(dm.id))
          .toList();
    } else {
      allowlistedDms = [];
      regularDms = unreadDms;
    }

    final dmItemsVisible = !collapseDMs || dmFolderState.expanded;

    ref
      ..listen<List<GuildNavbarItem>>(organizedGuildListProvider, (
        List<GuildNavbarItem>? previous,
        List<GuildNavbarItem> next,
      ) {
        final Set<String> guildIds = _guildIdsOf(next);
        if (!setEquals(guildIds, _permissionGuildIds)) {
          _prefetchGuildPermissions(guildIds);
        }
        if (_needsScrollClamp && next.isNotEmpty) {
          _scheduleScrollClamp();
        }
      })
      ..listen<int>(gatewayFullRecoveryProvider, (_, _) {
        _prefetchGuildPermissions(
          _guildIdsOf(ref.read(organizedGuildListProvider)),
        );
      })
      ..listen(guildReadStateProvider, (_, _) {
        _scrollIndicator.scheduleUpdate();
      })
      ..listen(folderExpandedStateProvider, (_, _) {
        _scrollIndicator.scheduleUpdate();
      });

    final bool showAddCommunity = ref.watch(addGuildEnabledProvider);
    final bool showExplore = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.exploreAvailable),
    );
    final bool hideDirectMessages = ref.watch(
      instanceRuntimeConfigProvider.select(
        (config) => config.directMessagesDisabled,
      ),
    );
    final double topPadding = max<double>(MediaQuery.paddingOf(context).top, 4);
    final List<_NavbarListEntry> navbarEntries = _buildNavbarEntries(
      showFavorites: showFavorites,
      allowlistedDms: allowlistedDms,
      regularDms: regularDms,
      dmItemsVisible: dmItemsVisible,
      pendingUnavailableCount: pendingUnavailableCount,
      organizedItems: organizedItems,
      showAddCommunity: showAddCommunity,
      showExplore: showExplore,
      hideDirectMessages: hideDirectMessages,
      showHelp: !ref.watch(
        syncedExtrasPreferencesProvider.select(
          (SyncedExtrasState state) => state.hideHelpButton,
        ),
      ),
    );
    _indicatorEntries = navbarEntries;
    _indicatorFolderGuilds = guildNavbarScrollIndicatorFolderGuilds(
      _indicatorItems(),
    );
    final Map<Key, int> keyedEntryIndex = <Key, int>{
      for (var i = 0; i < navbarEntries.length; i++)
        if (_entryKey(navbarEntries[i]) case final Key key) key: i,
    };
    final guildListView = ListView.builder(
      scrollCacheExtent: const ScrollCacheExtent.pixels(600),
      controller: _scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.only(top: topPadding, bottom: 8),
      itemCount: navbarEntries.length,
      findChildIndexCallback: (Key key) => keyedEntryIndex[key],
      itemBuilder: (BuildContext context, int index) {
        return _buildNavbarListItem(
          context,
          entry: navbarEntries[index],
          collapseDMs: collapseDMs,
        );
      },
    );

    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Container(
      width: kGuildNavbarWidth,
      decoration: BoxDecoration(
        color: context.colors.serverSidebarBackground,
        border: widget.showEndBorder
            ? BorderDirectional(
                end: BorderSide(color: context.colors.borderColor),
              )
            : null,
      ),
      child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
        child: GuildScrollIndicatorLayer(
          controller: _scrollIndicator,
          label: l10n.scrollIndicatorNew,
          topInset: kGuildScrollIndicatorEdgeInset + topPadding,
          child: GuildRailDragAutoScroll(
            controller: _scrollController,
            topInset: topPadding,
            child: FluxerRovingFocusList(
              enabled: ref.watch(keyboardModeProvider),
              child: guildListView,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavbarListItem(
    BuildContext context, {
    required _NavbarListEntry entry,
    required bool collapseDMs,
  }) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    switch (entry.kind) {
      case _NavbarListEntryKind.directMessages:
        return const _HomeDmButton();
      case _NavbarListEntryKind.favorites:
        return const _FavoritesButton();
      case _NavbarListEntryKind.allowlistedDm:
        final DmChannel dm = entry.dm!;
        return GuildNavbarDmTransition(
          key: _entryKey(entry),
          visible: !_exitingDmIds.contains(dm.id),
          animateIn: _enteringDmIds.remove(dm.id),
          onExited: () => _handleRailDmExited(dm.id),
          child: DmNavbarItem(
            channelId: dm.id,
            recipientId: dm.recipientId,
            displayName: dm.name ?? l10n.favoritesDirectMessageSubtitle,
            type: dm.type,
            onContextMenu: (Offset position) => _handleDmContextMenu(
              context,
              position: position,
              dm: dm,
              isCollapsed: collapseDMs,
              isAllowlisted: true,
            ),
          ),
        );
      case _NavbarListEntryKind.regularDm:
        final DmChannel dm = entry.dm!;
        return GuildNavbarDmTransition(
          key: _entryKey(entry),
          visible: !_exitingDmIds.contains(dm.id),
          animateIn: _enteringDmIds.remove(dm.id),
          onExited: () => _handleRailDmExited(dm.id),
          child: DmNavbarItem(
            channelId: dm.id,
            recipientId: dm.recipientId,
            displayName: dm.name ?? l10n.favoritesDirectMessageSubtitle,
            type: dm.type,
            onContextMenu: (Offset position) => _handleDmContextMenu(
              context,
              position: position,
              dm: dm,
              isCollapsed: collapseDMs,
              isAllowlisted: false,
            ),
          ),
        );
      case _NavbarListEntryKind.divider:
        return _SidebarDivider(color: context.colors.backgroundModifierHover);
      case _NavbarListEntryKind.unavailableGuilds:
        return _UnavailableGuildsIndicator(count: entry.unavailableCount ?? 0);
      case _NavbarListEntryKind.organizedGuild:
        final GuildNavbarGuild guildItem =
            entry.organizedItem! as GuildNavbarGuild;
        final Guild guild = guildItem.guild;
        return Consumer(
          builder: (context, ref, child) {
            final unread = ref.watch(
              guildReadStateProvider.select((s) => s[guild.id]),
            );
            final GlobalKey<_GuildListItemState> itemKey =
                _itemKeys.putIfAbsent(
                      guild.id,
                      GlobalKey<_GuildListItemState>.new,
                    )
                    as GlobalKey<_GuildListItemState>;
            final bool hasUnread =
                !guild.unavailable && (unread?.hasUnread ?? false);
            return GuildDragWrapper(
              key: ValueKey<String>('guild-${guild.id}'),
              itemId: guild.id,
              isFolder: false,
              enabled: !guild.unavailable,
              dragFeedback: GuildDragFeedback(
                label: guild.name,
                iconUrl: guild.iconUrl,
                isUnavailable: guild.unavailable,
              ),
              peekMenu: buildGuildPeekMenuConfig(
                context,
                guild: guild,
                hasUnread: hasUnread,
                onAction:
                    (
                      BuildContext actionContext,
                      GuildIconPeekAction action,
                    ) async {
                      await itemKey.currentState?.handlePeekAction(
                        actionContext,
                        action,
                      );
                    },
              ),
              child: _buildGuildItem(context, guild: guild, itemKey: itemKey),
            );
          },
        );
      case _NavbarListEntryKind.organizedFolder:
        final GuildNavbarFolder folderItem =
            entry.organizedItem! as GuildNavbarFolder;
        return KeyedSubtree(
          key: _entryKey(entry),
          child: _GuildFolderWidget(
            key: ValueKey<String>('folder-${folderItem.id}'),
            folder: folderItem,
            resolveGuildItemKey: (String guildId) =>
                _itemKeys.putIfAbsent(
                      guildId,
                      GlobalKey<_GuildListItemState>.new,
                    )
                    as GlobalKey<_GuildListItemState>,
          ),
        );
      case _NavbarListEntryKind.exploreCommunities:
        final bool isDiscover = ref.watch(
          currentLocationProvider.select(
            (String l) => l == RoutePaths.discover,
          ),
        );
        return NewTabClickArea(
          route: RoutePaths.discover,
          child: _DashedGuildIcon(
            label: l10n.guildNavbarExploreDiscoverableCommunities,
            icon: PhosphorIconsFill.compass,
            isSelected: isDiscover,
            onTap: () {
              if (ref.read(currentLocationProvider) == RoutePaths.discover) {
                return;
              }
              openDiscover(context, ref);
            },
          ),
        );
      case _NavbarListEntryKind.addCommunity:
        return _DashedGuildIcon(
          label: l10n.guildNavbarAddCommunity,
          icon: PhosphorIconsBold.plus,
          onTap: () => unawaited(showAddGuildModal(context, ref)),
          onContextMenu: (Offset position) =>
              showAddGuildButtonMenu(context, ref, position: position),
          keybindAction: KeybindAction.navAddGuild,
        );
      case _NavbarListEntryKind.help:
        return _DashedGuildIcon(
          label: l10n.guildNavbarHelp,
          icon: PhosphorIconsBold.questionMark,
          keybindAction: KeybindAction.miscHelp,
          onTap: () =>
              handleExternalLinkTap(context, InstanceConstants.helpCenterUrl),
          onContextMenu: (Offset position) =>
              showHelpButtonMenu(context, ref, position: position),
        );
    }
  }

  Future<void> _handleDmContextMenu(
    BuildContext context, {
    required Offset position,
    required DmChannel dm,
    required bool isCollapsed,
    required bool isAllowlisted,
  }) async {
    final isGroupDm = isDmGroupType(dm.type);
    final pinnedIds = ref.read(pinnedDmChannelIdsProvider).value ?? {};
    final mutedIds = ref.read(mutedDmChannelIdsProvider).value ?? {};
    final action = await showDmNavbarContextMenu(
      context,
      position: position,
      channelId: dm.id,
      hasUnread: ref.read(unreadDmChannelsProvider).hasUnread(dm.id),
      isMuted: mutedIds.contains(dm.id),
      isPinned: pinnedIds.contains(dm.id),
      isCollapsed: isCollapsed,
      isAllowlisted: isAllowlisted,
      isGroupDm: isGroupDm,
      tabsShown: ShellTabStrip.showsTabs(context),
    );

    if (action == null || !context.mounted) {
      return;
    }

    final l10n = FluxerLocalizations.of(context);
    final dmFolderNotifier = ref.read(dmFolderProvider.notifier);

    switch (action) {
      case DmNavbarAction.openInNewTab:
        openRouteInBackgroundTab(ref.container, RoutePaths.dmChannel(dm.id));
      case DmNavbarAction.markAsRead:
        unawaited(ref.read(dmRepositoryProvider).markAsRead(dm.id));
      case DmNavbarAction.alwaysShow:
        dmFolderNotifier.addToAllowlist(dm.id);
      case DmNavbarAction.removeAlwaysShow:
        dmFolderNotifier.removeFromAllowlist(dm.id);
      case DmNavbarAction.deleteMyMessages:
        unawaited(
          confirmAndDeleteMyMessagesInChannel(
            context,
            ref,
            channelId: dm.id,
            isPrivateConversation: true,
          ),
        );
      case DmNavbarAction.closeDm:
        await _confirmCloseDm(context, dm: dm);
      case DmNavbarAction.copyChannelId:
        unawaited(copyToClipboard(context: context, value: dm.id));
      case DmNavbarAction.copyUserId:
        unawaited(copyToClipboard(context: context, value: dm.recipientId));
      case DmNavbarAction.pinDm:
        unawaited(ref.read(dmRepositoryProvider).pinDm(dm.id));
        ref
            .read(toastProvider.notifier)
            .show(
              FluxerToast(
                message: l10n.dmPinned,
                variant: FluxerToastVariant.success,
              ),
            );
      case DmNavbarAction.unpinDm:
        unawaited(ref.read(dmRepositoryProvider).unpinDm(dm.id));
        ref
            .read(toastProvider.notifier)
            .show(
              FluxerToast(
                message: l10n.dmUnpinned,
                variant: FluxerToastVariant.success,
              ),
            );
      case DmNavbarAction.mute:
        unawaited(ref.read(dmRepositoryProvider).muteDm(dm.id));
        ref
            .read(toastProvider.notifier)
            .show(
              FluxerToast(
                message: l10n.dmMuted,
                variant: FluxerToastVariant.success,
              ),
            );
      case DmNavbarAction.unmute:
        unawaited(ref.read(dmRepositoryProvider).unmuteDm(dm.id));
        ref
            .read(toastProvider.notifier)
            .show(
              FluxerToast(
                message: l10n.dmUnmuted,
                variant: FluxerToastVariant.success,
              ),
            );
    }
  }

  Future<void> _createChannelOrExplain(Future<Object?> request) async {
    try {
      await request;
    } on Object catch (error) {
      await showApiErrorFromRoot(ApiErrorAction.generic, error);
    }
  }

  Future<void> _confirmCloseDm(
    BuildContext context, {
    required DmChannel dm,
  }) async {
    final l10n = FluxerLocalizations.of(context);
    final db = ref.read(fluxerDatabaseProvider);
    final user = await db.userDao.getUserById(dm.recipientId);
    final relationship = isDmGroupType(dm.type)
        ? null
        : await db.relationshipDao.getRelationship(dm.recipientId);
    final username = resolveDisplayName(
      friendNickname: relationship?.nickname,
      globalName: user?.globalName,
      username: user?.username ?? dm.recipientId,
    );

    if (!context.mounted) {
      return;
    }

    final bool isGroup = isDmGroupType(dm.type);
    await FluxerConfirmModal.show(
      context,
      title: isGroup ? l10n.dmLeaveGroup : l10n.dmCloseDmConfirmTitle,
      description: isGroup
          ? l10n.channelDetailsLeaveGroupDescription(username)
          : l10n.dmCloseDmConfirmDescription(username),
      confirmLabel: isGroup ? l10n.dmLeaveGroup : l10n.dmCloseDm,
      isDanger: true,
      onConfirm: () {
        unawaited(
          ref
              .read(dmViewModelProvider.notifier)
              .closeDmChannel(dm.id, isGroup: isGroup),
        );
      },
    );
  }

  Widget _buildGuildItem(
    BuildContext context, {
    required Guild guild,
    required GlobalKey<_GuildListItemState> itemKey,
  }) {
    return Consumer(
      builder: (context, ref, child) {
        final FluxerLocalizations l10n = FluxerLocalizations.of(context);
        final unread = ref.watch(
          guildReadStateProvider.select((s) => s[guild.id]),
        );
        final guildUnreadReady = ref.watch(guildReadStateReadyProvider);
        final muteState = ref.watch(guildMuteProvider(guild.id)).value;
        final voiceActivity = ref.watch(guildVoiceActivityProvider(guild.id));
        final permissions = ref.watch(
          guildPermissionsProvider(
            watchAccountUserId(ref),
          ).select((s) => s[guild.id] ?? 0),
        );
        final invitesPaused =
            guild.features.contains('INVITES_DISABLED') &&
            hasPermission(permissions, PermissionBits.manageGuild);
        final currentUserId = ref.watch(currentUserIdProvider);
        final developerMode = ref.watch(
          userSettingsViewModelProvider.select((s) => s.developerMode),
        );
        final bool isSelected = ref.watch(
          activeGuildIdProvider.select((String? id) => id == guild.id),
        );
        return _GuildListItem(
          key: itemKey,
          label: guild.name,
          guild: guild,
          isSelected: isSelected,
          permissions: permissions,
          isOwner: guild.ownerId == currentUserId,
          iconUrl: guild.iconUrl,
          isUnavailable: guild.unavailable,
          isMuted: muteState?.isMuted ?? false,
          muteEndTime: muteState?.muteEndTime,
          hideMutedChannels: muteState?.hideMutedChannels ?? false,
          voiceActivity: voiceActivity,
          hasUnread: !guild.unavailable && (unread?.hasUnread ?? false),
          mentionCount: guild.unavailable ? 0 : unread?.mentionCount ?? 0,
          guildUnreadReady: guildUnreadReady,
          invitesPaused: invitesPaused,
          developerMode: developerMode,
          enableLongPressMenu: !isMobileLayout(context),
          resolveTabRoute: () => guildTabRoute(ref.container, guild.id),
          onTap: () {
            unawaited(
              DrawerNavigationCoordinator.selectGuild(ref.container, guild.id),
            );
          },
          onMenuOpened: () {
            ref
                .read(guildSyncProvider(readAccountUserId(ref)).notifier)
                .syncIfNeeded(guild.id);
          },
          resolveMenuPermissions: () =>
              _resolveGuildMenuPermissions(ref, guild.id),
          resolveCanInvite: () => _resolveGuildCanInvite(ref, guild.id),
          onMarkAsRead: () {
            unawaited(
              markGuildAsRead(
                guild.id,
                ref.read(fluxerDatabaseProvider),
                ref.read(fluxerClientProvider),
              ),
            );
          },
          onLeaveGuild: () {
            unawaited(leaveGuildAndCleanup(ref, guild.id));
          },
          onDeleteMyMessages: (guildId) async {
            await ref
                .read(fluxerClientProvider)
                .guilds
                .bulkDeleteMyMessagesInGuild(
                  guildId: guildId,
                  body: const SudoVerificationSchema(),
                );
          },
          onGuildSettingsAction: (action) {
            unawaited(
              updateGuildUserSettings(
                action,
                guild.id,
                ref.read(fluxerDatabaseProvider),
                ref.read(fluxerClientProvider),
              ),
            );
          },
          onCreateCategory: (name) {
            unawaited(
              _createChannelOrExplain(
                ref
                    .read(fluxerClientProvider)
                    .guilds
                    .createGuildChannel(
                      guildId: guild.id,
                      body: ChannelCreateRequest4(
                        name: name,
                        type: GuildCategoryChannelCreateRequestTypeType
                            .guildCategory,
                        permissionOverwrites: [],
                        contentWarningLevel: ContentWarningLevelInput.inherit,
                      ),
                    ),
              ),
            );
          },
          onCreateChannel: (request) {
            unawaited(
              _createChannelOrExplain(
                ref
                    .read(fluxerClientProvider)
                    .guilds
                    .createGuildChannel(guildId: guild.id, body: request),
              ),
            );
          },
          onCreateInvite:
              ({int maxAge = 604800, int maxUses = 0, bool temporary = false}) {
                return createGuildInviteLink(
                  ref: ref,
                  guildId: guild.id,
                  maxAge: maxAge,
                  maxUses: maxUses,
                  temporary: temporary,
                );
              },
          onGetRecipients: () =>
              loadInvitePeopleRecipients(ref: ref, l10n: l10n),
          onSendInviteTo: (channelId, recipientId, url) {
            return sendInviteLinkMessage(
              ref: ref,
              channelId: channelId,
              recipientId: recipientId,
              url: url,
            );
          },
          onGetPrivacyState: () => getGuildPrivacyState(
            db: ref.read(fluxerDatabaseProvider),
            userId: ref.read(currentUserIdProvider)!,
            guildId: guild.id,
          ),
          onToggleDms: ({required bool allowed}) {
            unawaited(
              updateGuildPrivacySetting(
                client: ref.read(fluxerClientProvider),
                db: ref.read(fluxerDatabaseProvider),
                userId: ref.read(currentUserIdProvider)!,
                guildId: guild.id,
                dmsAllowed: allowed,
              ),
            );
          },
          onToggleBotDms: ({required bool allowed}) {
            unawaited(
              updateGuildPrivacySetting(
                client: ref.read(fluxerClientProvider),
                db: ref.read(fluxerDatabaseProvider),
                userId: ref.read(currentUserIdProvider)!,
                guildId: guild.id,
                botDmsAllowed: allowed,
              ),
            );
          },
          onGetGuildDebugJson: () => buildGuildDebugJson(
            client: ref.read(fluxerClientProvider),
            db: ref.read(fluxerDatabaseProvider),
            userId: ref.read(currentUserIdProvider)!,
            guildId: guild.id,
          ),
          onShowToast: (toast) {
            ref.read(toastProvider.notifier).show(toast);
          },
          onGetNotificationSettings: () => getGuildNotificationSettings(
            db: ref.read(fluxerDatabaseProvider),
            guildId: guild.id,
          ),
          onUpdateNotificationSetting:
              ({
                bool? muted,
                UserNotificationSettings? messageNotifications,
                bool? suppressEveryone,
                bool? suppressRoles,
                bool? mobilePush,
              }) {
                unawaited(
                  updateGuildNotificationSetting(
                    db: ref.read(fluxerDatabaseProvider),
                    client: ref.read(fluxerClientProvider),
                    guildId: guild.id,
                    muted: muted,
                    messageNotifications: messageNotifications,
                    suppressEveryone: suppressEveryone,
                    suppressRoles: suppressRoles,
                    mobilePush: mobilePush,
                  ),
                );
              },
          onGetGuildChannels: () => getGuildChannelsForSettings(
            db: ref.read(fluxerDatabaseProvider),
            guildId: guild.id,
          ),
          onUpdateChannelOverride:
              (channelId, messageNotifications, {required muted}) {
                unawaited(
                  ref
                      .read(guildUserSettingsRepositoryProvider)
                      .updateChannelOverride(
                        guildId: guild.id,
                        channelId: channelId,
                        messageNotifications: UserNotificationSettings.fromJson(
                          messageNotifications,
                        ),
                        muted: muted,
                      ),
                );
              },
          onRemoveChannelOverride: (channelId) {
            unawaited(
              ref
                  .read(guildUserSettingsRepositoryProvider)
                  .removeChannelOverride(
                    guildId: guild.id,
                    channelId: channelId,
                  ),
            );
          },
        );
      },
    );
  }
}
