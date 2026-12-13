import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/updater/oxygen_update_provider.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/features/channels/domain/announcement_follow.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/sheets/follow_sheet.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/chat/domain/channel_header_overflow_layout.dart';
import 'package:fluxer_app/features/chat/domain/channel_header_overflow_slot.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/header_icon_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/member_list_availability.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/notification_settings_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/overflow_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/oxygen_update_header_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/pins_overlay_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/search_toggle.dart';
import 'package:fluxer_app/features/chat/utils/channel_header_utils.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/domain/group_dm_utils.dart';
import 'package:fluxer_app/features/dm/presentation/add_friends_to_group_flow.dart';
import 'package:fluxer_app/features/dm/presentation/create_dm_flow.dart';
import 'package:fluxer_app/features/dm/providers/create_dm_view_model.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_guild_id.dart';
import 'package:fluxer_app/features/favorites/providers/channels_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/favorites/utils/channel_labels.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/rail_menus/favorites.dart';
import 'package:fluxer_app/features/guilds/providers/permissions_provider.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/notifications/presentation/inbox_popout.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/threads/presentation/browser_sheet.dart';
import 'package:fluxer_app/features/threads/presentation/thread_header_buttons.dart';
import 'package:fluxer_app/features/threads/presentation/thread_menu_sheet.dart';
import 'package:fluxer_app/features/threads/providers/thread_ui_providers.dart';
import 'package:fluxer_app/features/threads/utils/thread_title.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/utils/callkit/call_actions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/constants.dart';

class ChannelHeaderToolbar extends ConsumerWidget {
  const ChannelHeaderToolbar({
    required this.channelId,
    required this.channel,
    required this.dm,
    required this.isPersonalNotes,
    required this.isMemberListVisible,
    required this.showMessageActions,
    required this.highContrast,
    this.headerWidth,
    super.key,
  });

