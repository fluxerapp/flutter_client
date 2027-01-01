import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/providers/guild_sounds_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/join_sounds_provider.dart';
import 'package:fluxer_app/features/soundboard/services/gateway.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../helpers/ready_guilds.dart';

SoundboardSoundResponse _sound(String id, {String? name}) =>
    SoundboardSoundResponse(
      soundId: id,
      name: name ?? 'Sound $id',
      volume: 1,
      emojiId: null,
      emojiName: null,
      available: true,
    );

void main() {
  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer(
      overrides: [currentUserIdProvider.overrideWithValue('me')],
    );
    addTearDown(container.dispose);
  });

  void receive(GatewayEvent event) => handleSoundboardEvent(container, event);

  GuildCreateData guild({bool? soundboard, List<String> sounds = const []}) =>
      readyGuilds(<Map<String, dynamic>>[
        <String, dynamic>{
          'id': 'g1',
          'name': 'One',
          'soundboard': ?soundboard,
          'soundboard_sounds': <Map<String, Object?>>[
            for (final String id in sounds) _sound(id).toJson(),
          ],
        },
      ]).single;

  List<String> names() => container
      .read(guildSoundsProvider)
      .of('g1')
      .map((SoundboardSound sound) => sound.name)
      .toList();

  bool active() =>
      container.read(guildSoundsProvider).activeGuildIds.contains('g1');

  test('follows the sounds of a community', () {
    receive(GuildCreateEvent(guild: guild(soundboard: true, sounds: ['1'])));
    expect(active(), isTrue);
    expect(names(), <String>['Sound 1']);

    receive(
      GuildSoundboardSoundUpsertEvent(
        guildId: 'g1',
        sounds: <SoundboardSoundResponse>[
          _sound('1', name: 'Renamed'),
          _sound('2'),
        ],
      ),
    );
    expect(names(), <String>['Renamed', 'Sound 2']);

    receive(const GuildSoundboardSoundDeleteEvent(guildId: 'g1', soundId: '1'));
    expect(names(), <String>['Sound 2']);

    receive(GuildUpdateEvent(guild: guild()));
    expect(active(), isTrue);
    receive(GuildUpdateEvent(guild: guild(soundboard: false)));
    expect(active(), isFalse);
    expect(names(), isEmpty);
  });

  test('changes to a community that is not loaded are ignored', () {
    receive(
      GuildSoundboardSoundUpsertEvent(
        guildId: 'g1',
        sounds: <SoundboardSoundResponse>[_sound('1')],
      ),
    );
    expect(container.read(guildSoundsProvider).sounds, isEmpty);

    receive(
      SoundboardSoundsEvent(
        guildId: 'g1',
        sounds: <SoundboardSoundResponse>[_sound('1')],
      ),
    );
    expect(names(), <String>['Sound 1']);
  });

  test('a new connection replaces everything', () {
    receive(GuildCreateEvent(guild: guild(soundboard: true, sounds: ['1'])));
    receive(readyEvent(const <Map<String, dynamic>>[]));
    expect(active(), isFalse);
    expect(names(), isEmpty);
  });

  test('keeps the chosen entrance sound in step with the server', () {
    void update(Map<String, dynamic> data) =>
        receive(UserGuildSettingsUpdateEvent(guildId: 'g1', data: data));
    update(<String, dynamic>{
      'join_sound': <String, dynamic>{'sound_id': '5', 'guild_id': 'g2'},
    });
    expect(container.read(joinSoundsProvider)['g1']?.soundId, '5');
    update(<String, dynamic>{'muted': true});
    expect(container.read(joinSoundsProvider)['g1']?.soundId, '5');
    update(<String, dynamic>{'join_sound': null});
    expect(container.read(joinSoundsProvider), isEmpty);
  });
}
