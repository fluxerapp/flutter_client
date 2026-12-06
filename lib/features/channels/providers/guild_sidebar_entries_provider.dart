import 'dart:async';
import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/domain/channel_unread_state.dart';
import 'package:fluxer_app/features/channels/domain/hide_muted_channels_filter.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_mute_provider.dart';
import 'package:fluxer_app/features/channels/providers/guild_channel_unread_snapshot_provider.dart';
import 'package:fluxer_app/features/channels/providers/guild_collapsed_categories_provider.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_mute_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/threads/providers/thread_ui_providers.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'guild_sidebar_entries_provider.g.dart';

enum GuildSidebarEntryKind {
  categoryHeader,
  channel,
  voiceParticipants,
  thread,
  collapsedVoiceParticipants,
}

@immutable
class GuildSidebarEntry {
  const GuildSidebarEntry({
    required this.kind,
    this.category,
    this.isCategoryCollapsed = false,
    this.channel,
    this.guildId,
    this.isLastThread = false,
    this.voiceChannelIds = const <String>[],
  });

  final GuildSidebarEntryKind kind;
  final ChannelCategory? category;
  final bool isCategoryCollapsed;
  final Channel? channel;
  final String? guildId;
  final bool isLastThread;
  final List<String> voiceChannelIds;

  @override
  bool operator ==(Object other) {
    return other is GuildSidebarEntry &&
        kind == other.kind &&
        isCategoryCollapsed == other.isCategoryCollapsed &&
        category == other.category &&
        channel == other.channel &&
        guildId == other.guildId &&
        isLastThread == other.isLastThread &&
        listEquals(voiceChannelIds, other.voiceChannelIds);
  }

  @override
  int get hashCode => Object.hash(
    kind,
    isCategoryCollapsed,
    category,
    channel,
    guildId,
    isLastThread,
    Object.hashAll(voiceChannelIds),
  );
}

@immutable
class _GuildSidebarEntries extends UnmodifiableListView<GuildSidebarEntry> {
  _GuildSidebarEntries(super.source);

  @override
  bool operator ==(Object other) {
    return other is List<GuildSidebarEntry> && listEquals(this, other);
  }

  @override
  int get hashCode => Object.hashAll(this);
}

bool _hasVisibleUnreadForChannel({
  required UnreadState? unread,
  required Set<String> mutedSet,
  required String channelId,
  required bool showFadedUnread,
}) {
  if (unread == null) {
    return false;
  }
  return getChannelUnreadState(
    unreadCount: unread.hasUnreadMessages ? 1 : 0,
    mentionCount: unread.mentionCount,
    isMuted: mutedSet.contains(channelId),
    showFadedUnreadOnMutedChannels: showFadedUnread,
    unreadBadgesLevel: unread.unreadBadgesLevel,
  ).hasVisibleUnread;
}

bool _hasMentionsForChannel({
  required UnreadState? unread,
  required Set<String> mutedSet,
  required String channelId,
  required bool showFadedUnread,
}) {
  if (unread == null) {
    return false;
  }
  return getChannelUnreadState(
    unreadCount: unread.hasUnreadMessages ? 1 : 0,
    mentionCount: unread.mentionCount,
    isMuted: mutedSet.contains(channelId),
    showFadedUnreadOnMutedChannels: showFadedUnread,
    unreadBadgesLevel: unread.unreadBadgesLevel,
  ).hasMentions;
}

