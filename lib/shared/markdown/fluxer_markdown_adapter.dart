import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/deep_links/app_page_links.dart';
import 'package:fluxer_app/core/deep_links/path_policy.dart';
import 'package:fluxer_app/core/deep_links/user_settings_deep_link.dart';
import 'package:fluxer_app/core/instance/instance_endpoints.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/utils/channel_jump_link.dart';
import 'package:fluxer_app/features/channels/utils/mention_utils.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_alert.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_mention.dart';
import 'package:fluxer_app/features/chat/utils/channel_jump_navigator.dart';
import 'package:fluxer_app/features/chat/utils/messages/spoiler_utils.dart';
import 'package:fluxer_app/features/emoji/presentation/widgets/message_emoji/message_emoji_interaction.dart';
import 'package:fluxer_app/features/favorites/utils/link_marker.dart';
import 'package:fluxer_app/features/gifts/utils/gift_code_utils.dart';
import 'package:fluxer_app/features/guilds/utils/invites/link_navigator.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/open_user_settings_deep_link.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/shell_strip.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_actions.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_key_modifiers.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/external_links/external_link_handler.dart';
import 'package:fluxer_app/shared/markdown/ansi_palette_from_context.dart';
import 'package:fluxer_app/shared/markdown/link_destination/link_destination_tooltip.dart';
import 'package:fluxer_app/shared/markdown/message_markdown_settings.dart';
import 'package:fluxer_app/shared/markdown/search_highlight_scope.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_utils.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';
import 'package:go_router/go_router.dart';

String _fluxerAppLinkToHttps(String href) {
  if (href.startsWith('fluxer://')) {
    final Uri uri = Uri.parse(href);
    return 'https://fluxer.app${uri.path}';
  }
  if (href.startsWith('fluxer:/')) {
    return 'https://fluxer.app/${href.substring('fluxer:/'.length)}';
  }
  if (href.startsWith('fluxer:')) {
    return 'https://fluxer.app/${href.substring('fluxer:'.length)}';
  }
  return href;
}

final RegExp _userProfilePathPattern = RegExp(r'^/users/([0-9]{1,20})/?$');

Widget _fluxerUserMentionBuilder(
  BuildContext context,
  String id,
  TextStyle style,
) {
  final MessageMarkdownBinding? binding = MessageMarkdownBinding.maybeOf(
    context,
  );
  return UserMention(
    userId: id,
    channelId: binding?.channelId,
    guildId: binding?.guildId,
    baseStyle: style,
  );
}

Widget _fluxerChannelMentionBuilder(
  BuildContext context,
  String id,
  TextStyle style,
) {
  final MessageMarkdownBinding? binding = MessageMarkdownBinding.maybeOf(
    context,
  );
  return ChannelMention(
    channelId: id,
    fallback: findChannelMentionFallback(
      binding?.mentionChannels ?? const <MessageChannelMention>[],
      id,
    ),
    baseStyle: style,
  );
}

Widget _fluxerRoleMentionBuilder(
  BuildContext context,
  String id,
  TextStyle style,
) {
  return RoleMention(roleId: id, baseStyle: style);
}

Widget _fluxerEveryoneMentionBuilder(
  BuildContext context,
  String label,
  TextStyle style,
) {
  return TextMention(label: label, baseStyle: style);
}

Widget _fluxerCommandMentionBuilder(
  BuildContext context,
  String command,
  String applicationId,
  TextStyle style,
) {
  return CommandMention(command: command, baseStyle: style);
}

Widget _fluxerGuildNavigationMentionBuilder(
  BuildContext context,
  FluxerGuildNavigationType type,
  TextStyle style,
) {
  final MessageMarkdownBinding? binding = MessageMarkdownBinding.maybeOf(
    context,
  );
  return GuildNavigationMention(
    channelId: binding?.channelId,
    guildId: binding?.guildId,
    baseStyle: style,
  );
}

AppPageLinkAvailability _appPageLinkAvailability(BuildContext context) {
  final ProviderContainer container = ProviderScope.containerOf(
    context,
    listen: false,
  );
  final config = container.read(instanceRuntimeConfigProvider);
  return AppPageLinkAvailability(
    singleCommunity: config.singleCommunity,
    directMessagesDisabled: config.directMessagesDisabled,
  );
}

String _instanceWebAppBase() => InstanceEndpoints.webApp;

