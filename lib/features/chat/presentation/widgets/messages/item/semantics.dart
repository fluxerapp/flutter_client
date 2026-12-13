import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/local_day_provider.dart';
import 'package:fluxer_app/features/accessibility/providers/semantics_enabled_provider.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_semantics_input.dart';
import 'package:fluxer_app/features/chat/utils/messages/accessibility_summary.dart';
import 'package:fluxer_app/features/chat/utils/messages/content_stripper.dart';
import 'package:fluxer_app/features/chat/utils/messages/timestamp_format.dart';
import 'package:fluxer_app/features/guilds/providers/role_providers.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';

class MessageSemantics extends ConsumerWidget {
  const MessageSemantics({
    super.key,
    required this.message,
    required this.guildId,
    required this.currentUserId,
    required this.label,
    required this.actions,
    required this.onActivate,
    required this.child,
  });

  final Message message;
  final String? guildId;
  final String? currentUserId;
  final String Function(MessageSemanticsInput input) label;
  final Map<CustomSemanticsAction, VoidCallback> Function(
    MessageSemanticsInput input,
  )
  actions;
  final VoidCallback? onActivate;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(semanticsEnabledProvider)) {
      return Semantics(container: true, child: child);
    }
    final String author = watchMessageAuthorDisplay(
      ref: ref,
      message: message,
      guildId: guildId,
      currentUserId: currentUserId,
    ).displayName;
    final String timestamp = formatMessageTimestamp(
      message.timestamp.toLocal(),
      FluxerLocalizations.of(context),
      Localizations.localeOf(context).toString(),
      use12Hour: ref.watch(use12HourTimeFormatProvider),
      now: ref.watch(localDayProvider),
    );
    final String mentionText =
        '${message.displayedContent} ${message.poll?.question ?? ''}';
    final Map<String, String> userNames = <String, String>{
      for (final String id in messageMentionIds(
        mentionText,
        MessageContentPatterns.userMention,
      ))
        id: watchMentionUserDisplayName(
          ref: ref,
          userId: id,
          channelId: message.channelId,
          guildId: guildId,
        ),
    };
    final Map<String, String> roleNames = <String, String>{
      for (final String id in messageMentionIds(
        mentionText,
        MessageContentPatterns.roleMention,
      ))
        if (ref.watch(roleByIdProvider(id).select((async) => async.value?.name))
            case final String name)
          id: name,
    };
    final Map<String, String> channelNames = <String, String>{
      for (final String id in messageMentionIds(
        mentionText,
        MessageContentPatterns.channelMention,
      ))
        if (ref.watch(
              channelByIdProvider(id).select((async) => async.value?.name),
            )
            case final String name)
          id: name,
    };
    final MessageSemanticsInput input = MessageSemanticsInput(
      author: author,
      timestamp: timestamp,
      userNames: userNames,
      roleNames: roleNames,
      channelNames: channelNames,
    );
    return Semantics(
      container: true,
      label: label(input),
      customSemanticsActions: actions(input),
      onTap: onActivate,
      child: child,
    );
  }
}