  final String channelId;
  final Channel? channel;
  final DmConversation? dm;
  final bool isPersonalNotes;
  final bool isMemberListVisible;
  final bool showMessageActions;
  final bool highContrast;
  final double? headerWidth;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!showMessageActions) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        spacing: usesDesktopPointerUi(context) ? 8 : 0,
        children: [
          ..._buildCallButtons(context, ref),
          OxygenUpdateHeaderButton(highContrast: highContrast),
        ],
      );
    }

    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Channel? channel = this.channel;
    final DmConversation? dm = this.dm;
    final String? targetId = channel?.id ?? dm?.id;
    final bool hasUnreadPins =
        targetId != null &&
        (ref.watch(channelUnreadProvider(targetId)).value?.hasUnreadPins ??
            false);
    final bool matureGateUp =
        targetId != null && watchMatureContentGateUp(ref, targetId);
    final bool showPins =
        !matureGateUp &&
        targetId != null &&
        shouldShowPinsForContext(channel: channel, dm: dm);
    final bool showSearch =
        !matureGateUp &&
        targetId != null &&
        shouldShowSearchForContext(channel: channel, dm: dm);
    final bool showMembers = shouldShowMemberListToggle(
      channel: channel,
      dm: dm,
    );
    final bool memberListAvailable = ChannelMemberListAvailability.of(context);
    final bool threadActions =
        !matureGateUp && channel != null && showsThreadHeaderActions(channel);
    final bool isThread = channel?.isThread ?? false;
    final bool showThreads =
        threadActions && (!isThread || channel.parentId != null);
    final bool isThreadMember =
        threadActions &&
        isThread &&
        ref.watch(threadMembershipProvider(channel.id)).value != null;
    final bool showGuildNotifications =
        channel != null && !isPersonalNotes && !isThread;
    final bool showNotifications = showGuildNotifications || isThreadMember;
    final bool showThreadMore = threadActions && isThread;
    final bool showFollow = ref.watch(
      guildPermissionsProvider(watchAccountUserId(ref)).select(
        (Map<String, int> permissions) =>
            canOfferAnnouncementFollow(channel, permissions),
      ),
    );
    final bool showAddFriends =
        dm != null &&
        dm.isGroup &&
        !isPersonalNotes &&
        _shouldShowAddFriends(ref, dm);
    final bool showCreateGroup =
        dm != null &&
        !dm.isGroup &&
        !isPersonalNotes &&
        !dm.isBot &&
        !dm.isSystem;
    final bool showFavorite = _shouldShowFavorite(ref);
    final bool isFavorite =
        showFavorite &&
        targetId != null &&
        ref.watch(favoriteChannelProvider(targetId)).asData?.value != null;
    final bool showUpdater =
        isWideLayout(context) &&
        ref.watch(oxygenUpdateProvider) != OxygenUpdateStatus.none;
    final List<Widget> callButtons = _buildCallButtons(context, ref);
    final ChannelHeaderOverflowLayout overflow = ChannelHeaderOverflowLayout(
      slots: <ChannelHeaderOverflowSlot>[
        if (showThreads) ChannelHeaderOverflowSlot.threads,
        if (showPins) ChannelHeaderOverflowSlot.pins,
        if (showNotifications) ChannelHeaderOverflowSlot.notifications,
        if (showMembers) ChannelHeaderOverflowSlot.members,
        if (showFavorite) ChannelHeaderOverflowSlot.favorites,
      ],
      fixedCount:
          callButtons.length +
          (showCreateGroup ? 1 : 0) +
          (showAddFriends ? 1 : 0) +
          (showUpdater ? 1 : 0) +
          (showFollow ? 1 : 0) +
          (showThreadMore ? 1 : 0),
      headerWidth: usesDesktopPointerUi(context) ? headerWidth : null,
    );
    final String membersLabel = !memberListAvailable
        ? l10n.channelHeaderMembersUnavailable
        : isMemberListVisible
        ? l10n.channelHeaderHideMembers
        : l10n.channelHeaderShowMembers;
    void toggleMembers() => ref
        .read(channelListViewModelProvider.notifier)
        .toggleMemberList(channelId: channelId, channelType: channel?.type);

    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: usesDesktopPointerUi(context) ? 8 : 0,
      children: [
        if (overflow.isShown(ChannelHeaderOverflowSlot.notifications))
          if (showGuildNotifications)
            buildChannelNotificationButton(channel: channel)
          else
            ChannelHeaderIconButton(
              icon: PhosphorIconsFill.bell,
              label: l10n.threadNotificationSettings,
              onPressed: () => unawaited(
                showThreadNotificationSheet(context, ref, channel!),
              ),
            ),
        if (overflow.isShown(ChannelHeaderOverflowSlot.threads))
          Builder(
            builder: (BuildContext anchorContext) => ChannelHeaderIconButton(
              icon: PhosphorIconsFill.chatsCircle,
              label: l10n.threadBrowserTitle,
              onPressed: () =>
                  _openThreads(context, ref, channel!, anchorContext),
            ),
          ),
        if (showThreadMore)
          ChannelHeaderIconButton(
            icon: PhosphorIconsFill.dotsThreeCircle,
            label: l10n.threadMoreOptions,
            onPressed: () =>
                unawaited(showThreadMenuSheet(context, ref, channel)),
          ),
        ...callButtons,
        if (showFollow)
          ChannelHeaderIconButton(
            icon: PhosphorIconsFill.megaphone,
            label: l10n.channelHeaderFollow,
            onPressed: () =>
                unawaited(ChannelFollowSheet.show(context, channel: channel!)),
          ),
        if (overflow.isShown(ChannelHeaderOverflowSlot.pins))
          buildChannelPinsButton(
            channelId: targetId!,
            guildId: channel?.guildId,
            hasUnreadPins: hasUnreadPins,
          ),
        if (showAddFriends)
          ChannelHeaderIconButton(
            icon: PhosphorIconsFill.userPlus,
            label: l10n.groupDmWelcomeAddFriends,
            onPressed: () =>
                unawaited(AddFriendsToGroupFlow.show(context, ref, dm: dm)),
          ),
        if (showCreateGroup)
          ChannelHeaderIconButton(
            icon: PhosphorIconsFill.userPlus,
            label: l10n.createGroupDm,
            onPressed: () => unawaited(
              CreateDmFlow.show(
                context,
                options: CreateDmOptions(
                  initialSelectedUserIds: dm.remoteRecipientIds,
                  duplicateExcludeChannelId: dm.id,
                ),
              ),
            ),
          ),
        if (overflow.isShown(ChannelHeaderOverflowSlot.favorites))
          _FavoriteStarButton(channel: channel, dm: dm),
        if (overflow.isShown(ChannelHeaderOverflowSlot.members))
          ChannelHeaderIconButton(
            icon: PhosphorIconsFill.users,
            label: membersLabel,
            enabled: memberListAvailable,
            isActive: isMemberListVisible && memberListAvailable,
            keybindAction: KeybindAction.chatToggleMemberList,
            onPressed: toggleMembers,
          ),
        if (showSearch)
          ChannelHeaderSearchToggle(
            channelId: targetId,
            guildId: channel?.guildId,
            dm: dm,
            highContrast: highContrast,
            size: overflow.searchSize,
            headerWidth: headerWidth,
          ),
        OxygenUpdateHeaderButton(highContrast: highContrast),
        if (isWideLayout(context))
          InboxPopoutButton(
            anchorBuilder:
                (
                  BuildContext context, {
                  required bool isOpen,
                  required VoidCallback toggle,
                }) => ChannelHeaderIconButton(
                  icon: PhosphorIconsFill.tray,
                  label: l10n.channelHeaderInbox,
                  isActive: isOpen,
                  expanded: isOpen,
                  keybindAction: KeybindAction.chatToggleInbox,
                  onPressed: toggle,
                ),
          )
        else
          ChannelHeaderIconButton(
            icon: PhosphorIconsFill.tray,
            label: l10n.channelHeaderInbox,
            onPressed: () =>
                ref.read(fluxerRouterProvider).go(RoutePaths.notificationsPath),
          ),
        if (overflow.showsMoreButton)
          ChannelHeaderOverflowButton(
            hiddenSlots: overflow.hiddenSlots,
            channel: channel,
            pinsChannelId: showPins ? targetId : null,
            membersLabel: membersLabel,
            membersEnabled: memberListAvailable,
            favoriteLabel: toggleFavoriteChannelLabel(
              l10n,
              favorited: isFavorite,
              favoritesEnabled: ref.watch(favoritesEnabledProvider),
            ),
            onThreads: (BuildContext anchorContext) {
              if (channel != null) {
                _openThreads(context, ref, channel, anchorContext);
              }
            },
            onMembers: toggleMembers,
            onFavorite: () => unawaited(
              _toggleFavorite(
                context,
                ref,
                channel: channel,
                dm: dm,
                isFavorite: isFavorite,
              ),
            ),
          ),
      ],
    );
  }

  void _openThreads(
    BuildContext context,
    WidgetRef ref,
    Channel channel,
    BuildContext anchorContext,
  ) {
    unawaited(
      channel.isThread
          ? showThreadBrowserForChannel(
              context,
              ref,
              channel.parentId ?? '',
              anchorContext: anchorContext,
            )
          : showThreadBrowserSheet(
              context,
              ref,
              channel,
              anchorContext: anchorContext,
            ),
    );
  }

  List<Widget> _buildCallButtons(BuildContext context, WidgetRef ref) {
    final DmConversation? conversation = dm;
    if (conversation == null || !canStartDmCall(conversation)) {
      return const <Widget>[];
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return <Widget>[
      ChannelHeaderIconButton(
        icon: PhosphorIconsFill.phone,
        label: l10n.dmVoiceCall,
        onPressed: () =>
            unawaited(startOutboundDmCall(ref, context, conversation)),
      ),
      ChannelHeaderIconButton(
        icon: PhosphorIconsFill.videoCamera,
        label: l10n.userProfileVideoCall,
        onPressed: () => unawaited(
          startOutboundDmCall(ref, context, conversation, startWithVideo: true),
        ),
      ),
    ];
  }

  bool _shouldShowAddFriends(WidgetRef ref, DmConversation dm) {
    final int maxRecipients = ref.read(
      instanceLimitProvider(LimitKeys.maxGroupDmRecipients),
    );
    return !isGroupDmFull(
      memberCount: dm.recipientCount,
      maxGroupDmRecipients: maxRecipients,
    );
  }

  bool _shouldShowFavorite(WidgetRef ref) {
    if (!ref.watch(
      appearancePreferencesProvider.select((s) => s.showFavorites),
    )) {
      return false;
    }
    if (isPersonalNotes) {
      return false;
    }
    final Channel? guildChannel = channel;
    if (guildChannel != null &&
        isThreadFeatureChannelType(guildChannel.type.wireValue)) {
      return false;
    }
    return channel != null || dm != null;
  }
}

