import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/daos/favorite_channels_dao.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/domain/channel_unread_state.dart';
import 'package:fluxer_app/features/channels/domain/hide_muted_channels_filter.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_unread_indicator.dart';
import 'package:fluxer_app/features/channels/providers/channel_mute_provider.dart';
import 'package:fluxer_app/features/channels/providers/channel_typing_provider.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/channels/utils/channel_semantics.dart';
import 'package:fluxer_app/features/dm/domain/dm_channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/group_dm_avatar.dart';
import 'package:fluxer_app/features/favorites/domain/resolved_favorite_entry.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/favorites_category_context_menu.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/favorites_channel_context_menu.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/favorites_list_context_menu.dart';
import 'package:fluxer_app/features/favorites/providers/favorite_channel_groups_provider.dart';
import 'package:fluxer_app/features/favorites/providers/favorite_channels_provider.dart';
import 'package:fluxer_app/features/favorites/utils/favorite_entry_subtitle.dart';
import 'package:fluxer_app/features/favorites/utils/favorite_entry_unread.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/navigation_item_semantics.dart';

class FavoritesChannelList extends ConsumerWidget {
  const FavoritesChannelList({
    required this.selectedChannelId,
    required this.onChannelSelected,
    super.key,
  });

  final String? selectedChannelId;
  final ValueChanged<ResolvedFavoriteEntry> onChannelSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = FluxerLocalizations.of(context);
    final groups = ref.watch(favoriteChannelGroupsProvider);
    final settings = ref.watch(favoriteSettingsProvider).value;
    final collapsedIds = settings == null
        ? const <String>{}
        : favoriteSettingsCollapsedCategoryIds(settings).toSet();
    final hideMuted = settings?.hideMuted ?? false;
    final canReorder = isWideLayout(context);

