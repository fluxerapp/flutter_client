import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/forum/domain/forum_channel.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

enum MessageAuthorTagKind { community, bot, system, op }

class MessageAuthorTag extends StatelessWidget {
  const MessageAuthorTag({super.key, required this.kind});

  final MessageAuthorTagKind kind;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return switch (kind) {
      MessageAuthorTagKind.community => FluxerUserTag(
        isSystem: false,
        label: l10n.userTagCommunity,
      ),
      MessageAuthorTagKind.bot => const FluxerUserTag(isSystem: false),
      MessageAuthorTagKind.system => const FluxerUserTag(isSystem: true),
      MessageAuthorTagKind.op => FluxerUserTag(
        isSystem: false,
        label: l10n.userTagOp,
      ),
    };
  }
}

class MessageAuthorTags extends ConsumerWidget {
  const MessageAuthorTags({super.key, required this.message});

  static const double _kLeadingGap = 6;

  final Message message;

  static List<MessageAuthorTagKind> watchKinds(WidgetRef ref, Message msg) {
    final List<MessageAuthorTagKind> kinds = <MessageAuthorTagKind>[];
    if (msg.isCrosspostCopy) {
      kinds.add(MessageAuthorTagKind.community);
    } else if (messageAuthorShowsUserTag(
      authorIsBot: msg.authorIsBot,
      authorIsSystem: msg.authorIsSystem,
    )) {
      kinds.add(
        messageAuthorUserTagIsSystem(authorIsSystem: msg.authorIsSystem)
            ? MessageAuthorTagKind.system
            : MessageAuthorTagKind.bot,
      );
    }
    final ({String? parentId, String? ownerId})? thread = ref.watch(
      channelByIdProvider(msg.channelId).select((AsyncValue<Channel?> value) {
        final Channel? channel = value.value;
        return channel != null && channel.isThread
            ? (parentId: channel.parentId, ownerId: channel.ownerId)
            : null;
      }),
    );
    final String? parentId = thread?.parentId;
    if (parentId != null &&
        isForumPostOwner(
          threadOwnerId: thread?.ownerId,
          parentIsThreadOnly: ref.watch(
            channelByIdProvider(parentId).select(
              (AsyncValue<Channel?> value) =>
                  value.value?.isThreadOnly ?? false,
            ),
          ),
          authorId: msg.authorId,
        )) {
      kinds.add(MessageAuthorTagKind.op);
    }
    return kinds;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<MessageAuthorTagKind> kinds = watchKinds(ref, message);
    if (kinds.isEmpty) {
      return const SizedBox.shrink();
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (final MessageAuthorTagKind kind in kinds) ...<Widget>[
          const SizedBox(width: _kLeadingGap),
          MessageAuthorTag(kind: kind),
        ],
      ],
    );
  }
}
