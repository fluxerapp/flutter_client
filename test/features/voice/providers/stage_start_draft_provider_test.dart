import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_start_draft.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';

void main() {
  ProviderContainer makeContainer() {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    return container;
  }

  StageStartDraft draft(ProviderContainer container) =>
      container.read(stageStartDraftStateProvider);

  StageStartDraftState notifier(ProviderContainer container) =>
      container.read(stageStartDraftStateProvider.notifier);

  test('an owned draft hides the stage and the connection', () {
    final ProviderContainer container = makeContainer();
    notifier(
      container,
    ).begin('c1', ownsConnection: true, listeners: 4, selfMute: true);
    expect(draft(container).hidesStage('c1'), isTrue);
    expect(draft(container).hidesConnection('c1'), isTrue);
    expect(draft(container).silencesVoice, isTrue);
    expect(draft(container).heldSelfMute, isTrue);
    expect(draft(container).listeners('c1', 9), 4);
    expect(draft(container).hidesStage('c2'), isFalse);
  });

  test('reveal only happens while confirming', () {
    final ProviderContainer container = makeContainer();
    notifier(container)
      ..begin('c1', ownsConnection: true, listeners: 0, selfMute: false)
      ..reveal('c1');
    expect(draft(container).revealed, isFalse);
    notifier(container)
      ..setConfirming('c1', confirming: true)
      ..reveal('c1');
    expect(draft(container).hidesStage('c1'), isFalse);
    notifier(container).setConfirming('c1', confirming: false);
    expect(draft(container).hidesStage('c1'), isTrue);
  });

  test('held listeners outlive the draft until released', () {
    final ProviderContainer container = makeContainer();
    notifier(container)
      ..begin('c1', ownsConnection: true, listeners: 3, selfMute: false)
      ..releaseListeners('c1');
    expect(draft(container).listeners('c1', 7), 3);
    notifier(container).end();
    expect(draft(container).isDrafting('c1'), isFalse);
    expect(draft(container).listeners('c1', 7), 3);
    notifier(container).releaseListeners('c1');
    expect(draft(container).listeners('c1', 7), 7);
  });

  test('a draft that does not own the connection keeps it visible', () {
    final ProviderContainer container = makeContainer();
    notifier(
      container,
    ).begin('c1', ownsConnection: false, listeners: 3, selfMute: false);
    expect(draft(container).hidesStage('c1'), isTrue);
    expect(draft(container).hidesConnection('c1'), isFalse);
    expect(draft(container).listeners('c1', 7), 7);
  });
}