Widget? _fluxerLinkWidgetBuilder(
  BuildContext context,
  String href,
  TextStyle style,
) {
  final UserSettingsDeepLinkTarget? settingsTarget = _parseSettingsDeepLinkHref(
    href,
  );
  if (settingsTarget != null) {
    return SettingsJumpLinkMention(target: settingsTarget, baseStyle: style);
  }
  final AppPageId? appPage = parseAppPageLink(
    href,
    instanceWebAppBase: _instanceWebAppBase(),
    availability: _appPageLinkAvailability(context),
  );
  if (appPage != null) {
    return AppPageJumpLinkMention(page: appPage, baseStyle: style);
  }
  final String? favoriteFilename = favoriteLinkFilename(href);
  if (favoriteFilename != null) {
    return FavoriteLinkMention(
      filename: favoriteFilename,
      baseStyle: style,
      onTap: () => unawaited(_fluxerOnTapLink(context, href)),
    );
  }
  final String resolvedHref = _resolvedHref(href);
  final ChannelJumpLink? link = parseChannelJumpLink(resolvedHref);
  if (link == null) {
    return null;
  }
  return ChannelJumpLinkMention(link: link, baseStyle: style);
}

Future<void> _fluxerOnMiddleClickLink(BuildContext context, String href) async {
  final ChannelJumpLink? jump = parseChannelJumpLink(_resolvedHref(href));
  if (jump != null) {
    await _openedJumpInNewTab(context, jump);
    return;
  }
  if (parseFluxerAppLinkUri(href) != null ||
      isInviteLink(href) ||
      parseGiftLinkCode(href) != null) {
    return;
  }
  await handleExternalLinkTap(context, href);
}

Future<bool> _openedJumpInNewTab(
  BuildContext context,
  ChannelJumpLink link,
) async =>
    ShellTabStrip.showsTabs(context) &&
    await openJumpLinkInBackgroundTab(
      ProviderScope.containerOf(context, listen: false),
      link,
    );

String _resolvedHref(String href) {
  final String trimmed = href.trim();
  return trimmed.startsWith('fluxer:')
      ? _fluxerAppLinkToHttps(trimmed)
      : trimmed;
}

Future<void> _fluxerOnTapLink(BuildContext context, String href) async {
  final Uri? fluxerPath = parseFluxerAppLinkUri(href);
  if (fluxerPath != null) {
    if (!context.mounted) {
      return;
    }
    final String path = normalizeDeepLinkPath(fluxerPath.path);
    if (path.startsWith('/invite/') ||
        path.startsWith('/gift/') ||
        path.startsWith('/theme/')) {
      GoRouter.of(context).go(path);
      return;
    }
    final String? userId = _userProfilePathPattern.firstMatch(path)?.group(1);
    if (userId != null) {
      await FluxerUserProfileSheet.show(
        context,
        userId: userId,
        guildId: MessageMarkdownBinding.maybeOf(context)?.guildId,
      );
      return;
    }
    if (isUserSettingsDeepLinkPath(fluxerPath)) {
      await openUserSettingsDeepLinkFromContext(
        context,
        parseUserSettingsDeepLink(fluxerPath)!,
      );
      return;
    }
    final AppPageId? appPage = appPageIdForPath(
      fluxerPath.path,
      availability: _appPageLinkAvailability(context),
    );
    if (appPage != null) {
      if (!context.mounted) {
        return;
      }
      navigateToAppPage(context, appPage);
      return;
    }
  }

  final String resolvedHref = _resolvedHref(href);
  final AppPageId? appPage = parseAppPageLink(
    resolvedHref,
    instanceWebAppBase: _instanceWebAppBase(),
    availability: _appPageLinkAvailability(context),
  );
  if (appPage != null) {
    if (!context.mounted) {
      return;
    }
    navigateToAppPage(context, appPage);
    return;
  }

  final ChannelJumpLink? jump = parseChannelJumpLink(resolvedHref);
  if (jump != null) {
    final bool opened =
        context.mounted &&
        FluxerKeyModifiers.current().controlOrMeta &&
        await _openedJumpInNewTab(context, jump);
    if (opened || !context.mounted) {
      return;
    }
    await navigateToChannelJumpLinkFromContext(
      context: context,
      link: jump,
      dismissCoveringPages: true,
    );
    return;
  }

  if (isInviteLink(href)) {
    if (!context.mounted) {
      return;
    }
    await handleInviteLinkTap(context, href);
    return;
  }

  await handleExternalLinkTap(context, href);
}

Widget _fluxerAlertBuilder(
  BuildContext context,
  FluxerAlertType type,
  Widget body,
  TextStyle baseStyle,
) {
  return MessageAlert(
    type: switch (type) {
      FluxerAlertType.note => AlertType.note,
      FluxerAlertType.tip => AlertType.tip,
      FluxerAlertType.important => AlertType.important,
      FluxerAlertType.warning => AlertType.warning,
      FluxerAlertType.caution => AlertType.caution,
    },
    bodyWidget: body,
    baseStyle: baseStyle,
  );
}

