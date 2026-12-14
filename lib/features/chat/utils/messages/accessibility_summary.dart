import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/utils/attachments/voice_message_attachment.dart';
import 'package:fluxer_app/features/chat/utils/messages/content_stripper.dart';
import 'package:fluxer_app/features/chat/utils/messages/poll_format.dart';
import 'package:fluxer_app/features/chat/utils/messages/system_message_text.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

const int kMessageAccessibilitySummaryMaxLength = 120;

typedef MessageMentionNameResolver = String? Function(String id);

String plainTextFromMessageContent(
  String content,
  FluxerLocalizations l10n, {
  MessageMentionNameResolver? userName,
  MessageMentionNameResolver? roleName,
  MessageMentionNameResolver? channelName,
  bool readSpoilers = false,
  bool stripBlocks = true,
}) {
  var text = content;
  text = readSpoilers
      ? text.replaceAllMapped(
          MessageContentPatterns.spoiler,
          (Match match) => '${l10n.chatAttachmentSpoiler}: ${match.group(1)}',
        )
      : text.replaceAll(
          MessageContentPatterns.spoiler,
          l10n.chatAttachmentSpoiler,
        );
  text = text.replaceAllMapped(MessageContentPatterns.customEmoji, (match) {
    return ':${match.group(1)}:';
  });
  text = text.replaceAllMapped(
    MessageContentPatterns.userMention,
    (Match match) => '@${userName?.call(match.group(1)!) ?? ''}',
  );
  text = text.replaceAllMapped(
    MessageContentPatterns.roleMention,
    (Match match) => '@${roleName?.call(match.group(1)!) ?? ''}',
  );
  text = text.replaceAllMapped(
    MessageContentPatterns.channelMention,
    (Match match) => '#${channelName?.call(match.group(1)!) ?? ''}',
  );
  text = extractFencedCodeBlockContent(text);
  text = stripMessageMarkdownLinks(text);
  text = stripMessageInlineCode(text);
  return stripMessageStructuralMarkdown(text, blocks: stripBlocks);
}

String truncateAccessibilitySummary(String text) {
  if (text.length <= kMessageAccessibilitySummaryMaxLength) {
    return text;
  }
  return '${text.substring(0, kMessageAccessibilitySummaryMaxLength - 3)}...';
}

String messageAccessibilitySummary(
  Message message,
  FluxerLocalizations l10n, {
  String? mentionedUserName,
  String? currentUserId,
}) {
  final String? summary = _resolveAccessibilitySummary(
    message,
    l10n,
    mentionedUserName: mentionedUserName,
    currentUserId: currentUserId,
  );
  return truncateAccessibilitySummary(
    summary ?? l10n.messageAccessibilityEmptySummary,
  );
}

String? _resolveAccessibilitySummary(
  Message message,
  FluxerLocalizations l10n, {
  String? mentionedUserName,
  String? currentUserId,
}) {
  if (message.isSystemMessage) {
    final String authorName = message.authorName.isNotEmpty
        ? message.authorName
        : message.authorId;
    final String? systemText = stringifySystemMessage(
      l10n: l10n,
      message: message,
      authorName: authorName,
      mentionedUserName: mentionedUserName,
      currentUserId: currentUserId,
    );
    if (systemText != null && systemText.isNotEmpty) {
      return systemText;
    }
  }

  if (message.isForwarded && message.messageSnapshots.isNotEmpty) {
    final MessageSnapshot snapshot = message.messageSnapshots.first;
    final String? forwardedSummary = _summaryFromParts(
      l10n: l10n,
      content: snapshot.content,
      stickers: snapshot.stickers,
      attachments: snapshot.attachments,
      embeds: snapshot.embeds,
      messageFlags: snapshot.flags,
    );
    if (forwardedSummary != null) {
      return forwardedSummary;
    }
  }

  final String? pollQuestion = message.poll?.question;
  if (pollQuestion != null && message.displayedContent.trim().isEmpty) {
    return l10n.notificationPollPreview(pollPlainText(pollQuestion, l10n));
  }

  return _summaryFromParts(
    l10n: l10n,
    content: message.displayedContent,
    stickers: message.stickers,
    attachments: message.attachments,
    embeds: message.embeds,
    messageFlags: message.flags,
  );
}

String? _summaryFromParts({
  required FluxerLocalizations l10n,
  required String content,
  required List<MessageSticker> stickers,
  required List<Attachment> attachments,
  required List<Embed> embeds,
  required int messageFlags,
}) {
  final String plainContent = plainTextFromMessageContent(content, l10n);
  if (plainContent.isNotEmpty) {
    return plainContent;
  }
  if (stickers.isNotEmpty) {
    return l10n.messageAccessibilityStickerSummary(stickers.first.name);
  }
  final String? attachmentSummary = _attachmentSummary(
    l10n: l10n,
    attachments: attachments,
    messageFlags: messageFlags,
  );
  if (attachmentSummary != null) {
    return attachmentSummary;
  }
  return _embedSummary(l10n: l10n, embeds: embeds);
}

String? _attachmentSummary({
  required FluxerLocalizations l10n,
  required List<Attachment> attachments,
  required int messageFlags,
}) {
  if (attachments.isEmpty) {
    return null;
  }
  final Attachment attachment = attachments.first;
  if (isVoiceMessageAttachment(
    messageFlags: messageFlags,
    attachment: attachment,
  )) {
    return l10n.voiceMessageTitle;
  }
  if (attachment.isSpoiler) {
    return l10n.messageAccessibilitySpoilerAttachmentSummary;
  }
  if (attachment.isImage) {
    return l10n.messageAccessibilityImageSummary;
  }
  if (attachment.isVideo) {
    return l10n.messageAccessibilityVideoSummary;
  }
  if (attachment.isAudio) {
    return l10n.messageAccessibilityAudioSummary;
  }
  if (attachments.length == 1) {
    final String label = (attachment.title?.trim().isNotEmpty ?? false)
        ? attachment.title!.trim()
        : attachment.filename.trim();
    if (label.isNotEmpty) {
      return l10n.messageAccessibilityFileSummary(label);
    }
  }
  if (attachments.length > 1) {
    return l10n.messageAccessibilityAttachmentsSummary(attachments.length);
  }
  return l10n.messageAccessibilityAttachmentSummary;
}

