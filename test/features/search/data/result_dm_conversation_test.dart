import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/search/data/result_dm_conversation.dart';
import 'package:fluxer_dart/export.dart';

void main() {
  group('searchResultDmConversation', () {
    test('builds a DM header from a search response channel', () {
      final DmConversation? dm = searchResultDmConversation(
        ChannelResponse.fromJson(<String, Object?>{
          'id': 'dm-1',
          'type': 1,
          'recipients': <Object?>[_author(id: 'user-9').toJson()],
        }),
      );

      expect(dm, isNotNull);
      expect(dm!.recipientId, 'user-9');
      expect(dm.recipientName, 'Monty');
      expect(dm.isGroup, isFalse);
    });

    test('ignores guild channels', () {
      expect(
        searchResultDmConversation(
          ChannelResponse.fromJson(<String, Object?>{
            'id': 'channel-1',
            'type': 0,
            'guild_id': 'guild-1',
            'name': 'general',
          }),
        ),
        isNull,
      );
    });
  });
}

UserPartialResponse _author({String id = 'user-1'}) {
  return UserPartialResponse(
    id: id,
    username: 'monty',
    discriminator: '0001',
    globalName: 'Monty',
    avatar: null,
    avatarColor: null,
    flags: 0,
  );
}
