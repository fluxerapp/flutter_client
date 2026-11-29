import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/navigate_to_content.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/channels/providers/guild_sidebar_entries_provider.dart';
import 'package:fluxer_app/features/channels/utils/navigation/navigate_to_channel_content.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/input/providers/viewed_channel_history_provider.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_unread_channel.dart';
import 'package:fluxer_app/features/shell/navigation/drawer_navigation_coordinator.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class LastGuildBeforeDmsNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void remember(String? guildId) {
    if (guildId != null && guildId.isNotEmpty) {
      state = guildId;
    }
  }
}

final lastGuildBeforeDmsProvider =
    NotifierProvider<LastGuildBeforeDmsNotifier, String?>(
      LastGuildBeforeDmsNotifier.new,
    );

class KeybindNavigation {
  KeybindNavigation(this._ref);

  final WidgetRef _ref;

  ProviderContainer get _container => _ref.container;

  void goToDmHome() {
    DrawerNavigationCoordinator.navigateToContent(_container, RoutePaths.me);
  }

  void goToGuild(String guildId) {
    _ref
        .read(lastGuildBeforeDmsProvider.notifier)
        .remember(_ref.read(activeGuildIdProvider));
    unawaited(DrawerNavigationCoordinator.selectGuild(_container, guildId));
  }

  void goToGuildSlot(int slot) {
    if (slot == 1) {
      goToDmHome();
      return;
    }
    final List<Guild> guilds = _ref.read(guildListViewModelProvider).guilds;
    final int index = slot - 2;
    if (index < 0 || index >= guilds.length) {
      return;
    }
    goToGuild(guilds[index].id);
  }

  void goToAdjacentGuild({required bool previous}) {
    final List<Guild> guilds = _ref.read(guildListViewModelProvider).guilds;
    if (guilds.isEmpty) {
      return;
    }
    final String? activeGuildId = _ref.read(activeGuildIdProvider);
    if (activeGuildId == null) {
      goToGuild(guilds.first.id);
      return;
    }
    final int index = guilds.indexWhere((Guild g) => g.id == activeGuildId);
    if (index < 0) {
      goToGuild(guilds.first.id);
      return;
    }
    final int nextIndex = previous
        ? (index - 1).clamp(0, guilds.length - 1)
        : (index + 1).clamp(0, guilds.length - 1);
    goToGuild(guilds[nextIndex].id);
  }

  Future<void> goToAdjacentChannel({
    required BuildContext context,
    required bool previous,
  }) async {
    final String? guildId = _ref.read(activeGuildIdProvider);
    if (guildId == null) {
      return;
    }
    final List<GuildSidebarEntry> entries = _ref.read(
      guildSidebarEntriesProvider,
    );
    final List<Channel> channels = <Channel>[];
    for (final GuildSidebarEntry entry in entries) {
      if ((entry.kind == GuildSidebarEntryKind.channel ||
              entry.kind == GuildSidebarEntryKind.thread) &&
          entry.channel != null) {
        channels.add(entry.channel!);
      }
    }
    if (channels.isEmpty) {
      return;
    }
    final String? activeChannelId = _ref.read(activeChannelIdProvider);
    var index = channels.indexWhere((Channel c) => c.id == activeChannelId);
    if (index < 0) {
      index = 0;
    } else {
      index = previous
          ? (index - 1).clamp(0, channels.length - 1)
          : (index + 1).clamp(0, channels.length - 1);
    }
    final Channel channel = channels[index];
    await navigateToChannelContent(
      context: context,
      ref: _ref,
      guildId: guildId,
      channelId: channel.id,
    );
  }

  Future<bool> goHistory({
    required BuildContext context,
    required bool back,
  }) async {
    final List<Guild> guilds = _ref.read(guildListViewModelProvider).guilds;
    final Set<String> guildIds = <String>{for (final Guild g in guilds) g.id};
    final ViewedChannelVisit? visit = _ref
        .read(viewedChannelHistoryProvider.notifier)
        .step(
          back ? -1 : 1,
          isNavigable: (ViewedChannelVisit candidate) =>
              candidate.scope != ViewedChannelScope.guild ||
              guildIds.contains(candidate.guildId),
        );
    if (visit == null || !context.mounted) {
      return false;
    }
    switch (visit.scope) {
      case ViewedChannelScope.favorites:
        navigateToContent(context, visit.path);
      case ViewedChannelScope.directMessages:
        await navigateToDmChannelContent(
          context: context,
          ref: _ref,
          channelId: visit.channelId,
        );
      case ViewedChannelScope.guild:
        final Channel? channel = _ref
            .read(channelByIdProvider(visit.channelId))
            .value;
        if (channel == null || channel.type == ChannelType.guildVoice) {
          navigateToContent(context, visit.path);
          break;
        }
        await navigateToChannelContent(
          context: context,
          ref: _ref,
          guildId: visit.guildId,
          channelId: visit.channelId,
          channel: channel,
        );
    }
    return true;
  }

