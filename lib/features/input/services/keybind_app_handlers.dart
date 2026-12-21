import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/providers/theme_preference_provider.dart';
import 'package:fluxer_app/features/accessibility/domain/text_scale.dart';
import 'package:fluxer_app/features/auth/presentation/sheets/account_switcher_sheet.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/overlay.dart';
import 'package:fluxer_app/features/auth/utils/account_switch_actions.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/chat_keybind_effects_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/notifications/data/notifications_repository.dart';
import 'package:fluxer_app/features/notifications/domain/unread_inbox_entry.dart';
import 'package:fluxer_app/features/notifications/providers/notifications_providers.dart';
import 'package:fluxer_app/features/quick_switcher/domain/scope.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/sheets/bottom_sheet.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/presentation/account_rail_frame.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/rail.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/shell_strip.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/strip_item_slot.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/native_downloads/panel_toggle.dart';
import 'package:fluxer_app/features/shell/providers/account_rail_available_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_actions.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/utils/callkit/call_actions.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/external_links/external_link_handler.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';
import 'package:go_router/go_router.dart';

void registerAppKeybindHandlers({
  required WidgetRef ref,
  required BuildContext context,
  required KeybindHandlerRegistry registry,
}) {
  final AccountSwitchActions accounts = AccountSwitchActions(ref);

  KeybindActionHandler whenMounted(
    Future<bool> Function(BuildContext context) run,
  ) =>
      () async => context.mounted && await run(context);

  Future<bool> adjustZoom(int direction) async {
    final ThemePreference theme = ref.read(themePreferenceProvider.notifier);
    final double current = ref.read(themePreferenceProvider).scaleFactor;
    final double next = direction == 0
        ? 1
        : nextLayoutZoomLevel(current, direction);
    if (next == current) {
      return true;
    }
    await theme.setScaleFactor(next);
    return true;
  }

  DmConversation? activeDm() {
    if (ref.read(activeGuildIdProvider) != null) {
      return null;
    }
    final String? channelId = extractChannelId(
      ref.read(currentLocationProvider),
    );
    if (channelId == null) {
      return null;
    }
    return findDmById(ref.read(dmViewModelProvider).conversations, channelId);
  }

  registry
    ..register(KeybindAction.systemZoomIn, () => adjustZoom(1))
    ..register(KeybindAction.systemZoomOut, () => adjustZoom(-1))
    ..register(KeybindAction.systemZoomReset, () => adjustZoom(0))
    ..register(
      KeybindAction.miscHelp,
      whenMounted((BuildContext context) async {
        await handleExternalLinkTap(context, InstanceConstants.helpCenterUrl);
        return true;
      }),
    )
    ..register(KeybindAction.voiceToggleCompactCallView, () async {
      final String location = ref.read(currentLocationProvider);
      final String? channelId = extractChannelId(location);
      if (channelId == null) {
        return false;
      }
      final GoRouter router = ref.read(fluxerRouterProvider);
      if (location == RoutePaths.dmChannelCall(channelId)) {
        if (router.canPop()) {
          router.pop();
        } else {
          router.go(RoutePaths.dmChannel(channelId));
        }
        return true;
      }
      final voice = ref.read(voiceSessionProvider);
      if (activeDm() == null ||
          !voice.isConnected ||
          voice.channelId != channelId) {
        return false;
      }
      unawaited(router.push(RoutePaths.dmChannelCall(channelId)));
      return true;
    })
    ..register(KeybindAction.voiceStartDmCall, () async {
      final DmConversation? dm = activeDm();
      if (dm == null || !canStartDmCall(dm) || !context.mounted) {
        return false;
      }
      await startOutboundDmCall(ref, context, dm);
      return true;
    })
    ..register(KeybindAction.voiceSwitchChannel, () async {
      final String? guildId = ref.read(activeGuildIdProvider);
      final String? channelId = ref.read(activeChannelIdProvider);
      if (guildId == null || channelId == null) {
        return false;
      }
      final Channel? channel = ref.read(channelByIdProvider(channelId)).value;
      if (channel == null || !channel.type.isVoiceLike) {
        return false;
      }
      await ref
          .read(voiceSessionProvider.notifier)
          .connectToVoiceChannel(guildId: guildId, channelId: channelId);
      return true;
    })
    ..register(KeybindAction.chatSendVoiceMessage, () async {
      if (ref
              .read(chatPanesProvider.notifier)
              .focused
              .read(activeChannelIdProvider) ==
          null) {
        return false;
      }
      ref
          .read(chatPanesProvider.notifier)
          .focused
          .read(chatKeybindEffectsProvider.notifier)
          .emit(ChatKeybindEffect.sendVoiceMessage);
      return true;
    })
    ..register(KeybindAction.chatMarkAllInboxRead, () async {
      final List<UnreadInboxEntry> entries = await ref.read(
        unreadInboxChannelListProvider.future,
      );
      if (entries.isEmpty) {
        return false;
      }
      final NotificationsRepository repo = ref.read(
        notificationsRepositoryProvider,
      );
      await repo.markAllInboxChannelsAsRead(entries);
      ref.invalidate(unreadInboxChannelListProvider);
      return true;
    })
    ..register(
      KeybindAction.systemOpenThemeStudioPopout,
      whenMounted((BuildContext context) async {
        await UserSettingsModal.show(
          context,
          initialSection: UserSettingsSection.themeColors,
        );
        return true;
      }),
    )
    ..register(
      KeybindAction.systemToggleDownloads,
      () async => NativeDownloadsToggle.request(),
    )
    ..register(
      KeybindAction.navQuickSwitcherAccounts,
      whenMounted((BuildContext context) async {
        if (AccountRailFrame.canFocus(context, ref)) {
          AccountRail.requestFocus();
          return true;
        }
        await QuickSwitcherBottomSheet.toggle(
          context,
          ref,
          scope: QuickSwitcherScope.otherAccounts,
        );
        return true;
      }),
    )
    ..register(
      KeybindAction.systemOpenAccountSwitcher,
      whenMounted((BuildContext context) async {
        if (AccountRailFrame.canFocus(context, ref)) {
          AccountRail.requestFocus();
          return true;
        }
        if (usesDesktopPointerUi(context)) {
          await AccountSwitcherOverlay.toggle(context);
        } else {
          await AccountSwitcherSheet.toggle(context);
        }
        return true;
      }),
    )
    ..register(
      KeybindAction.systemSwitchAccountNext,
      () => accounts.switchAdjacent(direction: 1),
    )
    ..register(
      KeybindAction.systemSwitchAccountPrev,
      () => accounts.switchAdjacent(direction: -1),
    )
    ..register(KeybindAction.systemSwitchAccountRecent, accounts.switchRecent)
    ..register(
      KeybindAction.systemJumpAccountMention,
      accounts.jumpToNewestOtherAccountMention,
    );
  bool tabsAvailable() => context.mounted && ShellTabStrip.showsTabs(context);

  Future<bool> withTabs(void Function(LocationTabs tabs) run) async {
    if (!tabsAvailable()) {
      return false;
    }
    run(ref.read(locationTabsProvider.notifier));
    return true;
  }

  void moveTab(LocationTabs tabs, {required bool toRight}) {
    final String? id =
        StripItemSlot.focusedId() ?? ref.read(locationTabsProvider).activeId;
    if (id != null) {
      final bool rtl = Directionality.of(context) == TextDirection.rtl;
      tabs.shift(id, toRight == rtl ? -1 : 1);
    }
  }

  registry
    ..register(KeybindAction.tabsNew, () async {
      if (!tabsAvailable()) {
        return false;
      }
      await openNewLocationTab(ref);
      return true;
    })
    ..register(KeybindAction.tabsClose, () async {
      if (!tabsAvailable()) {
        return false;
      }
      final LocationTabsState state = ref.read(locationTabsProvider);
      final String? active = state.focusedTabId;
      if (active == null || !state.canClose(active, evenIfPinned: false)) {
        return false;
      }
      ref
          .read(locationTabsProvider.notifier)
          .close(active, evenIfPinned: false);
      return true;
    })
    ..register(
      KeybindAction.tabsNext,
      () => withTabs((LocationTabs tabs) => tabs.cycle(1)),
    )
    ..register(
      KeybindAction.tabsPrev,
      () => withTabs((LocationTabs tabs) => tabs.cycle(-1)),
    )
    ..register(
      KeybindAction.tabsTogglePin,
      () => withTabs((LocationTabs tabs) {
        final String? active = ref.read(locationTabsProvider).activeId;
        if (active != null) {
          tabs.togglePin(active);
        }
      }),
    )
    ..register(
      KeybindAction.tabsMoveLeft,
      () => withTabs((LocationTabs tabs) => moveTab(tabs, toRight: false)),
    )
    ..register(
      KeybindAction.tabsMoveRight,
      () => withTabs((LocationTabs tabs) => moveTab(tabs, toRight: true)),
    )
    ..register(
      KeybindAction.tabsToggleSplit,
      () => withTabs((LocationTabs tabs) => tabs.toggleSplit()),
    )
    ..register(KeybindAction.tabsToggleAccountBar, () async {
      if (!context.mounted ||
          !ref.read(accountRailAvailableProvider) ||
          !isWideLayout(context)) {
        return false;
      }
      ref
          .read(deviceFlagProvider(LocalSettingKeys.accountBarHidden).notifier)
          .toggle();
      return true;
    });
  for (int i = 0; i < kTabSlotActions.length; i++) {
    registry.register(
      kTabSlotActions[i],
      () => withTabs((LocationTabs tabs) => tabs.goTo(i + 1)),
    );
  }
  for (int i = 0; i < kAccountSwitcherSlotActions.length; i++) {
    registry.register(
      kAccountSwitcherSlotActions[i],
      () => accounts.switchSlot(i),
    );
  }
}
