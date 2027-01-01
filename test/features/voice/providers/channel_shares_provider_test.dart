import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_shares_provider.dart';
import 'package:fluxer_dart/gateway.dart';

VoiceState _voice(String name, {List<String> watches = const <String>[]}) =>
    VoiceState(
      userId: name,
      guildId: 'g',
      channelId: 'c',
      connectionId: name,
      selfStream: true,
      viewerStreamKeys: watches,
    );

ChannelShare _share(String name) {
  final VoiceState voice = _voice(name);
  return (
    person: VoiceSidebarParticipant(
      userId: name,
      displayName: name,
      avatarUrl: null,
      primaryVoice: voice,
    ),
    voice: voice,
  );
}

List<String> _order(
  List<String> names, {
  Map<String, List<String>> viewers = const <String, List<String>>{},
  List<String> shown = const <String>[],
}) => <String>[
  for (final ChannelShare share in orderShares(
    names.map(_share).toList(),
    voices: <VoiceState>[
      for (final MapEntry<String, List<String>> entry in viewers.entries)
        _voice(
          entry.key,
          watches: <String>[for (final String name in entry.value) 'g:c:$name'],
        ),
    ],
    shown: shown.map(_share).toList(),
  ))
    share.person.userId,
];

void main() {
  const Map<String, List<String>> viewers = <String, List<String>>{
    'x': <String>['Mara', 'Priya'],
    'y': <String>['Priya'],
  };

  test('the most watched share comes first', () {
    expect(
      _order(<String>['Jonas', 'Mara', 'Priya'], viewers: viewers),
      <String>['Priya', 'Mara', 'Jonas'],
    );
  });

  test('equally watched shares keep their order', () {
    expect(_order(<String>['Ada', 'Jonas', 'Mara']), <String>[
      'Ada',
      'Jonas',
      'Mara',
    ]);
  });

  test('someone watching their own share does not count', () {
    expect(
      _order(
        <String>['Ada', 'Jonas'],
        viewers: const <String, List<String>>{
          'Jonas': <String>['Jonas'],
        },
      ),
      <String>['Ada', 'Jonas'],
    );
  });

  test('shares on screen stay put while new ones join the end', () {
    expect(
      _order(
        <String>['Ada', 'Jonas', 'Mara', 'Priya'],
        viewers: viewers,
        shown: <String>['Jonas', 'Gone', 'Mara'],
      ),
      <String>['Jonas', 'Mara', 'Priya', 'Ada'],
    );
  });
}
