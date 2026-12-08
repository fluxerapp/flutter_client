import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/notifications/providers/in_app_binding.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart';

const String _messageId = '1234567890123456789';

MessageResponseSchema _message({
  String channelId = 'c1',
  String authorId = 'other',
}) => MessageResponseSchema(
  id: _messageId,
  channelId: channelId,
  author: UserPartialResponse(
    id: authorId,
    username: 'user-$authorId',
    discriminator: '0001',
    globalName: null,
    avatar: null,
    avatarColor: null,
    flags: 0,
  ),
  type: MessageType.valueDefault,
  flags: 0,
  content: 'hello',
  timestamp: dateTimeFromUserSnowflakeOrNull(_messageId)!,
  pinned: false,
  mentionEveryone: false,
  tts: false,
  mentions: const [],
  mentionRoles: const [],
  attachments: const [],
);

MessagePersistSnapshot _snapshot({bool muted = false, bool isDm = false}) =>
    MessagePersistSnapshot(
      mentionsCurrentUser: false,
      isDm: isDm,
      acknowledgedByGateway: false,
      notificationLevel: UserNotificationSettings.allMessages,
      isChannelMuted: muted,
    );

bool _should({
  MessageResponseSchema? message,
  MessagePersistSnapshot? snapshot,
  Set<String> blocked = const {},
  bool dnd = false,
  bool popupsEnabled = true,
  bool inAppEnabled = true,
  bool foreground = true,
  String? activeChannelId,
}) {
  return shouldShowInAppMessage(
    message: message ?? _message(),
    snapshot: snapshot ?? _snapshot(),
    currentUserId: 'me',
    blockedUserIds: blocked,
    selfIsDnd: dnd,
    popupsEnabled: popupsEnabled,
    inAppEnabled: inAppEnabled,
    foreground: foreground,
    activeChannelId: activeChannelId,
  );
}

void main() {
  group('shouldShowInAppMessage', () {
    test('shows an allowed message from another channel', () {
      expect(_should(activeChannelId: 'c2'), isTrue);
    });

    test('skips the guild channel currently open', () {
      expect(_should(activeChannelId: 'c1'), isFalse);
    });

    test('skips the DM currently open', () {
      expect(
        _should(
          message: _message(channelId: 'dm1'),
          snapshot: _snapshot(isDm: true),
          activeChannelId: 'dm1',
        ),
        isFalse,
      );
      expect(
        _should(
          message: _message(channelId: 'dm1'),
          snapshot: _snapshot(isDm: true),
          activeChannelId: 'c1',
        ),
        isTrue,
      );
    });

    test('skips when disabled, backgrounded or notifications are off', () {
      expect(_should(inAppEnabled: false), isFalse);
      expect(_should(foreground: false), isFalse);
      expect(_should(popupsEnabled: false), isFalse);
    });

    test('skips own, blocked, muted and DND', () {
      expect(_should(message: _message(authorId: 'me')), isFalse);
      expect(_should(blocked: {'other'}), isFalse);
      expect(_should(snapshot: _snapshot(muted: true)), isFalse);
      expect(_should(dnd: true), isFalse);
    });
  });
}
