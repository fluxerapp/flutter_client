import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../helpers/stage_widget_test_harness.dart';

class _StageCall extends VoiceSession {
  int leaves = 0;

  @override
  VoiceSessionState build() => const VoiceSessionState(
    isConnected: true,
    guildId: 'g1',
    channelId: 'c1',
  );

  @override
  Future<void> leaveVoice({bool endCall = true}) async {
    leaves++;
    state = const VoiceSessionState();
  }
}

void main() {
  testWidgets('cancelling a draft waits for an in-flight go live', (
    WidgetTester tester,
  ) async {
    final _StageCall session = _StageCall();
    late WidgetRef captured;
    await pumpStageTestWidget(
      tester,
      role: StageRole.audience,
      overrides: [voiceSessionProvider.overrideWith(() => session)],
      child: Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? _) {
          captured = ref;
          return const SizedBox.shrink();
        },
      ),
    );
    final StageStartDraftState draft =
        captured.read(stageStartDraftStateProvider.notifier)
          ..begin('c1', ownsConnection: true, listeners: 0, selfMute: false)
          ..setConfirming('c1', confirming: true);

    bool cancelled = false;
    unawaited(
      StageCommands(
        captured,
      ).cancelStartDraft('c1').then((_) => cancelled = true),
    );
    await tester.pump(const Duration(seconds: 1));
    expect(session.leaves, 0);
    expect(cancelled, isFalse);

    draft.end();
    await tester.pump();
    await tester.pump(const Duration(seconds: 5));
    expect(session.leaves, 0);
    expect(cancelled, isTrue);
  });

  testWidgets('a failed go live still leaves the drafted connection', (
    WidgetTester tester,
  ) async {
    final _StageCall session = _StageCall();
    late WidgetRef captured;
    await pumpStageTestWidget(
      tester,
      role: StageRole.audience,
      overrides: [voiceSessionProvider.overrideWith(() => session)],
      child: Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? _) {
          captured = ref;
          return const SizedBox.shrink();
        },
      ),
    );
    final StageStartDraftState draft =
        captured.read(stageStartDraftStateProvider.notifier)
          ..begin('c1', ownsConnection: true, listeners: 0, selfMute: false)
          ..setConfirming('c1', confirming: true);

    unawaited(StageCommands(captured).cancelStartDraft('c1'));
    await tester.pump(const Duration(seconds: 1));
    expect(session.leaves, 0);

    draft.setConfirming('c1', confirming: false);
    await tester.pump();
    await tester.pump(const Duration(seconds: 5));
    expect(session.leaves, 1);
  });
}