  List<String> _sidebarChannelOrder() {
    return <String>[
      for (final GuildSidebarEntry entry in _ref.read(
        guildSidebarEntriesProvider,
      ))
        if ((entry.kind == GuildSidebarEntryKind.channel ||
                entry.kind == GuildSidebarEntryKind.thread) &&
            entry.channel != null)
          entry.channel!.id,
    ];
  }

  Future<bool> goUnreadChannel({
    required BuildContext context,
    required bool previous,
    required bool mentionsOnly,
    required List<QuickSwitcherUnreadChannel> unread,
  }) async {
    final String? guildId = _ref.read(activeGuildIdProvider);
    if (guildId == null || guildId.isEmpty) {
      return false;
    }
    final List<String> order = _sidebarChannelOrder();
    int rank(String channelId) {
      final int index = order.indexOf(channelId);
      return index < 0 ? order.length : index;
    }

    final List<QuickSwitcherUnreadChannel> list =
        unread
            .where(
              (QuickSwitcherUnreadChannel c) =>
                  c.guildId == guildId && (!mentionsOnly || c.mentionCount > 0),
            )
            .toList()
          ..sort(
            (QuickSwitcherUnreadChannel a, QuickSwitcherUnreadChannel b) =>
                rank(a.channelId).compareTo(rank(b.channelId)),
          );
    if (list.isEmpty) {
      return false;
    }
    final String? currentChannelId = _ref.read(activeChannelIdProvider);
    final int current = list.indexWhere(
      (QuickSwitcherUnreadChannel c) => c.channelId == currentChannelId,
    );
    final int direction = previous ? -1 : 1;
    final int base = current >= 0 ? current : (previous ? 0 : -1);
    final QuickSwitcherUnreadChannel target =
        list[(base + direction + list.length) % list.length];
    await navigateToChannelContent(
      context: context,
      ref: _ref,
      guildId: guildId,
      channelId: target.channelId,
    );
    return true;
  }

  void toggleLastGuildAndDms() {
    final String? activeGuildId = _ref.read(activeGuildIdProvider);
    final String location = _ref.read(currentLocationProvider);
    if (location.startsWith('/channels/@me')) {
      final String? lastGuild = _ref.read(lastGuildBeforeDmsProvider);
      if (lastGuild != null && lastGuild.isNotEmpty) {
        goToGuild(lastGuild);
      } else {
        final List<Guild> guilds = _ref.read(guildListViewModelProvider).guilds;
        if (guilds.isNotEmpty) {
          goToGuild(guilds.first.id);
        }
      }
      return;
    }
    if (activeGuildId != null) {
      _ref.read(lastGuildBeforeDmsProvider.notifier).remember(activeGuildId);
    }
    goToDmHome();
  }

  void goToAdjacentGuildTab({required bool previous}) {
    final List<String> targets = <String>['@me'];
    final List<Guild> guilds = _ref.read(guildListViewModelProvider).guilds;
    targets.addAll(guilds.map((Guild g) => g.id));
    final String location = _ref.read(currentLocationProvider);
    final String? activeGuildId = _ref.read(activeGuildIdProvider);
    var index = 0;
    if (location.startsWith('/channels/@me')) {
      index = 0;
    } else if (activeGuildId != null) {
      index = targets.indexOf(activeGuildId);
      if (index < 0) {
        index = 1;
      }
    }
    final int nextIndex = previous
        ? (index - 1 + targets.length) % targets.length
        : (index + 1) % targets.length;
    final String target = targets[nextIndex];
    if (target == '@me') {
      goToDmHome();
      return;
    }
    goToGuild(target);
  }

  Future<void> goToCurrentCall({required BuildContext context}) async {
    final voice = _ref.read(voiceSessionProvider);
    if (!voice.isConnected || voice.channelId == null) {
      return;
    }
    await navigateToChannelContent(
      context: context,
      ref: _ref,
      guildId: voice.guildId,
      channelId: voice.channelId!,
    );
  }
}
