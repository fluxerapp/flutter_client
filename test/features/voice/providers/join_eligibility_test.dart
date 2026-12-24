import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show ChannelsCompanion, FluxerDatabase;
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_account_user_id.dart';

VoiceJoinEligibility _resolve({
  bool channelExists = true,
  String guildId = 'g1',
  ChannelType channelType = ChannelType.guildVoice,
  bool isTimedOut = false,
  int? connectPermissionBits = 1 << 20,
  bool isUnclaimed = false,
  bool isGuildOwner = false,
  int userLimit = 0,
  int occupiedConnectionCount = 0,
}) {
  return resolveVoiceJoinEligibility(
    channelExists: channelExists,
    guildId: guildId,
    channelType: channelType,
    isTimedOut: isTimedOut,
    connectPermissionBits: connectPermissionBits,
    isUnclaimed: isUnclaimed,
    isGuildOwner: isGuildOwner,
    userLimit: userLimit,
    occupiedConnectionCount: occupiedConnectionCount,
  );
}

void main() {
  group('canJoinGuildVoiceChannelFromBits', () {
    test('allows join when permission bits are null', () {
      expect(
        canJoinGuildVoiceChannelFromBits(
          guildId: 'g1',
          channelType: ChannelType.guildVoice,
          permissionBits: null,
        ),
        isTrue,
      );
    });

    test('denies join without Connect on guild voice channels', () {
      const int bitsWithoutConnect = allPermissions & ~PermissionBits.connect;
      expect(
        canJoinGuildVoiceChannelFromBits(
          guildId: 'g1',
          channelType: ChannelType.guildVoice,
          permissionBits: bitsWithoutConnect,
        ),
        isFalse,
      );
    });

    test('allows join with Connect on guild voice channels', () {
      expect(
        canJoinGuildVoiceChannelFromBits(
          guildId: 'g1',
          channelType: ChannelType.guildVoice,
          permissionBits: PermissionBits.connect,
        ),
        isTrue,
      );
    });

    test('allows join for non-guild-voice channel types', () {
      expect(
        canJoinGuildVoiceChannelFromBits(
          guildId: 'g1',
          channelType: ChannelType.guildText,
          permissionBits: 0,
        ),
        isTrue,
      );
    });

    test('allows join when guild id is empty', () {
      expect(
        canJoinGuildVoiceChannelFromBits(
          guildId: '',
          channelType: ChannelType.guildVoice,
          permissionBits: 0,
        ),
        isTrue,
      );
    });
  });

  group('resolveVoiceJoinEligibility', () {
    test('denies when the channel is missing', () {
      expect(_resolve(channelExists: false).canJoin, isFalse);
    });

    test('denies timed out guild members', () {
      expect(_resolve(isTimedOut: true).canJoin, isFalse);
    });

    test('allows timed out users in DMs', () {
      expect(
        _resolve(
          guildId: '',
          channelType: ChannelType.dm,
          isTimedOut: true,
        ).canJoin,
        isTrue,
      );
    });

    test('denies guild voice without Connect', () {
      expect(_resolve(connectPermissionBits: 0).canJoin, isFalse);
    });

    test('allows guild voice when Connect bits are unresolved', () {
      expect(_resolve(connectPermissionBits: null).canJoin, isTrue);
    });

    test('denies unclaimed non-owners in a guild', () {
      expect(_resolve(isUnclaimed: true).canJoin, isFalse);
    });

    test('allows unclaimed guild owners', () {
      expect(_resolve(isUnclaimed: true, isGuildOwner: true).canJoin, isTrue);
    });

    test('denies unclaimed 1:1 DMs', () {
      expect(
        _resolve(
          guildId: '',
          channelType: ChannelType.dm,
          isUnclaimed: true,
        ).canJoin,
        isFalse,
      );
    });

    test('allows unclaimed group DMs', () {
      expect(
        _resolve(
          guildId: '',
          channelType: ChannelType.groupDm,
          isUnclaimed: true,
        ).canJoin,
        isTrue,
      );
    });

    test('denies when the voice channel user limit is full', () {
      expect(
        _resolve(userLimit: 2, occupiedConnectionCount: 2).canJoin,
        isFalse,
      );
    });

    test('allows when under the voice channel user limit', () {
      expect(
        _resolve(userLimit: 2, occupiedConnectionCount: 1).canJoin,
        isTrue,
      );
    });

    test('lets move members and stage moderators past a full stage', () {
      const int connect = PermissionBits.connect;
      VoiceJoinEligibility full(ChannelType type, int bits) => _resolve(
        channelType: type,
        connectPermissionBits: connect | bits,
        userLimit: 2,
        occupiedConnectionCount: 2,
      );
      expect(
        full(ChannelType.guildStageVoice, PermissionBits.moveMembers).canJoin,
        isTrue,
      );
      expect(
        full(ChannelType.guildStageVoice, PermissionBits.moderateStage).canJoin,
        isTrue,
      );
      expect(full(ChannelType.guildStageVoice, 0).canJoin, isFalse);
      expect(
        full(ChannelType.guildVoice, PermissionBits.moveMembers).canJoin,
        isFalse,
      );
    });

    test('ignores user limit in DMs', () {
      expect(
        _resolve(
          guildId: '',
          channelType: ChannelType.dm,
          userLimit: 1,
          occupiedConnectionCount: 8,
        ).canJoin,
        isTrue,
      );
    });

    test('names why a join was refused', () {
      expect(
        _resolve(isTimedOut: true).blockReason,
        VoiceJoinBlockReason.timedOut,
      );
      expect(
        _resolve(connectPermissionBits: 0).blockReason,
        VoiceJoinBlockReason.noPermission,
      );
      expect(
        _resolve(isUnclaimed: true).blockReason,
        VoiceJoinBlockReason.unclaimed,
      );
      expect(
        _resolve(userLimit: 2, occupiedConnectionCount: 2).blockReason,
        VoiceJoinBlockReason.userLimit,
      );
      expect(_resolve().blockReason, isNull);
    });
  });

  group('voice channel user limit', () {
    Future<VoiceJoinEligibility> joinWith(List<String> userIds) async {
      final FluxerDatabase db = openTestDatabase();
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'c1',
          guildId: 'g1',
          name: 'voice',
          type: Value<int>(ChannelType.guildVoice.wireValue),
          userLimit: const Value<int?>(1),
        ),
      );
      final ProviderContainer container = ProviderContainer(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(db),
          userSettingsViewModelProvider.overrideWith(_Settings.new),
          guildListViewModelProvider.overrideWithValue(
            const GuildListViewState(guilds: <Guild>[]),
          ),
          instanceRuntimeConfigProvider.overrideWithValue(
            InstanceRuntimeConfig.defaults,
          ),
        ],
      );
      addTearDown(container.dispose);
      container
          .read(voiceStatesMapProvider(readAccountUserId(container)).notifier)
          .updateBulk(<VoiceState>[
            for (final String userId in userIds)
              VoiceState(
                userId: userId,
                guildId: 'g1',
                channelId: 'c1',
                connectionId: 'connection-$userId',
              ),
          ]);
      container.listen(voiceJoinEligibilityProvider('c1'), (_, _) {});
      return await container.read(voiceJoinEligibilityProvider('c1').future);
    }

    test('does not count your own other device', () async {
      expect((await joinWith(<String>[kTestAccountUserId])).canJoin, isTrue);
    });

    test('still counts everyone else', () async {
      expect(
        (await joinWith(<String>[kTestAccountUserId, 'other'])).blockReason,
        VoiceJoinBlockReason.userLimit,
      );
    });
  });
}

class _Settings extends UserSettingsViewModel {
  @override
  UserSettingsViewState build() => const UserSettingsViewState(
    userId: kTestAccountUserId,
    username: 'user',
    displayName: 'user',
    discriminator: '0001',
    avatar: null,
    avatarColor: null,
    memberSince: null,
    status: 'online',
    messageDisplayCompact: false,
    developerMode: false,
    trustedDomains: <String>[],
  );
}