    if (groups.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(context.layout.s6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PhosphorIcon(
                PhosphorIconsFill.star,
                size: 40,
                color: context.colors.textTertiary,
              ),
              const SizedBox(height: 12),
              Text(
                l10n.favoritesEmptyTitle,
                style: context.textStyles.channelName,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                l10n.favoritesEmptyDescription,
                style: context.textStyles.bodySmall.copyWith(
                  color: context.colors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return FluxerGestureDetector(
      onSecondaryTapUp: (details) {
        unawaited(
          showFavoritesListMenu(context, ref, position: details.globalPosition),
        );
      },
      onLongPress: isTouchPrimaryInput(ref)
          ? () => unawaited(
              showFavoritesListMenu(
                context,
                ref,
                position: contextMenuPositionAtCenter(context),
              ),
            )
          : null,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 24),
        children: [
          for (final group in groups) ...[
            _FavoriteCategoryHeader(
              title: switch (group.title) {
                '__root__' => l10n.favoritesTitle,
                '__other__' => l10n.favoritesOtherCategory,
                _ => group.title,
              },
              isCollapsed:
                  group.categoryId != null &&
                  collapsedIds.contains(group.categoryId),
              onToggle: group.categoryId == null
                  ? null
                  : () => _toggleCategory(ref, collapsedIds, group.categoryId!),
              onContextMenu:
                  group.categoryId == null || group.categoryId == '__other__'
                  ? null
                  : (Offset position) => unawaited(
                      showFavoritesCategoryMenu(
                        context,
                        ref,
                        categoryId: group.categoryId!,
                        categoryName: group.title,
                        isCollapsed: collapsedIds.contains(group.categoryId),
                        onToggleCollapsed: () => unawaited(
                          _toggleCategory(ref, collapsedIds, group.categoryId!),
                        ),
                        position: position,
                      ),
                    ),
            ),
            if (group.categoryId == null ||
                !collapsedIds.contains(group.categoryId))
              _FavoriteGroupEntries(
                group: group,
                hideMuted: hideMuted,
                canReorder: canReorder,
                selectedChannelId: selectedChannelId,
                onChannelSelected: onChannelSelected,
              ),
          ],
        ],
      ),
    );
  }

  static List<ResolvedFavoriteEntry> _visibleEntriesStatic(
    WidgetRef ref,
    List<ResolvedFavoriteEntry> entries,
    bool hideMuted, {
    required String? selectedChannelId,
  }) {
    if (!hideMuted) {
      return entries;
    }
    return [
      for (final entry in entries)
        if (_shouldShowStatic(ref, entry, selectedChannelId: selectedChannelId))
          entry,
    ];
  }

  static bool _shouldShowStatic(
    WidgetRef ref,
    ResolvedFavoriteEntry entry, {
    required String? selectedChannelId,
  }) {
    final guildId = entry.guildId;
    if (guildId == null || guildId.isEmpty) {
      return true;
    }
    final mutedSet =
        ref.watch(mutedChannelIdsProvider(guildId)).value ?? const {};
    return shouldShowChannelWhenHidingMuted(
      channelId: entry.channelId,
      mutedChannelIds: mutedSet,
      selectedChannelId: selectedChannelId,
    );
  }

  static Future<void> _reorderEntriesStatic(
    WidgetRef ref, {
    required FavoriteChannelGroup group,
    required List<ResolvedFavoriteEntry> visibleEntries,
    required int oldIndex,
    required int newIndex,
  }) async {
    final reordered = List<ResolvedFavoriteEntry>.from(visibleEntries);
    final moved = reordered.removeAt(oldIndex);
    reordered.insert(newIndex, moved);
    final repository = ref.read(favoriteChannelsRepositoryProvider);
    for (var i = 0; i < reordered.length; i++) {
      await repository.moveChannel(
        channelId: reordered[i].channelId,
        position: i,
        parentId: group.categoryId == '__other__' ? null : group.categoryId,
      );
    }
  }
}

Future<void> _toggleCategory(
  WidgetRef ref,
  Set<String> collapsedIds,
  String categoryId,
) async {
  final next = Set<String>.from(collapsedIds);
  if (next.contains(categoryId)) {
    next.remove(categoryId);
  } else {
    next.add(categoryId);
  }
  await ref
      .read(favoriteChannelsRepositoryProvider)
      .setCollapsedCategoryIds(next.toList());
}

class _FavoriteGroupEntries extends ConsumerWidget {
  const _FavoriteGroupEntries({
    required this.group,
    required this.hideMuted,
    required this.canReorder,
    required this.selectedChannelId,
    required this.onChannelSelected,
  });

  final FavoriteChannelGroup group;
  final bool hideMuted;
  final bool canReorder;
  final String? selectedChannelId;
  final ValueChanged<ResolvedFavoriteEntry> onChannelSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = FavoritesChannelList._visibleEntriesStatic(
      ref,
      group.entries,
      hideMuted,
      selectedChannelId: selectedChannelId,
    );

    Widget buildTile(ResolvedFavoriteEntry entry) {
      return _FavoriteChannelTile(
        entry: entry,
        isSelected: selectedChannelId == entry.channelId,
        onTap: () => onChannelSelected(entry),
        onContextMenu: (position) => unawaited(
          showFavoritesChannelMenu(
            context,
            ref,
            entry: entry,
            position: position,
          ),
        ),
      );
    }

    if (!canReorder) {
      return Column(
        children: [
          for (final entry in entries)
            KeyedSubtree(
              key: ValueKey('fav-${entry.channelId}'),
              child: buildTile(entry),
            ),
        ],
      );
    }

    return ReorderableListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      buildDefaultDragHandles: false,
      itemCount: entries.length,
      onReorderItem: (oldIndex, newIndex) {
        unawaited(
          FavoritesChannelList._reorderEntriesStatic(
            ref,
            group: group,
            visibleEntries: entries,
            oldIndex: oldIndex,
            newIndex: newIndex,
          ),
        );
      },
      itemBuilder: (context, index) {
        final entry = entries[index];
        return ReorderableDragStartListener(
          key: ValueKey('fav-${entry.channelId}'),
          index: index,
          child: buildTile(entry),
        );
      },
    );
  }
}

class _FavoriteCategoryHeader extends ConsumerWidget {
  const _FavoriteCategoryHeader({
    required this.title,
    required this.isCollapsed,
    required this.onToggle,
    this.onContextMenu,
  });

