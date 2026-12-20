import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/deep_links/deep_link_handler.dart';
import 'package:fluxer_app/core/deep_links/path_policy.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/navigate_to_content.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/utils/channel_jump_link.dart';
import 'package:fluxer_app/features/auth/utils/account_switch_actions.dart';
import 'package:fluxer_app/features/channels/utils/navigation/navigate_to_channel_content.dart';
import 'package:fluxer_app/features/chat/utils/channel_jump_navigator.dart';
import 'package:fluxer_app/features/dm/providers/dm_providers.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/settings_target.dart';
import 'package:fluxer_app/features/quick_switcher/domain/virtual_guild_type.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_enabled_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:go_router/go_router.dart';

String? _settingsTargetPath(QuickSwitcherSettingsTarget target) =>
    switch (target) {
      QuickSwitcherSettingsTarget.userSettings => RoutePaths.youPath,
      QuickSwitcherSettingsTarget.notifications => RoutePaths.notificationsPath,
      QuickSwitcherSettingsTarget.bookmarks => RoutePaths.bookmarksPath,
      QuickSwitcherSettingsTarget.mentions => RoutePaths.mentionsPath,
      QuickSwitcherSettingsTarget.section => null,
    };

String _virtualGuildPath(QuickSwitcherVirtualGuildType type) => switch (type) {
  QuickSwitcherVirtualGuildType.home => RoutePaths.me,
  QuickSwitcherVirtualGuildType.favorites => RoutePaths.favoritesBase,
};

Future<void> executeQuickSwitcherResult({
  required BuildContext context,
  required WidgetRef ref,
  required QuickSwitcherResult result,
  required VoidCallback onClose,
  bool inNewTab = false,
}) async {
  final LocationTabs? tabs = ref.read(locationTabsEnabledProvider)
      ? ref.read(locationTabsProvider.notifier)
      : null;
  final bool requested = tabs?.takeNewTabRequest() ?? false;
  if (tabs != null && (requested || inNewTab) && _opensInTab(result)) {
    await tabs.openingNewTab(
      () => _executeResult(
        context: context,
        ref: ref,
        result: result,
        onClose: onClose,
      ),
    );
    return;
  }
  await _executeResult(
    context: context,
    ref: ref,
    result: result,
    onClose: onClose,
  );
}

bool _opensInTab(QuickSwitcherResult result) => switch (result) {
  QuickSwitcherUserResult() ||
  QuickSwitcherGroupDmResult() ||
  QuickSwitcherTextChannelResult() ||
  QuickSwitcherVoiceChannelResult() ||
  QuickSwitcherGuildResult() ||
  QuickSwitcherVirtualGuildResult() ||
  QuickSwitcherLinkResult() => true,
  _ => false,
};

Future<void> _executeResult({
  required BuildContext context,
  required WidgetRef ref,
  required QuickSwitcherResult result,
  required VoidCallback onClose,
}) async {
  onClose();
  if (!context.mounted) {
    return;
  }
  switch (result) {
    case QuickSwitcherUserResult(:final userId, :final dmChannelId):
      if (dmChannelId != null && dmChannelId.isNotEmpty) {
        await navigateToDmChannelContent(
          context: context,
          ref: ref,
          channelId: dmChannelId,
        );
        return;
      }
      final String channelId;
      try {
        channelId = await ref
            .read(dmRepositoryProvider)
            .ensureDmChannel(userId);
      } on Object catch (e) {
        if (context.mounted) {
          await showApiError(context, ApiErrorAction.openDm, e);
        }
        return;
      }
      if (!context.mounted) {
        return;
      }
      await navigateToDmChannelContent(
        context: context,
        ref: ref,
        channelId: channelId,
      );
    case QuickSwitcherGroupDmResult(:final channelId):
      await navigateToDmChannelContent(
        context: context,
        ref: ref,
        channelId: channelId,
      );
    case QuickSwitcherTextChannelResult(:final channelId, :final guildId) ||
        QuickSwitcherVoiceChannelResult(:final channelId, :final guildId):
      await navigateToChannelContent(
        context: context,
        ref: ref,
        channelId: channelId,
        guildId: guildId,
      );
    case QuickSwitcherGuildResult(:final guild):
      context.go('/channels/${guild.id}');
    case QuickSwitcherVirtualGuildResult(:final virtualGuildType):
      context.go(_virtualGuildPath(virtualGuildType));
    case QuickSwitcherSettingsResult(
      :final target,
      :final section,
      :final fieldId,
    ):
      final String? path = _settingsTargetPath(target);
      if (path != null) {
        context.go(path);
        return;
      }
      final BuildContext settingsContext =
          rootNavigatorKey.currentContext ?? context;
      if (!settingsContext.mounted) {
        return;
      }
      await UserSettingsModal.show(
        settingsContext,
        initialSection: section,
        initialFieldId: fieldId,
        sectionOnly: true,
      );
    case QuickSwitcherLinkResult(:final path):
      await _openLink(context, ref, path);
    case QuickSwitcherAccountResult(:final account):
      await AccountSwitchActions(ref).switchTo(account);
    case QuickSwitcherAccountDestinationResult(:final account, :final path):
      await AccountSwitchActions(ref).switchTo(account, redirectPath: path);
    case QuickSwitcherHeaderResult():
      break;
  }
}

Future<void> _openLink(BuildContext context, WidgetRef ref, String path) async {
  final Uri? appLink = parseFluxerAppLinkUri(path);
  if (appLink != null) {
    ref.read(deepLinkHandlerProvider.notifier).handleUri(appLink);
    return;
  }
  final ChannelJumpLink? jump = channelJumpLinkFromPathSegments(
    Uri.parse(path).pathSegments,
  );
  if (jump != null) {
    await navigateToChannelJumpLink(
      container: ProviderScope.containerOf(context, listen: false),
      link: jump,
      dismissCoveringPages: true,
    );
    return;
  }
  navigateToContent(context, path);
}