String? _embedSummary({
  required FluxerLocalizations l10n,
  required List<Embed> embeds,
}) {
  if (embeds.isEmpty) {
    return null;
  }
  final Embed embed = embeds.first;
  final String? title = embed.title?.trim();
  if (title != null && title.isNotEmpty) {
    return title;
  }
  final String? description = embed.description?.trim();
  if (description != null && description.isNotEmpty) {
    return plainTextFromMessageContent(description, l10n);
  }
  return switch (embed.type) {
    EmbedType.image || EmbedType.gifv => l10n.messageAccessibilityImageSummary,
    EmbedType.video => l10n.messageAccessibilityVideoSummary,
    EmbedType.audio => l10n.messageAccessibilityAudioSummary,
    _ => l10n.messageAccessibilityEmbedSummary,
  };
}

Iterable<String> messageMentionIds(String content, RegExp pattern) =>
    pattern.allMatches(content).map((Match match) => match.group(1)!).toSet();

String messageAccessibilityDescription(
  Message message,
  FluxerLocalizations l10n, {
  required String author,
  required String timestamp,
  MessageMentionNameResolver? userName,
  MessageMentionNameResolver? roleName,
  MessageMentionNameResolver? channelName,
  bool revealSpoilers = false,
  bool isSilent = false,
  String? mentionedUserName,
  String? currentUserId,
}) {
  final List<String> parts = <String>[];
  if (message.isSystemMessage) {
    parts.add(
      _resolveAccessibilitySummary(
            message,
            l10n,
            mentionedUserName: mentionedUserName,
            currentUserId: currentUserId,
          ) ??
          author,
    );
  } else {
    parts.add(author);
    final String content = plainTextFromMessageContent(
      message.displayedContent,
      l10n,
      userName: userName,
      roleName: roleName,
      channelName: channelName,
      readSpoilers: revealSpoilers,
    ).trim();
    if (content.isNotEmpty) {
      parts.add(content);
    }
    final String? pollQuestion = message.poll?.question;
    if (pollQuestion != null) {
      parts.add(
        l10n.notificationPollPreview(
          pollPlainText(
            pollQuestion,
            l10n,
            userName: userName,
            roleName: roleName,
            channelName: channelName,
            readSpoilers: revealSpoilers,
          ),
        ),
      );
    }
    for (final MessageSticker sticker in message.stickers) {
      parts.add(l10n.messageAccessibilityStickerSummary(sticker.name));
    }
    final String? attachments = _attachmentSummary(
      l10n: l10n,
      attachments: message.attachments,
      messageFlags: message.flags,
    );
    if (attachments != null) {
      parts.add(attachments);
    }
    if (parts.length == 1 &&
        !message.isForwarded &&
        (message.suppressEmbeds || message.embeds.isEmpty)) {
      parts.add(l10n.messageAccessibilityEmptySummary);
    }
  }
  if (message.editedTimestamp != null) {
    parts.add(l10n.messageA11yEdited);
  }
  if (isSilent) {
    parts.add(l10n.messageA11ySilent);
  }
  if (message.isPinned) {
    parts.add(l10n.messageA11yPinned);
  }
  parts.add(timestamp);
  if (message.reactions.isNotEmpty) {
    parts.add(
      l10n.messageA11yReactions(
        message.reactions
            .map(
              (Reaction reaction) =>
                  l10n.messageA11yReactionItem(reaction.emoji, reaction.count),
            )
            .join(', '),
      ),
    );
  }
  return parts.join(', ');
}

final RegExp _accessibilityLinkPattern = RegExp(
  r'''https?://[^\s<>"'\[\]]+''',
  caseSensitive: false,
);

final RegExp _accessibilityLinkTrailingPunctuation = RegExp(r'[.,;:!?>]+$');

String _trimAccessibilityLink(String raw) {
  String url = raw.replaceAll(_accessibilityLinkTrailingPunctuation, '');
  while (url.endsWith(')') &&
      ')'.allMatches(url).length > '('.allMatches(url).length) {
    url = url
        .substring(0, url.length - 1)
        .replaceAll(_accessibilityLinkTrailingPunctuation, '');
  }
  return url;
}

const int kMessageAccessibilityMaxLinks = 5;

List<String> messageAccessibilityLinks(String content) {
  final List<String> links = <String>[];
  for (final Match match in _accessibilityLinkPattern.allMatches(content)) {
    final String url = _trimAccessibilityLink(match.group(0)!);
    if (!links.contains(url)) {
      links.add(url);
    }
    if (links.length == kMessageAccessibilityMaxLinks) {
      break;
    }
  }
  return links;
}

String messageAccessibilityLinkTarget(String url) {
  final Uri? uri = Uri.tryParse(url);
  if (uri == null || uri.host.isEmpty) {
    return url;
  }
  final String host = uri.host.startsWith('www.')
      ? uri.host.substring(4)
      : uri.host;
  final String path = uri.path.length > 1 ? uri.path : '';
  final String target = '$host$path';
  return target.length > 60 ? '${target.substring(0, 57)}...' : target;
}
