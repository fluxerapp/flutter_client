import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_role_move.dart';
import 'package:fluxer_app/features/voice/utils/stage/audience_view.dart';
import 'package:fluxer_dart/gateway.dart';

void main() {
  StageAudienceRow row(
    String id, {
    StageRole role = StageRole.audience,
    bool moderator = false,
  }) => StageAudienceRow(
    userId: id,
    connectionId: 'conn-$id',
    role: role,
    moderator: moderator,
  );

  StageAudienceList list(List<StageAudienceRow?> items, {int? count}) =>
      StageAudienceList(
        guildId: 'g1',
        channelId: 'c1',
        count: count ?? items.length,
        items: items,
        loaded: true,
        fresh: true,
      );

  VoiceState speakerState(String id) => VoiceState(
    userId: id,
    channelId: 'c1',
    guildId: 'g1',
    connectionId: 'conn-$id',
  );

  StageRoleMove move(String id, StageRole role) => (
    token: 1,
    channelId: 'c1',
    connectionId: 'conn-$id',
    userId: id,
    role: role,
  );

  test('drops rows that are on stage and shrinks the count', () {
    final StageAudienceList view = buildStageAudienceView(
      list: list(<StageAudienceRow?>[row('a'), row('b')]),
      states: <VoiceState>[speakerState('a')],
      moves: const <String, StageRoleMove>{},
      arrivals: const <StageAudienceRow>[],
      self: null,
    );
    expect(view.items.map((StageAudienceRow? r) => r?.userId), <String>['b']);
    expect(view.count, 1);
  });

  test('applies optimistic roles to listed rows', () {
    final StageAudienceList view = buildStageAudienceView(
      list: list(<StageAudienceRow?>[row('a'), row('b')]),
      states: const <VoiceState>[],
      moves: <String, StageRoleMove>{
        'conn-a': move('a', StageRole.requesting),
        'conn-b': move('b', StageRole.speaker),
      },
      arrivals: const <StageAudienceRow>[],
      self: null,
    );
    expect(view.items.single?.userId, 'a');
    expect(view.items.single?.role, StageRole.requesting);
    expect(view.count, 1);
  });

  test('inserts moderators after the last moderator and others at the end', () {
    final StageAudienceList view = buildStageAudienceView(
      list: list(<StageAudienceRow?>[
        row('m', moderator: true),
        row('a'),
        null,
      ], count: 4),
      states: const <VoiceState>[],
      moves: const <String, StageRoleMove>{},
      arrivals: <StageAudienceRow>[row('n', moderator: true), row('z')],
      self: null,
    );
    expect(view.count, 6);
    expect(view.items[0]?.userId, 'm');
    expect(view.items[1]?.userId, 'n');
    expect(view.items[2]?.userId, 'a');
    expect(view.items[5]?.userId, 'z');
  });

  test('adds the self row once and skips it when already listed', () {
    final StageAudienceRow self = row('me');
    final StageAudienceList pending = buildStageAudienceView(
      list: list(<StageAudienceRow?>[row('a')]),
      states: const <VoiceState>[],
      moves: const <String, StageRoleMove>{},
      arrivals: <StageAudienceRow>[self],
      self: self,
    );
    expect(
      pending.items.where((StageAudienceRow? r) => r?.userId == 'me'),
      hasLength(1),
    );
    final StageAudienceList listed = buildStageAudienceView(
      list: list(<StageAudienceRow?>[row('a'), self]),
      states: const <VoiceState>[],
      moves: const <String, StageRoleMove>{},
      arrivals: const <StageAudienceRow>[],
      self: self,
    );
    expect(listed.count, 2);
  });

  test('a moderator moved off stage joins the moderator group', () {
    final StageAudienceList view = buildStageAudienceView(
      list: list(<StageAudienceRow?>[row('mod', moderator: true), row('b')]),
      states: <VoiceState>[speakerState('m')],
      moves: <String, StageRoleMove>{'conn-m': move('m', StageRole.audience)},
      arrivals: const <StageAudienceRow>[],
      self: null,
      moderators: const <String, bool>{'m': true},
    );
    expect(view.items.map((StageAudienceRow? r) => r?.userId), <String>[
      'mod',
      'm',
      'b',
    ]);
    expect(view.items[1]?.moderator, isTrue);
    expect(view.items[1]?.role, StageRole.audience);
    expect(view.count, 3);
  });
}
