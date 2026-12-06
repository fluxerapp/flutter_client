import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_role_move.dart';
import 'package:fluxer_app/features/voice/providers/stage_optimistic_roles_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_dart/gateway.dart';

void main() {
  VoiceState state({bool suppress = true, String? channelId = 'c1'}) =>
      VoiceState(
        userId: 'u1',
        channelId: channelId,
        guildId: 'g1',
        connectionId: 'conn',
        suppress: suppress,
      );

  ProviderContainer makeContainer() {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    return container;
  }

  int begin(ProviderContainer container, StageRole role) => container
      .read(stageOptimisticRolesProvider.notifier)
      .begin(channelId: 'c1', connectionId: 'conn', userId: 'u1', role: role);

  StageRoleMove? current(ProviderContainer container) =>
      container.read(stageOptimisticRolesProvider)['conn'];

  test('overrides the resolved role until the voice state matches', () {
    final ProviderContainer container = makeContainer();
    begin(container, StageRole.speaker);
    expect(
      resolveOptimisticStageRole(state(), current(container)),
      StageRole.speaker,
    );
    container
        .read(stageOptimisticRolesProvider.notifier)
        .observe(state(suppress: false));
    expect(current(container), isNull);
  });

  test('drops the move when the connection leaves the channel', () {
    final ProviderContainer container = makeContainer();
    begin(container, StageRole.requesting);
    container
        .read(stageOptimisticRolesProvider.notifier)
        .observe(state(channelId: 'other'));
    expect(current(container), isNull);
  });

  test('release only drops the matching token', () {
    final ProviderContainer container = makeContainer();
    final int first = begin(container, StageRole.requesting);
    begin(container, StageRole.speaker);
    container.read(stageOptimisticRolesProvider.notifier).release(first);
    expect(current(container)?.role, StageRole.speaker);
  });

  test('settleIfMatched keeps the move while the server disagrees', () {
    final ProviderContainer container = makeContainer();
    final int token = begin(container, StageRole.speaker);
    final StageOptimisticRoles roles = container.read(
      stageOptimisticRolesProvider.notifier,
    )..settleIfMatched(token, state());
    expect(current(container), isNotNull);
    roles.settleIfMatched(token, state(suppress: false));
    expect(current(container), isNull);
  });

  test('expires after five seconds', () {
    fakeAsync((FakeAsync async) {
      final ProviderContainer container = ProviderContainer();
      begin(container, StageRole.speaker);
      async.elapse(const Duration(milliseconds: 4999));
      expect(current(container), isNotNull);
      async.elapse(const Duration(milliseconds: 2));
      expect(current(container), isNull);
      container.dispose();
    });
  });
}
