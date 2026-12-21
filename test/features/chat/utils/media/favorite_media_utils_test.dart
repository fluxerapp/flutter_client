import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/domain/fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/utils/media/favorite_media_utils.dart';

void main() {
  test(
    'canSaveMessageMediaToFavorites requires message scope and media target',
    () {
      final scope = MessageMediaActionScope(
        message: _messageForFavoriteScopeTest,
        permissions: const MessageActionPermissions(
          isOwnMessage: true,
          isDmChannel: false,
          canDelete: false,
          canReport: false,
          canAddReactions: false,
          canPinMessage: false,
          canManageMessages: false,
          canSendMessages: true,
          developerMode: false,
        ),
        callbacks: const MessageActionCallbacks(),
      );

      expect(
        canSaveMessageMediaToFavorites(
          actionScope: scope,
          attachmentId: 'attachment',
          embedIndex: null,
          attachment: _messageForFavoriteScopeTest.attachments.first,
        ),
        isFalse,
      );

      expect(
        canSaveMessageMediaToFavorites(
          actionScope: scope,
          attachmentId: null,
          embedIndex: 0,
        ),
        isTrue,
      );
    },
  );
}

final Message _messageForFavoriteScopeTest = Message(
  id: 'message',
  channelId: 'channel',
  authorId: 'author',
  authorName: 'Author',
  content: '',
  timestamp: DateTime(2026),
  attachments: const [
    Attachment(
      id: 'attachment',
      filename: 'notes.pdf',
      url: 'https://example/notes.pdf',
      contentType: 'application/pdf',
    ),
  ],
);
