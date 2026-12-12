import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/utils/composer/keyboard_actions.dart';
import 'package:fluxer_app/features/chat/utils/messages/action_permissions.dart';

import '../../../../helpers/poll_fixtures.dart';

void main() {
  test('only the author can end an open, delivered poll', () {
    final Message open = testPollMessage(testPoll());
    expect(canEndPoll(open, isOwnMessage: true), isTrue);
    expect(canEndPoll(open, isOwnMessage: false), isFalse);

    for (final MessagePoll closed in <MessagePoll>[
      testPoll(finalized: true),
      testPoll(expiry: DateTime.utc(2020)),
    ]) {
      expect(canEndPoll(testPollMessage(closed), isOwnMessage: true), isFalse);
    }
    expect(
      canEndPoll(
        testPollMessage(testPoll(), deliveryState: MessageDeliveryState.failed),
        isOwnMessage: true,
      ),
      isFalse,
    );
  });

  test('polls cannot be published or picked as the last editable message', () {
    final Message poll = testPollMessage(testPoll(), authorId: 'me');
    expect(
      canPublishMessage(
        message: poll,
        channelType: ChannelType.guildAnnouncement,
        isOwnMessage: true,
        canSendMessages: true,
        canManageMessages: true,
        isDmChannel: false,
        isSendDisabled: false,
      ),
      isFalse,
    );
    expect(lastEditableComposerMessage(<Message>[poll], 'me'), isNull);
  });

  test('the poll result message can be deleted', () {
    expect(isMessageTypeDeletable(messageTypePollResult), isTrue);
  });
}
