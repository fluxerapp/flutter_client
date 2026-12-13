import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/experiments/experiments_provider.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/providers/channel/poll_access_provider.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;

import '../../../../helpers/test_account_user_id.dart';

class _FakeDms extends DmViewModel {
  _FakeDms(this.conversations);

  final List<DmConversation> conversations;

  @override
  DmViewState build() => DmViewState(
    conversations: conversations,
    friendsList: const [],
    activeTab: FriendsTab.values.first,
    searchQuery: '',
  );
}

DmConversation _dm(ChannelType type) => DmConversation(
  id: 'dm',
  type: type.wireValue,
  recipientId: '9',
  recipientName: 'Bob',
  lastMessage: '',
  lastMessageTime: DateTime.utc(2026),
);

Future<ProviderContainer> _container({
  bool instanceOn = true,
  bool assigned = true,
  List<String> features = const <String>[],
  int? bits = PermissionBits.sendMessages | PermissionBits.sendPolls,
  ChannelType type = ChannelType.guildText,
  DmConversation? dm,
  bool moderatorsSeeVotes = false,
  int memberCount = 100,
}) async {
  final ProviderContainer container = ProviderContainer(
    overrides: [
      experimentsProvider.overrideWithValue(
        ExperimentAssignmentsResponseAssignments(
          polls: PollsAssignmentResponse(
            enabled: assigned,
            experimentEnabled: instanceOn,
          ),
        ),
      ),
      channelPermissionCacheProvider(kTestAccountUserId).overrideWithValue(
        ChannelPermissionCaches(effective: <String, int>{'c': ?bits}),
      ),
      channelByIdProvider.overrideWith(
        (ref, id) => Stream<Channel?>.value(switch (id) {
          'c' => Channel(
            id: 'c',
            guildId: 'g',
            name: 'c',
            type: type,
            parentId: 'parent',
            moderatorsSeeAnonymousVotes: moderatorsSeeVotes,
          ),
          'parent' => Channel(
            id: 'parent',
            guildId: 'g',
            name: 'parent',
            moderatorsSeeAnonymousVotes: !moderatorsSeeVotes,
          ),
          _ => null,
        }),
      ),
      guildStreamByIdProvider.overrideWith(
        (ref, id) => Stream<Guild?>.value(
          Guild(
            id: 'g',
            name: 'G',
            features: features,
            memberCount: memberCount,
          ),
        ),
      ),
      dmViewModelProvider.overrideWith(() => _FakeDms(<DmConversation>[?dm])),
    ],
  );
  addTearDown(container.dispose);
  for (final String id in <String>['c', 'dm']) {
    container
      ..listen(canCreatePollProvider(id), (_, _) {})
      ..listen(pollChannelContextProvider(id), (_, _) {});
  }
  await pumpEventQueue();
  return container;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<bool> inGuild({
    bool instanceOn = true,
    bool assigned = true,
    List<String> features = const <String>[],
    int? bits = PermissionBits.sendMessages | PermissionBits.sendPolls,
    ChannelType type = ChannelType.guildText,
  }) async {
    final ProviderContainer container = await _container(
      instanceOn: instanceOn,
      assigned: assigned,
      features: features,
      bits: bits,
      type: type,
    );
    final bool allowed = container.read(canCreatePollProvider('c'));
    return allowed;
  }

  test('follows the rollout for the account or the community', () async {
    expect(await inGuild(), isTrue);
    expect(await inGuild(assigned: false), isFalse);
    expect(await inGuild(assigned: false, features: <String>['POLLS']), isTrue);
    expect(
      await inGuild(instanceOn: false, features: <String>['POLLS']),
      isFalse,
    );
  });

  test('needs the permission and a channel that takes polls', () async {
    expect(await inGuild(bits: PermissionBits.sendMessages), isFalse);
    expect(await inGuild(bits: null), isFalse);
    expect(await inGuild(type: ChannelType.publicThread), isTrue);
    expect(await inGuild(type: ChannelType.guildForum), isFalse);
  });

  test('direct messages allow polls but personal notes do not', () async {
    Future<ProviderContainer> dm(ChannelType type) => _container(dm: _dm(type));

    final ProviderContainer direct = await dm(ChannelType.dm);
    expect(direct.read(canCreatePollProvider('dm')), isTrue);
    expect(direct.read(canPollBeAnonymousProvider('dm')), isFalse);
    expect(direct.read(pollChannelContextProvider('dm')), (
      groupDm: false,
      smallGroup: false,
      moderatorsSeeVotes: false,
      canSeeAnonymousVotes: false,
    ));

    final ProviderContainer group = await dm(ChannelType.groupDm);
    expect(group.read(canPollBeAnonymousProvider('dm')), isTrue);
    expect(group.read(pollChannelContextProvider('dm')), (
      groupDm: true,
      smallGroup: true,
      moderatorsSeeVotes: false,
      canSeeAnonymousVotes: false,
    ));

    final ProviderContainer notes = await dm(ChannelType.dmPersonalNotes);
    expect(notes.read(canCreatePollProvider('dm')), isFalse);
  });

  test('only the dedicated permission can see anonymous voters', () async {
    Future<bool> canSee(int bits) async {
      final ProviderContainer container = await _container(bits: bits);
      return container
          .read(pollChannelContextProvider('c'))
          .canSeeAnonymousVotes;
    }

    expect(await canSee(PermissionBits.sendPolls), isFalse);
    expect(await canSee(PermissionBits.manageMessages), isFalse);
    expect(await canSee(PermissionBits.seeVotesOnAnonymousPolls), isTrue);
  });

  test('reads the moderator setting from the channel or its parent', () async {
    Future<bool> setting({required ChannelType type, required bool own}) async {
      final ProviderContainer container = await _container(
        type: type,
        moderatorsSeeVotes: own,
      );
      return container.read(pollChannelContextProvider('c')).moderatorsSeeVotes;
    }

    expect(await setting(type: ChannelType.guildText, own: true), isTrue);
    expect(await setting(type: ChannelType.guildText, own: false), isFalse);
    expect(await setting(type: ChannelType.publicThread, own: true), isFalse);
    expect(await setting(type: ChannelType.publicThread, own: false), isTrue);
  });

  test('a community of 25 members or fewer is a small group', () async {
    Future<bool> small(int members) async {
      final ProviderContainer container = await _container(
        memberCount: members,
      );
      return container.read(pollChannelContextProvider('c')).smallGroup;
    }

    expect(await small(25), isTrue);
    expect(await small(26), isFalse);
  });
}