List<GuildSidebarEntry> flattenGuildSidebarEntries({
  required List<ChannelCategory> categories,
  required Set<String> collapsed,
  required Set<String> mutedSet,
  required bool hideMuted,
  required String? selectedId,
  required String? connectedChannelId,
  required bool showFadedUnread,
  required String guildId,
  required UnreadState? Function(String channelId) unreadForChannel,
  Map<String, List<Channel>> threadsByParent = const <String, List<Channel>>{},
}) {
  final List<GuildSidebarEntry> entries = <GuildSidebarEntry>[];
  void addThreads(Channel parent, {required bool onlySelected}) {
    final List<Channel>? threads = threadsByParent[parent.id];
    if (threads == null) {
      return;
    }
    final List<Channel> shown = onlySelected
        ? <Channel>[
            for (final Channel thread in threads)
              if (thread.id == selectedId) thread,
          ]
        : threads;
    for (int i = 0; i < shown.length; i++) {
      entries.add(
        GuildSidebarEntry(
          kind: GuildSidebarEntryKind.thread,
          channel: shown[i],
          guildId: guildId,
          isLastThread: i == shown.length - 1,
        ),
      );
    }
  }

  for (final ChannelCategory category in categories) {
    final bool isCollapsed = collapsed.contains(category.id);
    final bool isCategoryMuted = mutedSet.contains(category.id);

    final List<Channel> base = <Channel>[];
    for (final Channel channel in category.channels) {
      if (hideMuted) {
        final bool hasMentions =
            mutedSet.contains(channel.id) &&
            _hasMentionsForChannel(
              unread: unreadForChannel(channel.id),
              mutedSet: mutedSet,
              channelId: channel.id,
              showFadedUnread: showFadedUnread,
            );
        if (!shouldShowChannelWhenHidingMuted(
          channelId: channel.id,
          mutedChannelIds: mutedSet,
          selectedChannelId: selectedId,
          connectedChannelId: connectedChannelId,
          hasMentions: hasMentions,
        )) {
          continue;
        }
      }
      base.add(channel);
    }
    if (hideMuted && base.isEmpty) {
      continue;
    }

    if (!category.isUncategorized) {
      entries.add(
        GuildSidebarEntry(
          kind: GuildSidebarEntryKind.categoryHeader,
          category: category,
          isCategoryCollapsed: isCollapsed,
        ),
      );
    }

    if (!category.isUncategorized && isCollapsed) {
      final bool connectedInGroup =
          connectedChannelId != null &&
          base.any((Channel channel) => channel.id == connectedChannelId);
      if (!connectedInGroup) {
        final List<String> voiceChannelIds = <String>[
          for (final Channel channel in base)
            if (channel.type.isVoiceLike) channel.id,
        ];
        if (voiceChannelIds.isNotEmpty) {
          entries.add(
            GuildSidebarEntry(
              kind: GuildSidebarEntryKind.collapsedVoiceParticipants,
              category: category,
              guildId: guildId,
              voiceChannelIds: voiceChannelIds,
            ),
          );
        }
      }
      for (final Channel channel in base) {
        final bool hasSelectedThread =
            threadsByParent[channel.id]?.any(
              (Channel thread) => thread.id == selectedId,
            ) ??
            false;
        if (shouldShowChannelInCollapsedCategory(
          isCategoryMuted: isCategoryMuted,
          isSelected: channel.id == selectedId || hasSelectedThread,
          isConnected: channel.id == connectedChannelId,
          hasVisibleUnread: _hasVisibleUnreadForChannel(
            unread: unreadForChannel(channel.id),
            mutedSet: mutedSet,
            channelId: channel.id,
            showFadedUnread: showFadedUnread,
          ),
        )) {
          entries.add(
            GuildSidebarEntry(
              kind: GuildSidebarEntryKind.channel,
              channel: channel,
            ),
          );
          if (channel.id == connectedChannelId && channel.type.isVoiceLike) {
            entries.add(
              GuildSidebarEntry(
                kind: GuildSidebarEntryKind.collapsedVoiceParticipants,
                channel: channel,
                guildId: guildId,
                voiceChannelIds: <String>[channel.id],
              ),
            );
          }
        }
        addThreads(channel, onlySelected: true);
      }
      continue;
    }

    for (final Channel channel in base) {
      entries.add(
        GuildSidebarEntry(
          kind: GuildSidebarEntryKind.channel,
          channel: channel,
        ),
      );
      addThreads(channel, onlySelected: false);
      if (channel.type.isVoiceLike) {
        entries.add(
          GuildSidebarEntry(
            kind: GuildSidebarEntryKind.voiceParticipants,
            channel: channel,
            guildId: guildId,
          ),
        );
      }
    }
  }
  return entries;
}

