import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_dart/constants.dart';

void main() {
  group('resolveChannelIconAccessOverlay', () {
    Channel makeVoiceChannel({
      String? permissionOverwritesJson,
      bool nsfw = false,
    }) {
      return Channel(
        id: 'voice-1',
        guildId: 'guild-1',
        name: 'Test Voice',
        type: ChannelType.guildVoice,
        nsfw: nsfw,
        permissionOverwritesJson: permissionOverwritesJson,
      );
    }

    test('returns none for channel without overwrites and no connect bits', () {
      final overlay = resolveChannelIconAccessOverlay(
        channel: makeVoiceChannel(),
      );
      expect(overlay, equals(ChannelIconAccessOverlay.none));
    });

    test(
      'returns noConnect for voice channel when channel-local deny CONNECT',
      () {
        final channel = makeVoiceChannel();
        const int deniedBits = PermissionBits.viewChannel;

        final overlay = resolveChannelIconAccessOverlay(
          channel: channel,
          canConnectPermissionBits: deniedBits,
        );
        expect(overlay, equals(ChannelIconAccessOverlay.noConnect));
      },
    );

    test(
      'returns none for voice channel when channel-local allows CONNECT',
      () {
        final channel = makeVoiceChannel();
        const int allowedBits =
            PermissionBits.viewChannel | PermissionBits.connect;

        final overlay = resolveChannelIconAccessOverlay(
          channel: channel,
          canConnectPermissionBits: allowedBits,
        );
        expect(overlay, equals(ChannelIconAccessOverlay.none));
      },
    );

    test(
      'returns lock for voice channel with @everyone deny CONNECT even with a role grant',
      () {
        const String everyoneDenyConnect =
            '''
[{"id":"guild-1","type":0,"allow":"0","deny":"${PermissionBits.connect}"}]
''';
        const channel = Channel(
          id: 'voice-locked',
          guildId: 'guild-1',
          name: 'Locked Voice',
          type: ChannelType.guildVoice,
          permissionOverwritesJson: everyoneDenyConnect,
        );
        const int allowedBits = PermissionBits.connect;

        final overlay = resolveChannelIconAccessOverlay(
          channel: channel,
          canConnectPermissionBits: allowedBits,
        );
        expect(overlay, equals(ChannelIconAccessOverlay.lock));
      },
    );

    test(
      'returns noConnect when channel-level overwrites deny user connect',
      () {
        const String everyoneDenyConnect =
            '''
[{"id":"guild-1","type":0,"allow":"0","deny":"${PermissionBits.connect}"}]
''';
        const channel = Channel(
          id: 'voice-nodenyc',
          guildId: 'guild-1',
          name: 'Deny Voice',
          type: ChannelType.guildVoice,
          permissionOverwritesJson: everyoneDenyConnect,
        );

        final overlay = resolveChannelIconAccessOverlay(
          channel: channel,
          canConnectPermissionBits: 0,
        );
        expect(overlay, equals(ChannelIconAccessOverlay.noConnect));
      },
    );

    test('category returns none regardless of permission bits', () {
      const channel = Channel(
        id: 'cat-1',
        guildId: 'guild-1',
        name: 'Category',
        type: ChannelType.guildCategory,
      );
      final overlay = resolveChannelIconAccessOverlay(
        channel: channel,
        effectivePermissionBits: 0,
        canConnectPermissionBits: 0,
      );
      expect(overlay, equals(ChannelIconAccessOverlay.none));
    });

    test(
      'falls back to effectivePermissionBits when canConnectPermissionBits is null',
      () {
        final channel = makeVoiceChannel();
        const int deniedBits = PermissionBits.viewChannel;

        final overlay = resolveChannelIconAccessOverlay(
          channel: channel,
          effectivePermissionBits: deniedBits,
        );
        expect(overlay, equals(ChannelIconAccessOverlay.noConnect));
      },
    );

    test('voice noConnect triggers with denied connect bits', () {
      final channel = makeVoiceChannel();
      const int deniedBits = PermissionBits.viewChannel;

      final overlay = resolveChannelIconAccessOverlay(
        channel: channel,
        canConnectPermissionBits: deniedBits,
      );
      expect(overlay, equals(ChannelIconAccessOverlay.noConnect));
    });

    test(
      'returns lock for everyone-private voice when connect bits are unknown',
      () {
        const String everyoneDenyConnect =
            '''
[{"id":"guild-1","type":0,"allow":"0","deny":"${PermissionBits.connect}"}]
''';
        final overlay = resolveChannelIconAccessOverlay(
          channel: const Channel(
            id: 'voice-private',
            guildId: 'guild-1',
            name: 'Private Voice',
            type: ChannelType.guildVoice,
            permissionOverwritesJson: everyoneDenyConnect,
          ),
        );
        expect(overlay, equals(ChannelIconAccessOverlay.lock));
      },
    );
  });
}
