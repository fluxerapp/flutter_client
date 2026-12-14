import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/markdown/message_markdown_settings.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;

@immutable
class MessageRenderSettings {
  const MessageRenderSettings({
    required this.activeGuildId,
    required this.renderEmbeds,
    required this.renderReactions,
    required this.inlineAttachmentMedia,
    required this.renderSpoilers,
    required this.revealSpoilers,
    required this.chatPreferences,
    required this.messageGroupSpacing,
    this.messageDisplayCompact = false,
    this.showUserAvatarsInCompactMode = false,
    this.markdown = MessageMarkdownSettings.defaults,
  });

  final String? activeGuildId;
  final bool renderEmbeds;
  final bool renderReactions;
  final bool inlineAttachmentMedia;
  final RenderSpoilers renderSpoilers;
  final bool revealSpoilers;
  final ChatPreferencesState chatPreferences;
  final double messageGroupSpacing;
  final bool messageDisplayCompact;
  final bool showUserAvatarsInCompactMode;
  final MessageMarkdownSettings markdown;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MessageRenderSettings &&
          runtimeType == other.runtimeType &&
          activeGuildId == other.activeGuildId &&
          renderEmbeds == other.renderEmbeds &&
          renderReactions == other.renderReactions &&
          inlineAttachmentMedia == other.inlineAttachmentMedia &&
          renderSpoilers == other.renderSpoilers &&
          revealSpoilers == other.revealSpoilers &&
          chatPreferences == other.chatPreferences &&
          messageGroupSpacing == other.messageGroupSpacing &&
          messageDisplayCompact == other.messageDisplayCompact &&
          showUserAvatarsInCompactMode == other.showUserAvatarsInCompactMode &&
          markdown == other.markdown;

  @override
  int get hashCode => Object.hash(
    activeGuildId,
    renderEmbeds,
    renderReactions,
    inlineAttachmentMedia,
    renderSpoilers,
    revealSpoilers,
    chatPreferences,
    messageGroupSpacing,
    messageDisplayCompact,
    showUserAvatarsInCompactMode,
    markdown,
  );
}
