import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';

const Map<String, List<SoundboardSound>>
_sounds = <String, List<SoundboardSound>>{
  'here': <SoundboardSound>[
    SoundboardSound(id: '1', name: 'Airhorn', guildId: 'here'),
    SoundboardSound(id: '2', name: 'Locked', guildId: 'here', available: false),
  ],
  'other': <SoundboardSound>[
    SoundboardSound(id: '3', name: 'Horn', guildId: 'other', emojiName: '🎺'),
  ],
};

SoundPickerModel _model({
  String? channelGuildId = 'here',
  bool canUseSoundboard = true,
  bool canUseExternalSounds = true,
  bool voiceBlocked = false,
  bool coolingDown = false,
}) => buildSoundPickerModel(
  channelGuildId: channelGuildId,
  visibleGuildIds: const <String>['here', 'other', 'empty'],
  guildSounds: (String guildId) => _sounds[guildId] ?? const [],
  defaultSounds: const <SoundboardSound>[
    SoundboardSound(id: '4', name: 'Quack'),
  ],
  canUseSoundboard: canUseSoundboard,
  canUseExternalSounds: canUseExternalSounds,
  voiceBlocked: voiceBlocked,
  coolingDown: coolingDown,
);

List<String> _where(
  SoundPickerModel model,
  bool Function(SoundPickerEntry entry) test,
) => <String>[
  for (final SoundPickerSection section in model.sections)
    for (final SoundPickerEntry entry in section.entries)
      if (test(entry)) entry.sound.id,
];

void main() {
  test('leaves out empty communities and puts default sounds last', () {
    expect(
      _model().sections.map((SoundPickerSection section) => section.guildId),
      <String?>['here', 'other', null],
    );
  });

  test('sounds of other communities need the external sounds permission', () {
    bool sendable(SoundPickerEntry entry) => entry.sendable;
    expect(_where(_model(), sendable), <String>['1', '3', '4']);
    expect(_where(_model(canUseExternalSounds: false), sendable), <String>[
      '1',
      '4',
    ]);
    expect(
      _where(
        _model(channelGuildId: null, canUseExternalSounds: false),
        sendable,
      ),
      <String>['1', '3', '4'],
    );
  });

  test('explains why nothing can be sent', () {
    expect(_model().sendBlock, isNull);
    expect(
      _model(canUseSoundboard: false, voiceBlocked: true).sendBlock,
      SoundSendBlock.permission,
    );
    final SoundPickerModel blocked = _model(
      voiceBlocked: true,
      coolingDown: true,
    );
    expect(blocked.sendBlock, SoundSendBlock.voice);
    expect(
      _where(blocked, (SoundPickerEntry entry) => entry.coolingDown),
      isEmpty,
    );
  });

  test('a cooldown pauses every sound', () {
    final SoundPickerModel model = _model(coolingDown: true);
    expect(
      _where(model, (SoundPickerEntry entry) => entry.coolingDown),
      hasLength(4),
    );
    expect(_where(model, (SoundPickerEntry entry) => entry.sendable), isEmpty);
  });

  test('finds sounds by name or exact emoji', () {
    bool all(SoundPickerEntry entry) => true;
    expect(_where(_model().search(' HORN '), all), <String>['1', '3']);
    expect(_where(_model().search('🎺'), all), <String>['3']);
    expect(_model().search('nothing').sections, isEmpty);
    expect(_where(_model().search('  '), all), hasLength(4));
  });

  test('other communities need global expressions', () {
    List<String> visible({required bool global, String? guild = 'b'}) =>
        visibleSoundGuilds(
          channelGuildId: guild,
          memberGuildIds: const <String>['a', 'b', 'c'],
          hasGlobalExpressions: global,
        );
    expect(visible(global: true), <String>['b', 'a', 'c']);
    expect(visible(global: false), <String>['b']);
    expect(visible(global: false, guild: null), isEmpty);
  });
}