class _FavoriteStarButton extends ConsumerWidget {
  const _FavoriteStarButton({required this.channel, required this.dm});

  final Channel? channel;
  final DmConversation? dm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? targetId = channel?.id ?? dm?.id;
    if (targetId == null) {
      return const SizedBox.shrink();
    }
    final bool isFavorite =
        ref.watch(favoriteChannelProvider(targetId)).asData?.value != null;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerGestureDetector(
      excludeFromSemantics: true,
      onLongPress: () => _showHideFavorites(context, ref),
      onSecondaryTapUp: usesDesktopPointerUi(context)
          ? (TapUpDetails details) =>
                unawaited(_showFavoriteMenu(context, ref, details))
          : null,
      child: ChannelHeaderIconButton(
        icon: isFavorite ? PhosphorIconsFill.star : PhosphorIconsBold.star,
        label: toggleFavoriteChannelLabel(
          l10n,
          favorited: isFavorite,
          favoritesEnabled: ref.watch(favoritesEnabledProvider),
        ),
        isActive: isFavorite,
        onPressed: () => unawaited(
          _toggleFavorite(
            context,
            ref,
            channel: channel,
            dm: dm,
            isFavorite: isFavorite,
          ),
        ),
        customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
          CustomSemanticsAction(label: l10n.favoritesHideConfirmTitle): () =>
              usesDesktopPointerUi(context)
              ? unawaited(confirmHideFavorites(context, ref))
              : _showHideFavorites(context, ref),
        },
      ),
    );
  }

  Future<void> _showFavoriteMenu(
    BuildContext context,
    WidgetRef ref,
    TapUpDetails details,
  ) {
    return FluxerActionMenu.show(
      context,
      position: details.globalPosition,
      builder: (BuildContext menuContext, VoidCallback close) => <Widget>[
        FluxerMenuItem(
          label: FluxerLocalizations.of(menuContext).favoritesHideConfirmTitle,
          icon: PhosphorIconsFill.eyeSlash,
          isDanger: true,
          onPressed: () {
            close();
            if (context.mounted) {
              unawaited(confirmHideFavorites(context, ref));
            }
          },
        ),
      ],
    );
  }

  void _showHideFavorites(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    unawaited(
      FluxerBottomSheet.show<void>(
        context,
        title: l10n.favoritesTitle,
        variant: FluxerBottomSheetVariant.menu,
        builder: (sheetContext, close) => FluxerBottomSheetContent(
          child: FluxerBottomSheetMenuItem(
            label: l10n.favoritesHideConfirmTitle,
            icon: PhosphorIconsFill.eyeSlash,
            onTap: () {
              close();
              unawaited(
                ref
                    .read(appearancePreferencesProvider.notifier)
                    .setShowFavorites(value: false),
              );
              ref
                  .read(toastProvider.notifier)
                  .show(
                    FluxerToast(
                      message: l10n.favoritesHiddenToast,
                      variant: FluxerToastVariant.success,
                    ),
                  );
            },
          ),
        ),
      ),
    );
  }
}

Future<void> _toggleFavorite(
  BuildContext context,
  WidgetRef ref, {
  required Channel? channel,
  required DmConversation? dm,
  required bool isFavorite,
}) async {
  final String? targetId = channel?.id ?? dm?.id;
  if (targetId == null) {
    return;
  }
  final repository = ref.read(favoriteChannelsRepositoryProvider);
  if (isFavorite) {
    await repository.removeChannel(targetId);
  } else {
    await repository.addChannel(
      channelId: targetId,
      guildId: resolveFavoriteGuildId(
        channelGuildId: channel?.guildId,
        isDm: dm != null,
      ),
      nickname:
          (channel == null
              ? null
              : readThreadTitleText(
                  ref,
                  channel,
                  FluxerLocalizations.of(context),
                )) ??
          (dm == null
              ? null
              : dmConversationDisplayName(FluxerLocalizations.of(context), dm)),
    );
  }
  if (!context.mounted) {
    return;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  ref
      .read(toastProvider.notifier)
      .show(
        FluxerToast(
          message: isFavorite
              ? l10n.favoritesRemovedToast
              : l10n.favoritesAddedToast,
          variant: FluxerToastVariant.success,
        ),
      );
}