bool _isFirstLoad(AsyncValue<Object?> value) {
  return !value.hasValue && !value.hasError;
}

@riverpod
class GuildSidebarWaitExpired extends _$GuildSidebarWaitExpired {
  @override
  bool build(String guildId) {
    final Timer timer = Timer(kGuildUnreadPrimeLimit, () => state = true);
    ref.onDispose(timer.cancel);
    return false;
  }
}

@riverpod
List<GuildSidebarEntry> guildSidebarEntries(Ref ref) {
  final String? guildId = ref.watch(activeGuildIdProvider);
  final Guild? guild = ref.watch(
    channelListViewModelProvider.select((ChannelListState s) => s.guild),
  );
  final List<ChannelCategory> categories = ref.watch(
    channelListViewModelProvider.select((ChannelListState s) => s.categories),
  );
  if (guild == null || guildId == null || guild.id != guildId) {
    return const <GuildSidebarEntry>[];
  }
  final AsyncValue<GuildMuteState> guildMute = ref.watch(
    guildMuteProvider(guildId),
  );
  final AsyncValue<Set<String>> muted = ref.watch(
    mutedChannelIdsProvider(guildId),
  );
  final AsyncValue<Set<String>> collapsedCategories = ref.watch(
    guildCollapsedCategoriesProvider(guild.id),
  );
  final bool waitExpired = ref.watch(guildSidebarWaitExpiredProvider(guildId));
  if (!waitExpired &&
      (_isFirstLoad(guildMute) ||
          _isFirstLoad(muted) ||
          _isFirstLoad(collapsedCategories) ||
          !ref.watch(guildListedChannelUnreadReadyProvider(guildId)))) {
    return const <GuildSidebarEntry>[];
  }
  final bool hideMutedChannels = guildMute.value?.hideMutedChannels ?? false;
  final Set<String> mutedSet = muted.value ?? const <String>{};
  final Set<String> collapsed = collapsedCategories.value ?? const <String>{};
  final Map<String, List<Channel>> threadsByParent = ref.watch(
    sidebarThreadsByParentProvider(guildId),
  );
  final bool selectionChangesMembership =
      hideMutedChannels || collapsed.isNotEmpty;
  final Map<String, UnreadState> unreadSnapshot = selectionChangesMembership
      ? ref.watch(guildListedChannelUnreadSnapshotProvider(guildId))
      : const <String, UnreadState>{};
  final String? selectedId = selectionChangesMembership
      ? ref.watch(activeChannelIdProvider)
      : null;
  final String? sessionChannelId = ref.watch(
    voiceSessionProvider.select((VoiceSessionState s) => s.channelId),
  );
  final String? connectedChannelId =
      sessionChannelId != null &&
          ref.watch(stageHidesConnectionProvider(sessionChannelId))
      ? null
      : sessionChannelId;
  final bool showFadedUnread = ref.watch(
    appearancePreferencesProvider.select(
      (AppearancePreferencesState s) => s.showFadedUnreadOnMutedChannels,
    ),
  );
  return _GuildSidebarEntries(
    flattenGuildSidebarEntries(
      categories: categories,
      collapsed: collapsed,
      mutedSet: mutedSet,
      hideMuted: hideMutedChannels,
      selectedId: selectedId,
      connectedChannelId: connectedChannelId,
      showFadedUnread: showFadedUnread,
      guildId: guildId,
      unreadForChannel: (String channelId) => unreadSnapshot[channelId],
      threadsByParent: threadsByParent,
    ),
  );
}