void _fluxerOnCopyCode(BuildContext ctx, String _) {
  ProviderScope.containerOf(ctx, listen: false)
      .read(toastProvider.notifier)
      .show(
        FluxerToast(
          message: FluxerLocalizations.of(ctx).copiedToClipboard,
          variant: FluxerToastVariant.success,
        ),
      );
}

FluxerMarkdownConfig createFluxerMarkdownConfig({
  BuildContext? context,
  bool revealSpoilers = false,
  FluxerSpoilerSyncController? spoilerSyncController,
  FluxerTimestampFormatter? timestampFormatter,
  FluxerSelectionContextMenuBuilder? selectionContextMenuBuilder,
  bool alwaysUnderlineLinks = false,
  bool dimStrikethroughText = true,
  bool animateCustomEmoji = true,
  bool interactive = true,
}) {
  final SearchHighlightScope? highlight = context == null
      ? null
      : SearchHighlightScope.maybeOf(context);
  return FluxerMarkdownConfig(
    highlightTerms: highlight?.terms ?? const <String>[],
    highlightBackgroundColor: highlight?.backgroundColor,
    unicodeEmojiUrlBuilder: getTwemojiUrl,
    customEmojiUrlBuilder: FluxerMediaUrl.customEmoji,
    unicodeEmojiMatcher: EmojiRegistry.unicodeEmojiMatcherSync,
    animateCustomEmoji: animateCustomEmoji,
    linkColor: context?.colors.textLink,
    blockquoteBorderColor: context?.colors.interactiveMuted,
    blockquoteTextColor: context?.colors.textChatMuted,
    subtextTextColor: context?.colors.textChatMuted,
    alwaysUnderlineLinks: alwaysUnderlineLinks,
    dimStrikethroughText: dimStrikethroughText,
    inlineCodeBackgroundColor: context?.colors.bgCodeBlock,
    inlineCodeTextColor: context?.colors.textSecondary,
    codeTextStyle: context?.textStyles.codeText,
    ansiPalette: ansiPaletteFromContext(context),
    tableBorderColor: context?.colors.borderColor,
    tableHeaderBackgroundColor: context?.colors.bgTableHeader,
    tableHeaderTextColor: context?.colors.textPrimary,
    tableRowOddBackgroundColor: context?.colors.bgTableRowOdd,
    tableRowEvenBackgroundColor: context?.colors.bgTableRowEven,
    tableBorderRadius: context?.layout.radiusMd,
    internalLinkPattern: instanceChannelJumpLinkPattern(),
    userMentionBuilder: _fluxerUserMentionBuilder,
    channelMentionBuilder: _fluxerChannelMentionBuilder,
    roleMentionBuilder: _fluxerRoleMentionBuilder,
    everyoneMentionBuilder: _fluxerEveryoneMentionBuilder,
    commandMentionBuilder: _fluxerCommandMentionBuilder,
    guildNavigationMentionBuilder: _fluxerGuildNavigationMentionBuilder,
    linkWidgetBuilder: _fluxerLinkWidgetBuilder,
    onTapLink: _fluxerOnTapLink,
    onMiddleClickLink: _fluxerOnMiddleClickLink,
    onMaskedLinkHover: handleMaskedLinkHover,
    spoilersInitiallyRevealed: revealSpoilers,
    spoilerHiddenSemanticsLabel: context == null
        ? null
        : Localizations.of<FluxerLocalizations>(
            context,
            FluxerLocalizations,
          )?.chatA11ySpoilerHidden,
    spoilerSyncController: spoilerSyncController,
    spoilerSyncKeyNormalizer: normalizeSpoilerUrl,
    timestampFormatter: timestampFormatter,
    alertBuilder: _fluxerAlertBuilder,
    onCopyCode: _fluxerOnCopyCode,
    selectionContextMenuBuilder: selectionContextMenuBuilder,
    emojiInteractionBuilder: buildMessageEmojiInteraction,
    disableInteractions: !interactive,
  );
}

UserSettingsDeepLinkTarget? _parseSettingsDeepLinkHref(String href) {
  final Uri? fluxerPath = parseFluxerAppLinkUri(href);
  if (fluxerPath == null || !isUserSettingsDeepLinkPath(fluxerPath)) {
    return null;
  }
  return parseUserSettingsDeepLink(fluxerPath);
}