  final String title;
  final bool isCollapsed;
  final VoidCallback? onToggle;
  final ValueChanged<Offset>? onContextMenu;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ValueChanged<Offset>? onContextMenu = this.onContextMenu;
    final VoidCallback? openMenuAtCenter = onContextMenu == null
        ? null
        : () => onContextMenu(contextMenuPositionAtCenter(context));
    return Semantics(
      container: true,
      header: true,
      button: onToggle != null,
      expanded: onToggle != null ? !isCollapsed : null,
      label: title,
      onTap: onToggle,
      customSemanticsActions: openMenuAtCenter == null
          ? null
          : <CustomSemanticsAction, VoidCallback>{
              CustomSemanticsAction(
                label: FluxerLocalizations.of(context).a11yMoreOptions,
              ): openMenuAtCenter,
            },
      child: InkWell(
        onTap: onToggle,
        onSecondaryTapUp: onContextMenu == null
            ? null
            : (details) => onContextMenu(details.globalPosition),
        onLongPress: onContextMenu != null && isTouchPrimaryInput(ref)
            ? () => onContextMenu(contextMenuPositionAtCenter(context))
            : null,
        child: ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 14, 8, 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: context.textStyles.categoryName,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (onToggle != null) ...[
                  const SizedBox(width: 4),
                  PhosphorIcon(
                    isCollapsed
                        ? PhosphorIconsBold.caretRight
                        : PhosphorIconsBold.caretDown,
                    size: 12,
                    color: context.colors.textPrimaryMuted,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FavoriteChannelTile extends ConsumerWidget {
  const _FavoriteChannelTile({
    required this.entry,
    required this.isSelected,
    required this.onTap,
    required this.onContextMenu,
  });

  final ResolvedFavoriteEntry entry;
  final bool isSelected;
  final VoidCallback onTap;
  final ValueChanged<Offset> onContextMenu;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = FluxerLocalizations.of(context);
    final subtitle = favoriteEntrySubtitle(entry, l10n);
    final unreadAsync = ref.watch(channelUnreadProvider(entry.channelId));
    final unread = unreadAsync.value;
    final hasUnreadMessages = favoriteEntryShowsUnreadMessages(
      entry,
      hasUnreadMessages: unread?.hasUnreadMessages ?? false,
    );
    final mentionCount = favoriteEntryMentionCount(
      entry,
      unread?.mentionCount ?? 0,
    );
    final guildId = entry.guildId;
    final mutedSet = guildId == null || guildId.isEmpty
        ? const <String>{}
        : ref.watch(mutedChannelIdsProvider(guildId)).value ?? const {};
    final isMuted = mutedSet.contains(entry.channelId);
    final showFadedUnread = ref.watch(
      appearancePreferencesProvider.select(
        (s) => s.showFadedUnreadOnMutedChannels,
      ),
    );
    final unreadState = getChannelUnreadState(
      unreadCount: hasUnreadMessages ? 1 : 0,
      mentionCount: mentionCount,
      isMuted: isMuted,
      showFadedUnreadOnMutedChannels: showFadedUnread,
      unreadBadgesLevel: unread?.unreadBadgesLevel,
    );
    final textColor = isSelected
        ? context.colors.textPrimary
        : unreadState.isHighlight
        ? context.colors.textSecondary
        : context.colors.textTertiaryMuted;

    final bool showUnreadOnSelectedChannel = isMobileLayout(context);
    final bool showUnreadIndicator =
        unreadState.shouldShowUnreadIndicator &&
        (showUnreadOnSelectedChannel || !isSelected);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        if (showUnreadIndicator)
          ChannelUnreadIndicator.positioned(faded: isMuted),
        FluxerSelectableRow(
          isSelected: isSelected,
          selectedColor: context.colors.backgroundModifierSelected,
          borderRadius: BorderRadius.circular(4),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          semanticLabel: navigationItemSemanticLabel(
            l10n: FluxerLocalizations.of(context),
            name: entry.displayName(FluxerLocalizations.of(context)),
            details: <String?>[
              if (entry.channel case final Channel channel)
                channelKindSemanticWord(l10n, channel.type),
              subtitle,
            ],
            hasUnread: showUnreadIndicator,
            mentionCount: mentionCount,
            isMuted: isMuted,
          ),
          onTap: onTap,
          onSecondaryTapUp: (details) => onContextMenu(details.globalPosition),
          onLongPress: isTouchPrimaryInput(ref)
              ? () => onContextMenu(contextMenuPositionAtCenter(context))
              : null,
          child: Row(
            children: [
              _FavoriteLeadingIcon(entry: entry, isSelected: isSelected),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.displayName(FluxerLocalizations.of(context)),
                      style: context.textStyles.username.copyWith(
                        color: textColor,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle,
                        style: context.textStyles.timestamp.copyWith(
                          color: context.colors.textTertiary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              if (mentionCount > 0) FluxerBadge.count(count: mentionCount),
            ],
          ),
        ),
      ],
    );
  }
}

class _FavoriteLeadingIcon extends ConsumerWidget {
  const _FavoriteLeadingIcon({required this.entry, required this.isSelected});

  final ResolvedFavoriteEntry entry;
  final bool isSelected;

  static const double _avatarSize = 24;
  static const double _badgeSize = 14;
  static const double _badgeIconSize = 12;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dm = entry.dm;
    if (dm != null) {
      final bool isTyping = ref.watch(dmAvatarIsTypingProvider(dm));
      if (dm.isGroup) {
        return GroupDmAvatar.conversation(
          dm,
          size: _avatarSize,
          isTyping: isTyping,
        );
      }
      return FluxerAvatar.userPresence(
        fallbackText: dmConversationDisplayName(
          FluxerLocalizations.of(context),
          dm,
        ),
        userId: dm.recipientId,
        imageUrl: dm.recipientAvatar == null
            ? null
            : FluxerMediaUrl.userAvatar(
                userId: dm.recipientId,
                hash: dm.recipientAvatar,
              ),
        showStatus: shouldShowDmRecipientPresence(dm) || isTyping,
        isTyping: isTyping,
        size: _avatarSize,
      );
    }

    final channel = entry.channel;
    final guild = entry.guild;
    if (channel != null && guild != null) {
      final int? cachedPermissionBits = ref.watch(
        channelPermissionCacheProvider(
          watchAccountUserId(ref),
        ).select((m) => m[channel.id]),
      );
      return SizedBox.square(
        dimension: _avatarSize,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            FluxerGuildIconAvatar(
              name: guild.name,
              imageUrl: guild.iconUrl,
              isCircle: true,
              size: _avatarSize,
            ),
            PositionedDirectional(
              end: -2,
              bottom: -2,
              child: Container(
                width: _badgeSize,
                height: _badgeSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected
                      ? context.colors.backgroundModifierSelected
                      : context.colors.backgroundPrimary,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: ChannelIcon(
                  type: channel.type,
                  channel: channel,
                  effectivePermissionBits: cachedPermissionBits,
                  size: _badgeIconSize,
                  color: isSelected
                      ? context.colors.surfaceInteractiveSelectedColor
                      : context.colors.textPrimaryMuted,
                ),
              ),
            ),
          ],
        ),
      );
    }
    if (channel != null) {
      final int? cachedPermissionBits = ref.watch(
        channelPermissionCacheProvider(
          watchAccountUserId(ref),
        ).select((m) => m[channel.id]),
      );
      return SizedBox.square(
        dimension: _avatarSize,
        child: Center(
          child: ChannelIcon(
            type: channel.type,
            channel: channel,
            effectivePermissionBits: cachedPermissionBits,
            size: _avatarSize,
          ),
        ),
      );
    }

    return const _DmPlaceholderAvatar();
  }
}

class _DmPlaceholderAvatar extends StatelessWidget {
  const _DmPlaceholderAvatar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Text(
        'DM',
        style: context.textStyles.smallText.copyWith(
          fontSize: 10,
          color: context.colors.brandPrimary,
        ),
      ),
    );
  }
}
